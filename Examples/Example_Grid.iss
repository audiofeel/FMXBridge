[Setup]
AppName=FMXBridge_Grid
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

  Grid                : FGrid;
  ColumnName          : FStringColumn;
  ColumnFolder        : FStringColumn;
  ColumnVersion       : FStringColumn;
  ColumnProgress      : FProgressColumn;
  ColumnIncluded      : FCheckColumn;
  ColumnState         : FPopupColumn;

  TitleLabel          : FLabel;
  DescriptionLabel    : FLabel;
  GridStatus          : FLabel;
  InfoLabel           : FLabel;
  AddRowButton        : FButton;
  DeleteRowButton     : FButton;

  ItemNames           : array of String;
  ItemFolders         : array of String;
  ItemVersions        : array of String;
  ItemProgress        : array of Integer;
  ItemIncluded        : array of Boolean;
  ItemStates          : array of String;
  ItemCount           : Integer;

function InitializeSetup(): Boolean;
begin
  FMXForm          := InitFormHandle;
  FormLayer        := InitLayoutHandle;
  TitleBar         := InitWinTitleBarHandle;

  Grid             := InitGridHandle;
  ColumnName       := InitStringColumnHandle;
  ColumnFolder     := InitStringColumnHandle;
  ColumnVersion    := InitStringColumnHandle;
  ColumnProgress   := InitProgressColumnHandle;
  ColumnIncluded   := InitCheckColumnHandle;
  ColumnState      := InitPopupColumnHandle;

  TitleLabel       := InitLabelHandle;
  DescriptionLabel := InitLabelHandle;
  GridStatus       := InitLabelHandle;
  InfoLabel        := InitLabelHandle;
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

procedure InitializeGridData;
begin
  SetArrayLength(ItemNames, 16);
  SetArrayLength(ItemFolders, 16);
  SetArrayLength(ItemVersions, 16);
  SetArrayLength(ItemProgress, 16);
  SetArrayLength(ItemIncluded, 16);
  SetArrayLength(ItemStates, 16);

  ItemCount := 6;

  ItemNames[0] := 'FMXBridge';
  ItemFolders[0] := '{app}\FMXBridge';
  ItemVersions[0] := '1.0';
  ItemProgress[0] := 100;
  ItemIncluded[0] := True;
  ItemStates[0] := 'Готово';

  ItemNames[1] := 'FMXPixie';
  ItemFolders[1] := '{app}\FMXPixie';
  ItemVersions[1] := '1.2';
  ItemProgress[1] := 82;
  ItemIncluded[1] := True;
  ItemStates[1] := 'В работе';

  ItemNames[2] := 'FAExtract';
  ItemFolders[2] := '{app}\FAExtract';
  ItemVersions[2] := '0.9';
  ItemProgress[2] := 55;
  ItemIncluded[2] := False;
  ItemStates[2] := 'Ожидание';

  ItemNames[3] := 'INIEx';
  ItemFolders[3] := '{app}\INIEx';
  ItemVersions[3] := '1.0';
  ItemProgress[3] := 100;
  ItemIncluded[3] := True;
  ItemStates[3] := 'Готово';

  ItemNames[4] := 'GridDemo';
  ItemFolders[4] := '{app}\Examples\GridDemo';
  ItemVersions[4] := '0.1';
  ItemProgress[4] := 35;
  ItemIncluded[4] := True;
  ItemStates[4] := 'Тест';

  ItemNames[5] := 'Новый пакет';
  ItemFolders[5] := '{app}\Packages\New';
  ItemVersions[5] := '0.0';
  ItemProgress[5] := 0;
  ItemIncluded[5] := False;
  ItemStates[5] := 'Новый';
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

procedure GridGetValue(Sender: TObject; const ACol, ARow: Integer;
  var Value: Variant);
begin
  if (ARow < 0) or (ARow >= ItemCount) then
  begin
    Value := Unassigned;
    Exit;
  end;

  case ACol of
    0: Value := ItemNames[ARow];
    1: Value := ItemFolders[ARow];
    2: Value := ItemVersions[ARow];
    3: Value := ItemProgress[ARow];
    4: Value := ItemIncluded[ARow];
    5: Value := ItemStates[ARow];
  else
    Value := Unassigned;
  end;
