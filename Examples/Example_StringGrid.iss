[Setup]
AppName=FMXBridge_StringGrid
AppVersion=1.0
CreateAppDir=no
SetupIconFile=Files\setup.ico
SetupArchitecture=x64
Compression=zip

[Files]
#if SetupSetting("SetupArchitecture") == "x64"
  Source: "Modules\FMXBridge_x64.dll"; DestName: "FMXBridge.dll"; Flags: dontcopy
#else
  Source: "Modules\FMXBridge_x86.dll"; DestName: "FMXBridge.dll"; Flags: dontcopy
#endif

Source: "Files\setup.ico"; Flags: dontcopy
Source: "Files\Styles\LightStyle.fsf"; Flags: dontcopy

[Code]
#include "Modules\FMXBridgeHandle.iss"

var
  FMXForm             : FForm;
  FormLayer           : FLayout;
  TitleBar            : FWinTitleBar;

  Grid                : FStringGrid;
  ColumnName          : FStringColumn;
  ColumnVersion       : FStringColumn;
  ColumnProgress      : FProgressColumn;
  ColumnIncluded      : FCheckColumn;
  ColumnState         : FPopupColumn;

  TitleLabel          : FLabel;
  DescriptionLabel    : FLabel;
  GridStatus          : FLabel;
  InfoLabel           : FLabel;
  CellValueEdit       : FEdit;
  WriteCellButton     : FButton;
  AddRowButton        : FButton;
  DeleteRowButton     : FButton;

function InitializeSetup(): Boolean;
begin
  FMXForm          := InitFormHandle;
  FormLayer        := InitLayoutHandle;
  TitleBar         := InitWinTitleBarHandle;

  Grid             := InitStringGridHandle;
  ColumnName       := InitStringColumnHandle;
  ColumnVersion    := InitStringColumnHandle;
  ColumnProgress   := InitProgressColumnHandle;
  ColumnIncluded   := InitCheckColumnHandle;
  ColumnState      := InitPopupColumnHandle;

  TitleLabel       := InitLabelHandle;
  DescriptionLabel := InitLabelHandle;
  GridStatus       := InitLabelHandle;
  InfoLabel        := InitLabelHandle;
  CellValueEdit    := InitEditHandle;
  WriteCellButton  := InitButtonHandle;
  AddRowButton     := InitButtonHandle;
  DeleteRowButton  := InitButtonHandle;

  Result := True;
end;

procedure DeinitializeSetup();
begin
  FMXBridgeShutDown;
end;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure CommonOnClick(Sender: TObject);
begin
  case Sender of
    TObject(TitleBar.GetObjectMinBtn):
      FMXForm.Minimize;

    TObject(TitleBar.GetObjectCloseBtn):
      WizardForm.Close;
  end;
end;

procedure GridDrawColumnBackground(Sender: TObject; const Column: TFmxObject;
  const Row: Integer; const State: TGridDrawStates;
  var FillColor: TAlphaColor; var Handled: Boolean);
begin
  Handled := True;

  if Selected in State then
    FillColor := $FFDCEBFF
  else if RowSelected in State then
    FillColor := $FFE8F0FC
  else if Focused in State then
    FillColor := $FFEAF2FF
  else if Column = ColumnProgress.Handle then
    FillColor := $FFF0F6EB
  else if Column = ColumnState.Handle then
    FillColor := $FFFFF4E8
  else if (Row mod 2) = 0 then
    FillColor := $FFF4F7FB
  else
    FillColor := $FFFFFFFF;
end;

procedure GridDrawColumnCell(Sender: TObject; const Canvas: FGridCanvas;
  const Column: TFmxObject; const Left, Top, Right, Bottom: Single;
  const Row: Integer; const Value: Variant; const State: TGridDrawStates);
var
  X, Y: Single;
