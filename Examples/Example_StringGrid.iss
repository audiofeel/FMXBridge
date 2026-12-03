[Setup]
AppName=FMXBridge_StringGrid
AppVersion=1.0
CreateAppDir=no
SetupIconFile=Files\setup.ico
//SetupArchitecture=x64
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
  FMXForm           : FForm;
  FormLayer         : FLayout;
  TitleBar          : FWinTitleBar;

  Grid              : FStringGrid;
  ColumnName        : FStringColumn;
  ColumnProgress    : FProgressColumn;
  ColumnCheck       : FCheckColumn;
  ColumnDateTime    : FDateTimeColumn;
  ColumnTime        : FTimeColumn;
  ColumnPopup       : FPopupColumn;
  ColumnCurrency    : FCurrencyColumn;
  ColumnFloat       : FFloatColumn;
  ColumnInteger     : FIntegerColumn;

  TitleLabel        : FLabel;
  DescriptionLabel  : FLabel;
  GridStatus        : FLabel;
  CellValueEdit     : FEdit;

  ReadCellButton    : FButton;
  WriteCellButton   : FButton;
  AddRowButton      : FButton;
  RemoveRowButton   : FButton;

function InitializeSetup(): Boolean;
begin
  FMXForm          := InitFormHandle;
  FormLayer        := InitLayoutHandle;
  TitleBar         := InitWinTitleBarHandle;

  Grid             := InitStringGridHandle;

  ColumnName       := InitStringColumnHandle;
  ColumnProgress   := InitProgressColumnHandle;
  ColumnCheck      := InitCheckColumnHandle;
  ColumnDateTime   := InitDateTimeColumnHandle;
  ColumnTime       := InitTimeColumnHandle;
  ColumnPopup      := InitPopupColumnHandle;
  ColumnCurrency   := InitCurrencyColumnHandle;
  ColumnFloat      := InitFloatColumnHandle;
  ColumnInteger    := InitIntegerColumnHandle;

  TitleLabel       := InitLabelHandle;
  DescriptionLabel := InitLabelHandle;
  GridStatus       := InitLabelHandle;
  CellValueEdit    := InitEditHandle;

  ReadCellButton   := InitButtonHandle;
  WriteCellButton  := InitButtonHandle;
  AddRowButton     := InitButtonHandle;
  RemoveRowButton  := InitButtonHandle;

  Result           := True;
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

    TObject(ReadCellButton.GetObject):
    begin
      if (Grid.GetCol >= 0) and (Grid.GetRow >= 0) then
      begin
        CellValueEdit.Text(Grid.GetCell(Grid.GetCol, Grid.GetRow));
        GridStatus.Text('Прочитано из ячейки: [' +
          IntToStr(Grid.GetCol + 1) + ', ' + IntToStr(Grid.GetRow + 1) + ']');
      end;
    end;

    TObject(WriteCellButton.GetObject):
    begin
      if (Grid.GetCol >= 0) and (Grid.GetRow >= 0) then
      begin
        Grid.SetCell(Grid.GetCol, Grid.GetRow, CellValueEdit.GetText);
        GridStatus.Text('Записано в ячейку: [' +
          IntToStr(Grid.GetCol + 1) + ', ' + IntToStr(Grid.GetRow + 1) + ']');
      end;
    end;

    TObject(AddRowButton.GetObject):
    begin
      Grid.BeginUpdate;
      try
        Grid.RowCount(Grid.GetRowCount + 1);
        Grid.SetCell(0, Grid.GetRowCount - 1,
          'Новый компонент ' + IntToStr(Grid.GetRowCount));
        Grid.SetCell(1, Grid.GetRowCount - 1, '0');
        Grid.SetCell(2, Grid.GetRowCount - 1, 'False');
        Grid.SetCell(3, Grid.GetRowCount - 1, '2026-12-02 00:00');
        Grid.SetCell(4, Grid.GetRowCount - 1, '00:00');
        Grid.SetCell(5, Grid.GetRowCount - 1, 'Новый');
        Grid.SetCell(6, Grid.GetRowCount - 1, '0.00');
        Grid.SetCell(7, Grid.GetRowCount - 1, '0.000');
        Grid.SetCell(8, Grid.GetRowCount - 1, '0');
      finally
        Grid.EndUpdate;
      end;

      Grid.SelectCell(0, Grid.GetRowCount - 1);
    end;

    TObject(RemoveRowButton.GetObject):
    begin
      if Grid.GetRowCount > 1 then
      begin
        if Grid.GetRow >= Grid.GetRowCount - 1 then
          Grid.SelectCell(0, Grid.GetRowCount - 2);

        Grid.RowCount(Grid.GetRowCount - 1);

        GridStatus.Text('Удалена последняя строка. Строк осталось: ' +
          IntToStr(Grid.GetRowCount));
      end;
    end;
  end;