end;

procedure GridSetValue(Sender: TObject; const ACol, ARow: Integer;
  const Value: Variant);
begin
  if (ARow < 0) or (ARow >= ItemCount) then
    Exit;

  case ACol of
    0: ItemNames[ARow] := Value;
    1: ItemFolders[ARow] := Value;
    2: ItemVersions[ARow] := Value;
    3: ItemProgress[ARow] := Value;
    4: ItemIncluded[ARow] := Value;
    5: ItemStates[ARow] := Value;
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
  Y: Single;
begin
  if (Column <> ColumnVersion.Handle) or (Row < 0) or
    (Row >= ItemCount) then
    Exit;

  Y := Top + ((Bottom - Top) - 13) / 2;

  if ItemIncluded[Row] then
    Canvas.FillEllipse(Right - 19, Y, Right - 6, Y + 13, $FF269B69, 1.0)
  else
    Canvas.DrawEllipse(Right - 19, Y, Right - 6, Y + 13, $FF8995A5, 1.5, 1.0);
end;

procedure GridSelectionChanged(Sender: TObject);
var
  RowIndex: Integer;
begin
  RowIndex := Grid.GetRow;

  if (RowIndex >= 0) and (RowIndex < ItemCount) then
    GridStatus.Text('Выбрана запись: ' + ItemNames[RowIndex] +
      '   |   строка ' + IntToStr(RowIndex + 1));
end;


procedure GridEditingDone(Sender: TObject; const ACol, ARow: Integer);
begin
  if (ARow >= 0) and (ARow < ItemCount) then
    GridStatus.Text('Изменение сохранено во внешних данных: ' +
      ItemNames[ARow]);
end;

procedure AddRowClick(Sender: TObject);
var
  RowIndex: Integer;
begin
  if ItemCount >= 16 then
  begin
    GridStatus.Text('Достигнут предел демонстрационного списка: 16 строк.');
    Exit;
  end;

  RowIndex := ItemCount;
  ItemNames[RowIndex] := 'Новый компонент ' + IntToStr(RowIndex + 1);
  ItemFolders[RowIndex] := '{app}\Packages\New' + IntToStr(RowIndex + 1);
  ItemVersions[RowIndex] := '1.0';
  ItemProgress[RowIndex] := 0;
  ItemIncluded[RowIndex] := False;
  ItemStates[RowIndex] := 'Новый';
  Inc(ItemCount);

  Grid.BeginUpdate;
  try
    Grid.RowCount(ItemCount);
  finally
    Grid.EndUpdate;
  end;

  Grid.SelectRow(RowIndex);
  GridStatus.Text('Добавлена запись во внешнюю модель данных.');
end;

procedure DeleteRowClick(Sender: TObject);
var
  RowIndex, I: Integer;
begin
  RowIndex := Grid.GetRow;

  if (RowIndex < 0) or (RowIndex >= ItemCount) then
  begin
    GridStatus.Text('Сначала выберите строку для удаления.');
    Exit;
  end;

  if ItemCount <= 1 then
  begin
    GridStatus.Text('В демонстрации должна остаться хотя бы одна строка.');
    Exit;
  end;

  for I := RowIndex to ItemCount - 2 do
  begin
    ItemNames[I] := ItemNames[I + 1];
    ItemFolders[I] := ItemFolders[I + 1];
    ItemVersions[I] := ItemVersions[I + 1];
    ItemProgress[I] := ItemProgress[I + 1];
    ItemIncluded[I] := ItemIncluded[I + 1];
    ItemStates[I] := ItemStates[I + 1];
  end;

  Dec(ItemCount);

  Grid.BeginUpdate;
  try
    Grid.RowCount(ItemCount);
  finally
    Grid.EndUpdate;
  end;

  if RowIndex >= ItemCount then
    RowIndex := ItemCount - 1;

  Grid.SelectRow(RowIndex);
  GridStatus.Text('Выбранная запись удалена из внешней модели данных.');