begin
  if (Column <> ColumnVersion.Handle) or (Row < 0) or
    (Row >= Grid.GetRowCount) then
    Exit;

  X := Right - 19;
  Y := Top + ((Bottom - Top) - 13) / 2;

  if CompareText(Grid.GetCell(3, Row), 'True') = 0 then
    Canvas.FillEllipse(X, Y, X + 13, Y + 13, $FF269B69, 1.0)
  else
    Canvas.DrawEllipse(X, Y, X + 13, Y + 13, $FF8995A5, 1.5, 1.0);
end;

procedure GridSelectionChanged(Sender: TObject);
var
  RowIndex: Integer;
begin
  RowIndex := Grid.GetRow;

  if (RowIndex >= 0) and (RowIndex < Grid.GetRowCount) then
  begin
    CellValueEdit.Text(Grid.GetCell(0, RowIndex));
    GridStatus.Text('Выбрана запись: ' + Grid.GetCell(0, RowIndex) +
      '   |   строка ' + IntToStr(RowIndex + 1));
  end;
end;


procedure GridEditingDone(Sender: TObject; const ACol, ARow: Integer);
begin
  if (ARow >= 0) and (ARow < Grid.GetRowCount) and
    (ACol >= 0) and (ACol < Grid.ColumnCount) then
    GridStatus.Text('Ячейка сохранена: ' + Grid.GetCell(ACol, ARow));
end;

procedure WriteCellClick(Sender: TObject);
var
  RowIndex: Integer;
begin
  RowIndex := Grid.GetRow;

  if (RowIndex < 0) or (RowIndex >= Grid.GetRowCount) then
  begin
    GridStatus.Text('Сначала выберите строку.');
    Exit;
  end;

  Grid.SetCell(0, RowIndex, CellValueEdit.GetText);
  GridStatus.Text('SetCell изменил название компонента в выбранной строке.');
end;

procedure AddRowClick(Sender: TObject);
var
  RowIndex: Integer;
begin
  RowIndex := Grid.GetRowCount;

  Grid.BeginUpdate;
  try
    Grid.RowCount(RowIndex + 1);
    Grid.SetCell(0, RowIndex, 'Новый компонент');
    Grid.SetCell(1, RowIndex, '1.0');
    Grid.SetCell(2, RowIndex, '0');
    Grid.SetCell(3, RowIndex, 'False');
    Grid.SetCell(4, RowIndex, 'Новый');
  finally
    Grid.EndUpdate;
  end;

  Grid.SelectRow(RowIndex);
  GridStatus.Text('Добавлена строка; значения записаны через SetCell.');
end;

procedure DeleteRowClick(Sender: TObject);
var
  RowIndex, I, C, LastRow: Integer;
begin
  RowIndex := Grid.GetRow;
  LastRow := Grid.GetRowCount - 1;

  if (RowIndex < 0) or (RowIndex > LastRow) then
  begin
    GridStatus.Text('Сначала выберите строку для удаления.');
    Exit;
  end;

  if LastRow < 1 then
  begin
    GridStatus.Text('В демонстрации должна остаться хотя бы одна строка.');
    Exit;
  end;

  Grid.BeginUpdate;
  try
    for I := RowIndex to LastRow - 1 do
      for C := 0 to Grid.ColumnCount - 1 do
        Grid.SetCell(C, I, Grid.GetCell(C, I + 1));

    Grid.RowCount(LastRow);
  finally
    Grid.EndUpdate;
  end;

  if RowIndex >= Grid.GetRowCount then
    RowIndex := Grid.GetRowCount - 1;

  Grid.SelectRow(RowIndex);
  GridStatus.Text('Выбранная строка удалена сдвигом Cells и уменьшением RowCount.');
end;