end;

procedure GridSelectionChanged(Sender: TObject);
var
  ColIndex, RowIndex: Integer;
begin
  ColIndex := Grid.GetCol;
  RowIndex := Grid.GetRow;

  if (ColIndex >= 0) and (RowIndex >= 0) then
  begin
    GridStatus.Text('Выбрана ячейка: строка ' + IntToStr(RowIndex + 1) +
      ', столбец ' + IntToStr(ColIndex + 1) +
      '   |   ' + Grid.GetCell(ColIndex, RowIndex));

    CellValueEdit.Text(Grid.GetCell(ColIndex, RowIndex));
  end;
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
  TitleLabel.SetBounds(32, 48, 756, 32);
  TitleLabel.Text('TStringGrid');
  TitleLabel.FontSetting('Segoe UI Semibold', 22, $FF27364A);
  TitleLabel.TextSetting(False, txLeading, txCenter);

  DescriptionLabel.FCreate(FormLayer.Handle);
  DescriptionLabel.SetBounds(32, 82, 756, 24);
  DescriptionLabel.Text('Пример TStringGrid с типизированными колонками FMX и чтением/записью Cells[ACol, ARow]');
  DescriptionLabel.FontSetting('Segoe UI', 11, $FF667085);
  DescriptionLabel.TextSetting(False, txLeading, txCenter);

  Grid.FCreate(FormLayer.Handle);
  Grid.SetBounds(32, 118, 756, 328);
  Grid.RowCount(6);
  Grid.RowHeight(30);
  Grid.ReadOnly(False);
  Grid.DefaultDrawing(True);
  Grid.GridOptions([Editing, ColumnResize, ColumnMove, ColLines, RowLines,
    Header, HeaderClick, AlwaysShowSelection]);
  Grid.FontSetting('Segoe UI', 11, $FF263445);

  ColumnName.FCreate(Grid.Handle);
  ColumnName.Header('Компонент');
  ColumnName.Width(150);
  Grid.AddColumn(ColumnName.Handle);
  ColumnName.HeaderStyledSettings([]);
  ColumnName.HeaderFontSetting('Segoe UI Semibold', 11, $FF263445);
  ColumnName.HeaderTextSetting(False, txLeading, txCenter);

  ColumnProgress.FCreate(Grid.Handle);
  ColumnProgress.Header('Прогресс');
  ColumnProgress.Width(95);
  ColumnProgress.Min(0);
  ColumnProgress.Max(100);
  Grid.AddColumn(ColumnProgress.Handle);
  ColumnProgress.HeaderStyledSettings([]);
  ColumnProgress.HeaderFontSetting('Segoe UI Semibold', 11, $FF263445);
  ColumnProgress.HeaderTextSetting(False, txCenter, txCenter);

  ColumnCheck.FCreate(Grid.Handle);
  ColumnCheck.Header('Включено');
  ColumnCheck.Width(90);
  Grid.AddColumn(ColumnCheck.Handle);
  ColumnCheck.HeaderStyledSettings([]);
  ColumnCheck.HeaderFontSetting('Segoe UI Semibold', 11, $FF263445);
  ColumnCheck.HeaderTextSetting(False, txCenter, txCenter);

  ColumnDateTime.FCreate(Grid.Handle);
  ColumnDateTime.Header('Дата и время');
  ColumnDateTime.Width(130);
  ColumnDateTime.Format('yyyy-mm-dd hh:nn');
  ColumnDateTime.ShowClearButton(True);
  Grid.AddColumn(ColumnDateTime.Handle);
  ColumnDateTime.HeaderStyledSettings([]);
  ColumnDateTime.HeaderFontSetting('Segoe UI Semibold', 11, $FF263445);
  ColumnDateTime.HeaderTextSetting(False, txCenter, txCenter);

  ColumnTime.FCreate(Grid.Handle);
  ColumnTime.Header('Время');
  ColumnTime.Width(85);
  ColumnTime.Format('hh:nn');
  ColumnTime.ShowClearButton(True);
  Grid.AddColumn(ColumnTime.Handle);
  ColumnTime.HeaderStyledSettings([]);
  ColumnTime.HeaderFontSetting('Segoe UI Semibold', 11, $FF263445);
  ColumnTime.HeaderTextSetting(False, txCenter, txCenter);

  ColumnPopup.FCreate(Grid.Handle);
  ColumnPopup.Header('Состояние');
  ColumnPopup.Width(115);
  ColumnPopup.ItemsAdd('Готово');
  ColumnPopup.ItemsAdd('В работе');
  ColumnPopup.ItemsAdd('Тест');
  ColumnPopup.ItemsAdd('Новый');
  Grid.AddColumn(ColumnPopup.Handle);
  ColumnPopup.HeaderStyledSettings([]);
  ColumnPopup.HeaderFontSetting('Segoe UI Semibold', 11, $FF263445);
  ColumnPopup.HeaderTextSetting(False, txLeading, txCenter);

  ColumnCurrency.FCreate(Grid.Handle);
  ColumnCurrency.Header('Стоимость');
  ColumnCurrency.Width(105);
  ColumnCurrency.DecimalDigits(2);
  ColumnCurrency.ShowThousandSeparator(True);
  Grid.AddColumn(ColumnCurrency.Handle);
  ColumnCurrency.HeaderStyledSettings([]);
  ColumnCurrency.HeaderFontSetting('Segoe UI Semibold', 11, $FF263445);
  ColumnCurrency.HeaderTextSetting(False, txCenter, txCenter);

  ColumnFloat.FCreate(Grid.Handle);
  ColumnFloat.Header('Число');
  ColumnFloat.Width(95);
  ColumnFloat.DecimalDigits(3);
  ColumnFloat.ShowThousandSeparator(False);
  Grid.AddColumn(ColumnFloat.Handle);
  ColumnFloat.HeaderStyledSettings([]);
  ColumnFloat.HeaderFontSetting('Segoe UI Semibold', 11, $FF263445);
  ColumnFloat.HeaderTextSetting(False, txCenter, txCenter);

  ColumnInteger.FCreate(Grid.Handle);
  ColumnInteger.Header('Количество');
  ColumnInteger.Width(100);
  ColumnInteger.DecimalDigits(0);
  ColumnInteger.ShowThousandSeparator(True);
  Grid.AddColumn(ColumnInteger.Handle);
  ColumnInteger.HeaderStyledSettings([]);
  ColumnInteger.HeaderFontSetting('Segoe UI Semibold', 11, $FF263445);
  ColumnInteger.HeaderTextSetting(False, txCenter, txCenter);
  Grid.SetCell(0, 0, 'FMXBridge');
  Grid.SetCell(1, 0, '100');
  Grid.SetCell(2, 0, 'True');
  Grid.SetCell(3, 0, '2026-12-02 08:00');
  Grid.SetCell(4, 0, '08:00');
  Grid.SetCell(5, 0, 'Готово');
  Grid.SetCell(6, 0, '1499.00');
  Grid.SetCell(7, 0, '1.250');
  Grid.SetCell(8, 0, '12');

  Grid.SetCell(0, 1, 'FMXPixie');
  Grid.SetCell(1, 1, '80');
  Grid.SetCell(2, 1, 'True');
  Grid.SetCell(3, 1, '2026-12-01 14:30');
  Grid.SetCell(4, 1, '14:30');
  Grid.SetCell(5, 1, 'В работе');
  Grid.SetCell(6, 1, '250.50');
  Grid.SetCell(7, 1, '0.875');
  Grid.SetCell(8, 1, '3');

  Grid.SetCell(0, 2, 'FAExtract');
  Grid.SetCell(1, 2, '55');
  Grid.SetCell(2, 2, 'False');
  Grid.SetCell(3, 2, '2026-11-30 09:15');
  Grid.SetCell(4, 2, '09:15');
  Grid.SetCell(5, 2, 'Тест');
  Grid.SetCell(6, 2, '99.90');
  Grid.SetCell(7, 2, '3.141');
  Grid.SetCell(8, 2, '42');

  Grid.SetCell(0, 3, 'INIEx');
  Grid.SetCell(1, 3, '100');
  Grid.SetCell(2, 3, 'True');
  Grid.SetCell(3, 3, '2026-11-29 17:45');
  Grid.SetCell(4, 3, '17:45');
  Grid.SetCell(5, 3, 'Готово');
  Grid.SetCell(6, 3, '0.00');
  Grid.SetCell(7, 3, '-2.500');
  Grid.SetCell(8, 3, '0');

  Grid.SetCell(0, 4, 'TGrid');
  Grid.SetCell(1, 4, '75');
  Grid.SetCell(2, 4, 'True');
  Grid.SetCell(3, 4, '2026-11-28 12:00');
  Grid.SetCell(4, 4, '12:00');
  Grid.SetCell(5, 4, 'В работе');
  Grid.SetCell(6, 4, '75.25');
  Grid.SetCell(7, 4, '10.125');
  Grid.SetCell(8, 4, '7');

  Grid.SetCell(0, 5, 'TStringGrid');
  Grid.SetCell(1, 5, '25');
  Grid.SetCell(2, 5, 'False');
  Grid.SetCell(3, 5, '2026-11-27 06:30');
  Grid.SetCell(4, 5, '06:30');
  Grid.SetCell(5, 5, 'Новый');
  Grid.SetCell(6, 5, '5000.00');
  Grid.SetCell(7, 5, '99.999');
  Grid.SetCell(8, 5, '1000');

  CellValueEdit.FCreate(FormLayer.Handle);
  CellValueEdit.SetBounds(32, 466, 350, 32);
  CellValueEdit.TextPrompt('Значение выбранной ячейки');
  CellValueEdit.FontSetting('Segoe UI', 11, $FF263445);

  ReadCellButton.FCreate(FormLayer.Handle);
  ReadCellButton.SetBounds(392, 466, 90, 32);
  ReadCellButton.Text('Прочитать');
  ReadCellButton.OnClick(@CommonOnClick);

  WriteCellButton.FCreate(FormLayer.Handle);
  WriteCellButton.SetBounds(490, 466, 90, 32);
  WriteCellButton.Text('Записать');
  WriteCellButton.OnClick(@CommonOnClick);

  AddRowButton.FCreate(FormLayer.Handle);
  AddRowButton.SetBounds(588, 466, 104, 32);
  AddRowButton.Text('Добавить');
  AddRowButton.OnClick(@CommonOnClick);

  RemoveRowButton.FCreate(FormLayer.Handle);
  RemoveRowButton.SetBounds(700, 466, 88, 32);
  RemoveRowButton.Text('Убрать');
  RemoveRowButton.OnClick(@CommonOnClick);

  GridStatus.FCreate(FormLayer.Handle);
  GridStatus.SetBounds(32, 510, 756, 32);
  GridStatus.Text('Выберите ячейку таблицы');
  GridStatus.FontSetting('Segoe UI', 10, $FF596579);
  GridStatus.TextSetting(False, txLeading, txCenter);

  // The label and edit control exist before selection events are connected.
  Grid.OnSelChanged(@GridSelectionChanged);
  Grid.SelectCell(0, 0);
end;

procedure InitializeWizard();
begin
  EmptyWizardForm(820, 570);
  FMXDesigning;
  FMXForm.Show;
end;
