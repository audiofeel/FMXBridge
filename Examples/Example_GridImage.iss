[Setup]
AppName=FMXBridge_GridImage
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
  ColumnImage         : FImageColumn;
  TitleLabel          : FLabel;
  DescriptionLabel    : FLabel;
  GridStatus          : FLabel;
  ChooseImageButton   : FButton;
  ClearImageButton    : FButton;

function InitializeSetup(): Boolean;
begin
  FMXForm           := InitFormHandle;
  FormLayer         := InitLayoutHandle;
  TitleBar          := InitWinTitleBarHandle;

  Grid              := InitGridHandle;
  ColumnImage       := InitImageColumnHandle;
  TitleLabel        := InitLabelHandle;
  DescriptionLabel  := InitLabelHandle;
  GridStatus        := InitLabelHandle;
  ChooseImageButton := InitButtonHandle;
  ClearImageButton  := InitButtonHandle;
  Result            := True;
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
var
  FileName: String;
  RowIndex: Integer;
begin
  case Sender of
    TObject(TitleBar.GetObjectMinBtn):
      FMXForm.Minimize;

    TObject(TitleBar.GetObjectCloseBtn):
      WizardForm.Close;

    TObject(ChooseImageButton.GetObject):
    begin
      RowIndex := Grid.GetRow;
      if RowIndex < 0 then
      begin
        RowIndex := 0;
        Grid.SelectCell(0, RowIndex);
      end;

      FileName := '';
      if GetOpenFileName('Выберите изображение', FileName, '',
        'Изображения (*.bmp;*.png;*.jpg;*.jpeg)|*.bmp;*.png;*.jpg;*.jpeg|Все файлы (*.*)|*.*',
        '') then
      begin
        Grid.SetBitmapCell(0, RowIndex, FileName);
        GridStatus.Text('Изображение загружено в строку ' +
          IntToStr(RowIndex + 1) + ': ' + ExtractFileName(FileName));
      end;
    end;

    TObject(ClearImageButton.GetObject):
    begin
      RowIndex := Grid.GetRow;
      if RowIndex >= 0 then
      begin
        Grid.ClearBitmapCell(0, RowIndex);
        GridStatus.Text('Изображение удалено из строки ' +
          IntToStr(RowIndex + 1));
      end;
    end;
  end;
end;

procedure GridSelectionChanged(Sender: TObject);
var
  RowIndex: Integer;
begin
  RowIndex := Grid.GetRow;
  if RowIndex >= 0 then
  begin
    if Grid.HasBitmapCell(0, RowIndex) then
      GridStatus.Text('Выбрана строка ' + IntToStr(RowIndex + 1) +
        ' — изображение назначено')
    else
      GridStatus.Text('Выбрана строка ' + IntToStr(RowIndex + 1) +
        ' — изображение не выбрано');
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
  TitleLabel.SetBounds(32, 42, 656, 34);
  TitleLabel.Text('TGrid + TImageColumn');
  TitleLabel.FontSetting('Segoe UI Semibold', 23, $FF27364A);
  TitleLabel.TextSetting(False, txLeading, txCenter);

  DescriptionLabel.FCreate(FormLayer.Handle);
  DescriptionLabel.SetBounds(32, 82, 656, 28);
  DescriptionLabel.Text('Изображения хранятся как TBitmap, без преобразования в строку');
  DescriptionLabel.FontSetting('Segoe UI', 12, $FF667085);
  DescriptionLabel.TextSetting(False, txLeading, txCenter);

  Grid.FCreate(FormLayer.Handle);
  Grid.SetBounds(32, 120, 656, 328);
  Grid.RowCount(5);
  Grid.RowHeight(60);
  Grid.ReadOnly(True);
  Grid.GridOptions([ColumnResize, ColLines, RowLines, Header, AlwaysShowSelection]);

  ColumnImage.FCreate(Grid.Handle);
  ColumnImage.Header('Изображение');
  ColumnImage.Width(300);
  ColumnImage.PreviewSize(52, 48);
  ColumnImage.ReadOnly(True);
  Grid.AddColumn(ColumnImage.Handle);
  ColumnImage.HeaderStyledSettings([]);
  ColumnImage.HeaderFontSetting('Segoe UI Semibold', 12, $FF263445);
  ColumnImage.HeaderTextSetting(False, txCenter, txCenter);

  ChooseImageButton.FCreate(FormLayer.Handle);
  ChooseImageButton.SetBounds(32, 466, 190, 34);
  ChooseImageButton.Text('Выбрать изображение');
  ChooseImageButton.OnClick(@CommonOnClick);

  ClearImageButton.FCreate(FormLayer.Handle);
  ClearImageButton.SetBounds(232, 466, 170, 34);
  ClearImageButton.Text('Удалить изображение');
  ClearImageButton.OnClick(@CommonOnClick);

  GridStatus.FCreate(FormLayer.Handle);
  GridStatus.SetBounds(32, 510, 656, 28);
  GridStatus.Text('Выберите строку и нажмите «Выбрать изображение»');
  GridStatus.FontSetting('Segoe UI', 11, $FF596579);
  GridStatus.TextSetting(False, txLeading, txCenter);

  Grid.OnSelChanged(@GridSelectionChanged);
  Grid.SelectCell(0, 0);
end;

procedure InitializeWizard();
begin
  EmptyWizardForm(720, 560);
  FMXDesigning;
  FMXForm.Show;
end;