end;

procedure FMXDesigning;
begin
  InitializeGridData;

  FMXForm.FCreateBackdropForm(WizardForm.Handle, btTabbed, False, True);
  FMXForm.LoadStyleFromFile(ExtractAndLoad('LightStyle.fsf'), 0);

  FormLayer.FCreate(FMXForm.Handle);
  FormLayer.Align(Client);

  TitleBar.FCreate(FormLayer.Handle, False);
  TitleBar.MinimizeBtnOnClick(@CommonOnClick);
  TitleBar.CloseBtnOnClick(@CommonOnClick);

  TitleLabel.FCreate(FormLayer.Handle);
  TitleLabel.SetBounds(32, 40, 876, 34);
  TitleLabel.Text('FGrid — внешняя модель данных');
  TitleLabel.FontSetting('Segoe UI Semibold', 22, $FF27364A);
  TitleLabel.TextSetting(False, txLeading, txCenter);

  DescriptionLabel.FCreate(FormLayer.Handle);
  DescriptionLabel.SetBounds(32, 82, 876, 28);
  DescriptionLabel.Text('OnGetValue передаёт значения таблице, OnSetValue сохраняет редактирование в массивах скрипта.');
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

  ColumnFolder.FCreate(Grid.Handle);
  ColumnFolder.Header('Папка установки');
  ColumnFolder.Width(220);
  Grid.AddColumn(ColumnFolder.Handle);
  ColumnFolder.HeaderStyledSettings([]);
  ColumnFolder.HeaderFontSetting('Segoe UI Semibold', 11, $FF263445);
  ColumnFolder.HeaderTextSetting(False, txLeading, txCenter);

  ColumnVersion.FCreate(Grid.Handle);
  ColumnVersion.Header('Версия');
  ColumnVersion.Width(90);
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

  Grid.OnGetValue(@GridGetValue);
  Grid.OnSetValue(@GridSetValue);
  Grid.OnDrawColumnBackground(@GridDrawColumnBackground);
  Grid.OnDrawColumnCell(@GridDrawColumnCell);
  Grid.RowCount(ItemCount);

  AddRowButton.FCreate(FormLayer.Handle);
  AddRowButton.SetBounds(32, 488, 170, 34);
  AddRowButton.Text('Добавить строку');
  AddRowButton.OnClick(@AddRowClick);

  DeleteRowButton.FCreate(FormLayer.Handle);
  DeleteRowButton.SetBounds(216, 488, 190, 34);
  DeleteRowButton.Text('Удалить выбранную');
  DeleteRowButton.OnClick(@DeleteRowClick);

  GridStatus.FCreate(FormLayer.Handle);
  GridStatus.SetBounds(32, 532, 876, 28);
  GridStatus.Text('Выберите строку. Отредактируйте название, папку или состояние прямо в таблице.');
  GridStatus.FontSetting('Segoe UI', 10, $FF596579);
  GridStatus.TextSetting(False, txLeading, txCenter);

  Grid.OnSelChanged(@GridSelectionChanged);
  Grid.OnEditingDone(@GridEditingDone);
  Grid.SelectRow(0);

  InfoLabel.FCreate(FormLayer.Handle);
  InfoLabel.SetBounds(32, 566, 876, 58);
  InfoLabel.Text('Фон, полосы строк и выделение задаются через OnDrawColumnBackground. DefaultDrawing(True) сохраняет штатный текст ячеек; OnDrawColumnCell добавляет только метку: зелёная — пакет включён, контурная — выключен. Ширина меняется перетаскиванием границы заголовка. Диапазонное выделение и настройка рамки редактора wrapper не предоставлены.');
  InfoLabel.FontSetting('Segoe UI', 9, $FF667085);
  InfoLabel.TextSetting(True, txLeading, txCenter);
end;

procedure InitializeWizard();
begin
  EmptyWizardForm(940, 660);
  FMXDesigning;
  FMXForm.Show;
end;