procedure FMXDesigning;
begin
  FMXForm.FCreateBackdropForm(WizardForm.Handle, btTabbed, False, True);
  FMXForm.LoadStyleFromFile(ExtractAndLoad('LightStyle.fsf'), 0);

  FormLayer.FCreate(FMXForm.Handle);
  FormLayer.Align(Client);

  TitleBar.FCreate(FormLayer.Handle, False);
  TitleBar.MinimizeBtnOnClick(@CommonOnClick);
  TitleBar.CloseBtnOnClick(@CommonOnClick);

  TitleLabel.FCreate(FormLayer.Handle);
  TitleLabel.SetBounds(32, 40, 876, 34);
  TitleLabel.Text('FStringGrid — данные в Cells');
  TitleLabel.FontSetting('Segoe UI Semibold', 22, $FF27364A);
  TitleLabel.TextSetting(False, txLeading, txCenter);

  DescriptionLabel.FCreate(FormLayer.Handle);
  DescriptionLabel.SetBounds(32, 82, 876, 28);
  DescriptionLabel.Text('Значения хранятся в TStringGrid.Cells; GetCell читает, SetCell записывает содержимое ячейки.');
  DescriptionLabel.FontSetting('Segoe UI', 11, $FF667085);
  DescriptionLabel.TextSetting(False, txLeading, txCenter);

  Grid.FCreate(FormLayer.Handle);
  Grid.SetBounds(32, 120, 876, 350);
  Grid.RowHeight(36);
  Grid.DefaultDrawing(True);
  Grid.GridOptions([Editing, ColumnResize, ColLines, RowLines,
    RowSelect, Header, AlwaysShowSelection]);
  Grid.FontSetting('Segoe UI', 11, $FF263445);

  ColumnName.FCreate(Grid.Handle);
  ColumnName.Header('Компонент');
  ColumnName.Width(170);
  Grid.AddColumn(ColumnName.Handle);
  ColumnName.HeaderStyledSettings([]);
  ColumnName.HeaderFontSetting('Segoe UI Semibold', 11, $FF263445);
  ColumnName.HeaderTextSetting(False, txLeading, txCenter);

  ColumnVersion.FCreate(Grid.Handle);
  ColumnVersion.Header('Версия');
  ColumnVersion.Width(105);
  Grid.AddColumn(ColumnVersion.Handle);
  ColumnVersion.HeaderStyledSettings([]);
  ColumnVersion.HeaderFontSetting('Segoe UI Semibold', 11, $FF263445);
  ColumnVersion.HeaderTextSetting(False, txCenter, txCenter);

  ColumnProgress.FCreate(Grid.Handle);
  ColumnProgress.Header('Прогресс');
  ColumnProgress.Width(112);
  ColumnProgress.Min(0);
  ColumnProgress.Max(100);
  Grid.AddColumn(ColumnProgress.Handle);
  ColumnProgress.HeaderStyledSettings([]);
  ColumnProgress.HeaderFontSetting('Segoe UI Semibold', 11, $FF263445);
  ColumnProgress.HeaderTextSetting(False, txCenter, txCenter);

  ColumnIncluded.FCreate(Grid.Handle);
  ColumnIncluded.Header('Включён');
  ColumnIncluded.Width(92);
  Grid.AddColumn(ColumnIncluded.Handle);
  ColumnIncluded.HeaderStyledSettings([]);
  ColumnIncluded.HeaderFontSetting('Segoe UI Semibold', 11, $FF263445);
  ColumnIncluded.HeaderTextSetting(False, txCenter, txCenter);

  ColumnState.FCreate(Grid.Handle);
  ColumnState.Header('Состояние');
  ColumnState.Width(116);
  ColumnState.ItemsAdd('Готово');
  ColumnState.ItemsAdd('В работе');
  ColumnState.ItemsAdd('Ожидание');
  ColumnState.ItemsAdd('Тест');
  ColumnState.ItemsAdd('Новый');
  Grid.AddColumn(ColumnState.Handle);
  ColumnState.HeaderStyledSettings([]);
  ColumnState.HeaderFontSetting('Segoe UI Semibold', 11, $FF263445);
  ColumnState.HeaderTextSetting(False, txCenter, txCenter);

  Grid.RowCount(6);
  Grid.SetCell(0, 0, 'FMXBridge');
  Grid.SetCell(1, 0, '1.0');
  Grid.SetCell(2, 0, '100');
  Grid.SetCell(3, 0, 'True');
  Grid.SetCell(4, 0, 'Готово');

  Grid.SetCell(0, 1, 'FMXPixie');
  Grid.SetCell(1, 1, '1.2');
  Grid.SetCell(2, 1, '82');
  Grid.SetCell(3, 1, 'True');
  Grid.SetCell(4, 1, 'В работе');

  Grid.SetCell(0, 2, 'FAExtract');
  Grid.SetCell(1, 2, '0.9');
  Grid.SetCell(2, 2, '55');
  Grid.SetCell(3, 2, 'False');
  Grid.SetCell(4, 2, 'Ожидание');

  Grid.SetCell(0, 3, 'INIEx');
  Grid.SetCell(1, 3, '1.0');
  Grid.SetCell(2, 3, '100');
  Grid.SetCell(3, 3, 'True');
  Grid.SetCell(4, 3, 'Готово');

  Grid.SetCell(0, 4, 'GridDemo');
  Grid.SetCell(1, 4, '0.1');
  Grid.SetCell(2, 4, '35');
  Grid.SetCell(3, 4, 'True');
  Grid.SetCell(4, 4, 'Тест');

  Grid.SetCell(0, 5, 'Новый пакет');
  Grid.SetCell(1, 5, '0.0');
  Grid.SetCell(2, 5, '0');
  Grid.SetCell(3, 5, 'False');
  Grid.SetCell(4, 5, 'Новый');

  CellValueEdit.FCreate(FormLayer.Handle);
  CellValueEdit.SetBounds(32, 488, 344, 34);
  CellValueEdit.TextPrompt('Новое название компонента');
  CellValueEdit.FontSetting('Segoe UI', 11, $FF263445);

  WriteCellButton.FCreate(FormLayer.Handle);
  WriteCellButton.SetBounds(390, 488, 120, 34);
  WriteCellButton.Text('Изменить название');
  WriteCellButton.OnClick(@WriteCellClick);

  AddRowButton.FCreate(FormLayer.Handle);
  AddRowButton.SetBounds(526, 488, 154, 34);
  AddRowButton.Text('Добавить строку');
  AddRowButton.OnClick(@AddRowClick);

  DeleteRowButton.FCreate(FormLayer.Handle);
  DeleteRowButton.SetBounds(696, 488, 180, 34);
  DeleteRowButton.Text('Удалить выбранную');
  DeleteRowButton.OnClick(@DeleteRowClick);

  GridStatus.FCreate(FormLayer.Handle);
  GridStatus.SetBounds(32, 532, 876, 28);
  GridStatus.Text('Выберите строку: текущее название появится в поле ниже.');
  GridStatus.FontSetting('Segoe UI', 10, $FF596579);
  GridStatus.TextSetting(False, txLeading, txCenter);

  InfoLabel.FCreate(FormLayer.Handle);
  InfoLabel.SetBounds(32, 566, 876, 58);
  InfoLabel.Text('GetCell / SetCell работают напрямую с Cells[ACol, ARow]. DefaultDrawing(True) сохраняет штатный текст; OnDrawColumnBackground задаёт фон ячеек и выделения, а OnDrawColumnCell добавляет метку включения пакета. Ширина меняется перетаскиванием границы заголовка. Диапазонное выделение и настройка рамки редактора wrapper не предоставлены.');
  InfoLabel.FontSetting('Segoe UI', 9, $FF667085);
  InfoLabel.TextSetting(True, txLeading, txCenter);

  Grid.OnDrawColumnBackground(@GridDrawColumnBackground);
  Grid.OnDrawColumnCell(@GridDrawColumnCell);
  Grid.OnSelChanged(@GridSelectionChanged);
  Grid.OnEditingDone(@GridEditingDone);
  Grid.SelectRow(0);
end;

procedure InitializeWizard();
begin
  EmptyWizardForm(940, 660);
  FMXDesigning;
  FMXForm.Show;
end;
