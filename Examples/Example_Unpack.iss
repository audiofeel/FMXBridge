
#define AppName "Alan Wake - Remastered"

; Архивы
#define DataPassword "test123"
#define Data1 "data1.bin"
#define Data2 "data2.bin"
//#define Data3 "data3.bin"

; Компоненты
#define Compo1Name "English Pack"
#define Compo1File "data-english.bin"

#define Compo2Name "Russian Pack"
#define Compo2File "data-russian.bin"

#define Compo3Name "Bonus Materials"
#define Compo3File "data-bonus.bin"

#define Compo4Name "Developer Commentary"
#define Compo4File "data-extras.bin"

; Распространяемые пакеты
#define Redist1Name "Microsoft DirectX"
#define Redist1File "Redist\dxwebsetup.exe"
#define Redist1Args "/Q"

#define Redist2Name "Visual C++ Redistributable 2008 SP1"
#define Redist2File "Redist\vcredist_x64.exe"
#define Redist2Args "/install /quiet /norestart"

; Ярлыки
#define AppExe1Name "Alan Wake"
#define AppExe1File "AlanWake.exe"
#define AppExe1WorkingDir ""

#define AppExe2Name "Alan Wake"
#define AppExe2File "AlanWake.exe"
#define AppExe2WorkingDir ""

[Setup]
AppId={#AppName}
AppName={#AppName}
AppVersion=1.0
Compression=zip
DefaultDirName={autopf}\{#SetupSetting('AppName')}
DefaultGroupName={#SetupSetting('AppName')}
DirExistsWarning=False
DisableProgramGroupPage=True
DisableReadyPage=False
DisableWelcomePage=False
ExtraDiskSpaceRequired=97534221280
SetupArchitecture=x64
SetupIconFile=Files\setup.ico
UninstallDisplayIcon={uninstallexe}
UsePreviousAppDir=False
UsePreviousGroup=False

[Files]
Source: "Modules\FMXBridge.dll"; Flags: dontcopy
Source: "Unpack\unarc.dll"; Flags: dontcopy

Source: "Files\Styles\Hexe.fsf"; Flags: dontcopy
Source: "Files\Images\Img2.jpg"; Flags: dontcopy
Source: "Files\SpriteImages\button1.png"; Flags: dontcopy
Source: "Files\Music\music.mp3"; Flags: dontcopy
Source: "Files\setup.ico"; Flags: dontcopy

[Icons]
#ifdef AppExe1Name
Name: {autodesktop}\{#AppExe1Name}; Filename: {app}\{#AppExe1File}; WorkingDir: {app}\{#AppExe1WorkingDir}; Check: CreateShortcuts1;
#endif

#ifdef AppExe2Name
Name: {group}\{#AppExe2Name}; Filename: {app}\{#AppExe2File}; WorkingDir: {app}\{#AppExe2WorkingDir}; Check: CreateShortcuts2;
Name: {group}\Uninstall; Filename: {uninstallexe}; Check: CreateShortcuts2;
#endif

[Run]
; Inno Setup запускает записи этой секции по порядку. waituntilterminated заставляет дождаться
; завершения текущего пакета, прежде чем запускать следующий. Проверка не допускает запуск
; распространяемых пакетов, если распаковка не удалась или пользователь снял флажок.
#ifdef Redist1Name
Filename: "{src}\{#Redist1File}"; Parameters: "{#Redist1Args}"; StatusMsg: "Installing DirectX Runtime..."; Flags: waituntilterminated; Check: ShouldInstallRedists
#endif

#ifdef Redist2Name
Filename: "{src}\{#Redist2File}"; Parameters: "{#Redist2Args}"; StatusMsg: "Installing Microsoft Visual C++ 2015 x64 Redistributable..."; Flags: waituntilterminated; Check: ShouldInstallRedists
#endif

[Code]
#include "Modules\FMXBridgeHandle.iss"
#include "Modules\FAExtract.Manifest.iss"

function FAGetTickCount64: Int64;
  external 'GetTickCount64@kernel32.dll stdcall';

var
  FMXForm     : FForm;
  FormLayer   : FLayout;
  TitleBar    : FWinTitleBar;

  AudioPlayer   : FAudioPlayer;
  Spectrum      : FAudioSpectrum;
  SpectrumClick : FLayout;

  StorageInfo : FStorageInfo;
  FormatUtils : FFormatUtils;

  Extractor                  : FFAExtract;
  EngineInitError            : String;
  QueueErrorMessage          : String;
  ExtractionStartTick        : Int64;
  ExtractionSucceeded        : Boolean;
  ExitDialogPausedExtraction : Boolean;
  ExtractionCancelled        : Boolean;

  PageControl : FPageControl;

  Page1        : FPageItem;
  Page1Rect    : FRectangle;
  Page1Title   : FText;
  Page1Caption : FText;

  Page2           : FPageItem;
  Page2Rect       : FRectangle;
  Page2Title      : FText;
  Page2Caption    : FText;
  Page2Edit       : FEdit;
  Page2FreeSpace  : FText;
  Page2UsedSpace  : FText;
  Page2TotalSpace : FText;
  Page2Arc        : FShapeArc;

  Page3             : FPageItem;
  Page3Rect         : FRectangle;
  Page3Title        : FText;
  Page3CompoTxt     : FText;
  Page3ExtraTxt     : FText;
  Compo1CheckBox    : FCheckBox;
  Compo2CheckBox    : FCheckBox;
  Compo3CheckBox    : FCheckBox;
  Compo4CheckBox    : FCheckBox;
  DesktopCheckBox   : FCheckBox;
  StartMenuCheckBox : FCheckBox;
  RedistCheckBox    : FCheckBox;

  Page4        : FPageItem;
  Page4Rect    : FRectangle;
  Page4Title   : FText;
  Page4Caption : FText;
  CurrentPBar  : FShapeProgressBar;
  OverallPBar  : FShapeProgressBar;
  CurrentTxt   : FText;
  OverallTxt   : FText;
  RemainingTxt : FText;
  ElapsedTxt   : FText;
  AvgSpeedTxt  : FText;

  Page5        : FPageItem;
  Page5Rect    : FRectangle;
  Page5Title   : FText;
  Page5Caption : FText;

  BackBtn  : FImageButton;
  NextBtn  : FImageButton;
  CloseBtn : FImageButton;

  ExitForm         : FMsgForm;
  ExitFormTitle    : FText;
  ExitFormCaption  : FText;
  ExitFormYesBtn   : FImageButton;
  ExitFormNoBtn    : FImageButton;

procedure FMXInit;
begin
  FMXForm     := InitFormHandle;
  FormLayer   := InitLayoutHandle;
  TitleBar    := InitWinTitleBarHandle;

  AudioPlayer   := InitAudioPlayer;
  Spectrum      := InitAudioPlayerSpectrum(AudioPlayer);
  SpectrumClick := InitLayoutHandle;

  StorageInfo := InitStorageInfo;
  FormatUtils := InitFormatUtils;

  PageControl := InitPageControlHandle;

  Page1        := InitPageItemHandle;
  Page1Rect    := InitRectangleHandle;
  Page1Title   := InitTextHandle;
  Page1Caption := InitTextHandle;

  Page2           := InitPageItemHandle;
  Page2Rect       := InitRectangleHandle;
  Page2Title      := InitTextHandle;
  Page2Caption    := InitTextHandle;
  Page2Edit       := InitEditHandle;
  Page2FreeSpace  := InitTextHandle;
  Page2UsedSpace  := InitTextHandle;
  Page2TotalSpace := InitTextHandle;
  Page2Arc        := InitShapeArcHandle;

  Page3             := InitPageItemHandle;
  Page3Rect         := InitRectangleHandle;
  Page3Title        := InitTextHandle;
  Page3CompoTxt     := InitTextHandle;
  Page3ExtraTxt     := InitTextHandle;
  Compo1CheckBox    := InitCheckBoxHandle;
  Compo2CheckBox    := InitCheckBoxHandle;
  Compo3CheckBox    := InitCheckBoxHandle;
  Compo4CheckBox    := InitCheckBoxHandle;
  DesktopCheckBox   := InitCheckBoxHandle;
  StartMenuCheckBox := InitCheckBoxHandle;
  RedistCheckBox    := InitCheckBoxHandle;

  Page4        := InitPageItemHandle;
  Page4Rect    := InitRectangleHandle;
  Page4Title   := InitTextHandle;
  Page4Caption := InitTextHandle;
  CurrentPBar  := InitShapeProgressBarHandle;
  OverallPBar  := InitShapeProgressBarHandle;
  CurrentTxt   := InitTextHandle;
  OverallTxt   := InitTextHandle;
  RemainingTxt := InitTextHandle;
  ElapsedTxt   := InitTextHandle;
  AvgSpeedTxt  := InitTextHandle;

  Page5        := InitPageItemHandle;
  Page5Rect    := InitRectangleHandle;
  Page5Title   := InitTextHandle;
  Page5Caption := InitTextHandle;

  BackBtn  := InitImageButtonHandle;
  NextBtn  := InitImageButtonHandle;
  CloseBtn := InitImageButtonHandle;

  ExitForm         := InitMsgFormHandle;
  ExitFormTitle    := InitTextHandle;
  ExitFormCaption  := InitTextHandle;
  ExitFormYesBtn   := InitImageButtonHandle;
  ExitFormNoBtn    := InitImageButtonHandle;
end;

function InitializeSetup(): Boolean;
begin
  FMXInit;
  Result := True;
end;

procedure DeinitializeSetup();
begin
  if Spectrum <> nil then
  begin
    Spectrum.SetViewActive(False);
    Spectrum.SetEnabled(False);
  end;

  if AudioPlayer <> nil then
    AudioPlayer.ShutDown;

  Spectrum := nil;
  AudioPlayer := nil;

  { Освобождаем FAExtract: его объект и загруженный unarc.dll больше не должны
    использоваться к моменту завершения FMXBridge. }
  if Extractor <> nil then
  begin
    Extractor.Shutdown;
    Extractor := nil;
  end;

  FMXBridgeShutDown;
end;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

#ifdef AppExe1Name
function CreateShortcuts1:Boolean;
begin
  { Не создаём ярлык после ошибки или отмены распаковки, даже если флажок был отмечен. }
  Result := ExtractionSucceeded and DesktopCheckBox.IsChecked;
end;
#endif

#ifdef AppExe2Name
function CreateShortcuts2:Boolean;
begin
  { Ярлык в меню «Пуск» также разрешён только после успешной распаковки. }
  Result := ExtractionSucceeded and StartMenuCheckBox.IsChecked;
end;
#endif

function ShouldInstallRedists: Boolean;
begin
  { Распространяемые пакеты нужны только после успешной распаковки и по явному выбору пользователя. }
  Result := ExtractionSucceeded and RedistCheckBox.IsChecked;
end;

{ StorageInfo хранит сведения о дисках отдельно; по букве выбранного пути находим
  соответствующий индекс, чтобы не обращаться к данным диска по неверному индексу. }
function GetStorageIndex(const APath: string): Integer;
var
  Drive: string;
  i: Integer;
begin
  Result:= -1;

  Drive:= UpperCase(ExtractFileDrive(APath));

  if Drive = '' then
    Exit;

  for i:= 0 to StorageInfo.Count - 1 do
  begin
    if UpperCase(StorageInfo.Letter(i)) = Drive then
    begin
      Result:= i;
      Exit;
    end;
  end;
end;

procedure CalcSize;
var
  StorageIndex: Integer;
begin
  StorageInfo.Refresh;
  StorageIndex:= GetStorageIndex(WizardForm.DirEdit.Text);

  if StorageIndex >= 0 then
  begin
    Page2Arc.Value(StorageInfo.DiskLoad(StorageIndex));

    Page2FreeSpace.Text(CnvtUTF32ToUTF16('U+2756') + ' Free Disk Space:' + #9 + FormatUtils.MbOrTb(StorageInfo.SpaceFree(StorageIndex), 1, 'Mb', 'Gb', 'Tb'));
    Page2UsedSpace.Text(CnvtUTF32ToUTF16('U+2756') + ' Used Disk Space:' + #9 + FormatUtils.MbOrTb(StorageInfo.SpaceUsed(StorageIndex), 1, 'Mb', 'Gb', 'Tb') + '  (' + IntToStr(StorageInfo.DiskLoad(StorageIndex)) + '%)');
    Page2TotalSpace.Text(CnvtUTF32ToUTF16('U+2756') + ' Total Disk Space:' + #9 + FormatUtils.MbOrTb(StorageInfo.SpaceTotal(StorageIndex), 1, 'Mb', 'Gb', 'Tb'));
  end;
end;

procedure EditOnTyping(Sender: TObject);
begin
  WizardForm.DirEdit.Text:= Page2Edit.GetText;
  CalcSize;
end;

procedure PageControlOnChange(Sender: TObject);
begin
  { Индексы страниц FMX: 0 — приветствие, 1 — каталог, 2 — компоненты,
    3 — распаковка, 4 — завершение. Эти страницы синхронизируются со страницами Inno Setup. }
  CalcSize;

  case PageControl.ActivePageIndex of
    0:
    begin
      BackBtn.Visible(False);
    end;

    1:
    begin
      BackBtn.Visible(True);
      NextBtn.Text('Proceed');
    end;

    2:
    begin
      BackBtn.Visible(True);
      NextBtn.Text('Install');
    end;

    3:
    begin
      BackBtn.Visible(False);
      NextBtn.Visible(False);
      CloseBtn.Text('Cancel');
    end;

    4:
    begin
      CloseBtn.Text('Finish');
    end;

  end;

end;

function BuildArchiveQueue: Boolean; forward;

procedure CommonOnClick(Sender: TObject);
var
  NewDir: WideString;
begin
  case Sender of

    TObject(TitleBar.GetObjectMinBtn):
      FMXForm.Minimize;

    TObject(TitleBar.GetObjectCloseBtn),
    TObject(CloseBtn.GetObject):
    begin
      { На финальной странице стандартная кнопка Next завершает Inno Setup.
        На остальных страницах те же элементы открывают диалог подтверждения выхода. }
      if PageControl.ActivePageIndex = 4 then
      begin
        WizardForm.NextButton.OnClick(Sender);
        Exit;
      end;

      ExitDialogPausedExtraction := False;

      { При открытии диалога приостанавливаем только реально выполняющуюся распаковку.
        Флаг нужен, чтобы кнопка «Нет» возобновляла работу лишь тогда, когда паузу
        установил именно этот диалог. }
      if (PageControl.ActivePageIndex = 3) and
        (Extractor <> nil) and
        (Extractor.GetState = FAEXTRACT_STATE_EXTRACTING) then
      begin
        Extractor.Pause;
        ExitDialogPausedExtraction := True;
      end;

      ExitForm.Show;
    end;

    TObject(ExitFormYesBtn.GetObject):
    begin
      { Если диалог был открыт во время распаковки, отменяем именно FAExtract,
        а не весь мастер Inno Setup. В остальных случаях используется штатная отмена. }
      if ExitDialogPausedExtraction and (Extractor <> nil) then
      begin
        Extractor.Cancel;
        ExitDialogPausedExtraction := False;
        ExitForm.Close;
      end
      else
        WizardForm.CancelButton.OnClick(Sender);
    end;

    TObject(ExitFormNoBtn.GetObject):
    begin
      { Возобновляем распаковку только если перед показом диалога сами поставили её на паузу. }
      if ExitDialogPausedExtraction and (Extractor <> nil) then
      begin
        Extractor.Resume;
        ExitDialogPausedExtraction := False;
      end;

      ExitForm.Close;
    end;

    TObject(NextBtn.GetObject):
    begin
      case PageControl.ActivePageIndex of

        0:
        begin
          { Синхронизируем две системы навигации: сначала Inno Setup переводит свою страницу, затем FMX PageControl переключается только после подтверждения успешного перехода. }
          WizardForm.NextButton.OnClick(Sender);

          if WizardForm.CurPageID = wpSelectDir then
            PageControl.NextPage(pmNormal);
        end;

        1:
        begin
          { Страница каталога в Inno Setup должна перейти в Ready до переключения соответствующей страницы FMX. Это сохраняет синхронность обеих систем навигации. }
          WizardForm.NextButton.OnClick(Sender);

          if WizardForm.CurPageID = wpReady then
            PageControl.NextPage(pmNormal);
        end;

        2:
        begin
          { Сначала формируем очередь и проверяем наличие всех выбранных архивов. При ошибке остаёмся на странице компонентов и не начинаем установку. }
          if not BuildArchiveQueue then
          begin
            MsgBox(QueueErrorMessage, mbError, MB_OK);
            Exit;
          end;

          { Показываем страницу прогресса FMX до запуска ssInstall, чтобы пользователь видел её с самого начала распаковки. }
          PageControl.NextPage(pmNormal);

          { Штатный переход Inno Setup запускает ssInstall; в CurStepChanged на этом этапе вызывается ExtractAll. }
          WizardForm.NextButton.OnClick(Sender);
        end;

      end;
    end;

    TObject(BackBtn.GetObject):
    begin
      case PageControl.ActivePageIndex of

        1:
        begin
          { Сначала возвращаем штатную страницу Inno Setup; страницу FMX переключаем назад только если переход действительно состоялся. }
          WizardForm.BackButton.OnClick(Sender);

          if WizardForm.CurPageID = wpWelcome then
            PageControl.BackPage(pmReverse);
        end;

        2:
        begin
          { Синхронизируем возврат обеих систем навигации: FMX переключается назад только после успешного перехода Inno Setup. }
          WizardForm.BackButton.OnClick(Sender);

          if WizardForm.CurPageID = wpSelectDir then
            PageControl.BackPage(pmReverse);
        end;

      end;
    end;

    TObject(Page2Edit.GetSearchBtnObject):
    begin
      if BrowseDialog('Browse For Folder', NewDir) then
      begin
        WizardForm.DirEdit.Text:= AddBackslash(NewDir) + '{#SetupSetting('AppName')}';
        Page2Edit.Text(MinimizePathName(WizardForm.DirEdit.Text, WizardForm.DirEdit.Font, Round(Page2Edit.GetWidth)));
      end;
      CalcSize;
    end;

    TObject(SpectrumClick.GetObject):
    begin
      if AudioPlayer.IsPlaying then
        AudioPlayer.Pause
      else if AudioPlayer.IsPaused then
        AudioPlayer.Resume
      else
        AudioPlayer.Play;
    end;

  end;
end;

procedure FMXDesigning;
begin
  FMXForm.FCreateBlankForm(WizardForm.Handle, 0, ExtractAndLoad('Img2.jpg'), True);
  FMXForm.LoadStyleFromFile(ExtractAndLoad('Hexe.fsf'), 0);

  FormLayer.FCreate(FMXForm.Handle);
  FormLayer.Align(Client);

  TitleBar.FCreate(FormLayer.Handle, True);
  TitleBar.MinimizeBtnOnClick(@CommonOnClick);
  TitleBar.CloseBtnOnClick(@CommonOnClick);

  PageControl.FCreate(FormLayer.Handle);
  PageControl.SetBounds(0, 30, 820, 470);
  PageControl.Duration(0.2);
  PageControl.Direction(pdFade);
  PageControl.OnChange(@PageControlOnChange);

  Page1.FCreate(PageControl.Handle);

  Page1Rect.FCreate(Page1.Handle);
  Page1Rect.SetBounds(160, 70, 500, 300);
  Page1Rect.CornerStyle(8, 8, [tcTopLeft, tcTopRight, tcBottomLeft, tcBottomRight], ctRound);
  Page1Rect.FillGradient($4D2F4F4F, $FF2F4F4F, gsRadial);
  Page1Rect.StrokeColor(ALSilver);
  Page1Rect.StrokeSetting(1.0, scRound, sdDash, sjBevel);
  Page1Rect.HitTest(False);

  Page1Title.FCreate(Page1Rect.Handle);
  Page1Title.SetBounds(0, 20, 500, 65);
  Page1Title.Text('Welcome');
  Page1Title.FontSetting('Bahnschrift', 50, ALPalegoldenrod);
  Page1Title.TextSetting(False, txCenter, txLeading);
  Page1Title.HitTest(False);

  Page1Caption.FCreate(Page1Rect.Handle);
  Page1Caption.SetBounds(0, 140, 500, 65);
  Page1Caption.Text('Welcome to the {#SetupSetting('AppName')} Installation Wizard.');
  Page1Caption.FontSetting('Bahnschrift', 20, ALMintcream);
  Page1Caption.TextSetting(True, txCenter, txCenter);
  Page1Caption.HitTest(False);

  Page2.FCreate(PageControl.Handle);

  Page2Rect.FCreate(Page2.Handle);
  Page2Rect.SetBounds(105, 50, 610, 340);
  Page2Rect.CornerStyle(8, 8, [tcTopLeft, tcTopRight, tcBottomLeft, tcBottomRight], ctRound);
  Page2Rect.FillGradient($4D2F4F4F, $FF2F4F4F, gsRadial);
  Page2Rect.StrokeColor(ALSilver);
  Page2Rect.StrokeSetting(1.0, scRound, sdDash, sjBevel);
  Page2Rect.HitTest(False);

  Page2Title.FCreate(Page2Rect.Handle);
  Page2Title.SetBounds(0, 9, 610, 45);
  Page2Title.Text('Select Destination');
  Page2Title.FontSetting('Bahnschrift', 30, ALPalegoldenrod);
  Page2Title.TextSetting(False, txCenter, txLeading);
  Page2Title.HitTest(False);

  Page2Caption.FCreate(Page2Rect.Handle);
  Page2Caption.SetBounds(20, 70, 590, 24);
  Page2Caption.Text('Select the installation directory.');
  Page2Caption.FontSetting('Bahnschrift', 18, ALMintcream);
  Page2Caption.TextSetting(False, txLeading, txLeading);
  Page2Caption.HitTest(False);

  Page2Edit.FCreate(Page2Rect.Handle);
  Page2Edit.SetBounds(20, 110, 569, 23);
  Page2Edit.Text(MinimizePathName(WizardForm.DirEdit.Text, WizardForm.DirEdit.Font, Round(Page2Edit.GetWidth)));
  Page2Edit.FontSetting('Bahnschrift', 14, ALDarkslategray);
  Page2Edit.AddSearchButton(@CommonOnClick);
  Page2Edit.OnTyping(@EditOnTyping);

  Page2FreeSpace.FCreate(Page2Rect.Handle);
  Page2FreeSpace.SetBounds(40, 188, 420, 30);
  Page2FreeSpace.Text(CnvtUTF32ToUTF16('U+2756') + ' Free Disk Space:');
  Page2FreeSpace.FontSetting('Bahnschrift', 16, $FFC0DCC0);
  Page2FreeSpace.TextSetting(False, txLeading, txLeading);
  Page2FreeSpace.HitTest(False);

  Page2UsedSpace.FCreate(Page2Rect.Handle);
  Page2UsedSpace.SetBounds(40, Page2FreeSpace.GetTop + Page2FreeSpace.GetHeight, 420, 30);
  Page2UsedSpace.Text(CnvtUTF32ToUTF16('U+2756') + ' Used Disk Space:');
  Page2UsedSpace.FontSetting('Bahnschrift', 16, $FFC0DCC0);
  Page2UsedSpace.TextSetting(False, txLeading, txLeading);
  Page2UsedSpace.HitTest(False);

  Page2TotalSpace.FCreate(Page2Rect.Handle);
  Page2TotalSpace.SetBounds(40, Page2UsedSpace.GetTop + Page2UsedSpace.GetHeight, 420, 30);
  Page2TotalSpace.Text(CnvtUTF32ToUTF16('U+2756') + ' Total Disk Space:');
  Page2TotalSpace.FontSetting('Bahnschrift', 16, $FFC0DCC0);
  Page2TotalSpace.TextSetting(False, txLeading, txLeading);
  Page2TotalSpace.HitTest(False);

  Page2Arc.FCreate(Page2Rect.Handle);
  Page2Arc.SetBounds(450, 175, 115);
  Page2Arc.BackStrokeColor($FFA4B4AA);
  Page2Arc.StrokeColor($FF46A0C2);
  Page2Arc.StrokeSetting(8, scRound, sdSolid);
  Page2Arc.FontSetting('Bahnschrift', 26, $FF46A0C2);
  Page2Arc.Max(100);

  Page3.FCreate(PageControl.Handle);

  Page3Rect.FCreate(Page3.Handle);
  Page3Rect.SetBounds(105, 50, 610, 340);
  Page3Rect.CornerStyle(8, 8, [tcTopLeft, tcTopRight, tcBottomLeft, tcBottomRight], ctRound);
  Page3Rect.FillGradient($4D2F4F4F, $FF2F4F4F, gsRadial);
  Page3Rect.StrokeColor(ALSilver);
  Page3Rect.StrokeSetting(1.0, scRound, sdDash, sjBevel);
  Page3Rect.HitTest(False);

  Page3Title.FCreate(Page3Rect.Handle);
  Page3Title.SetBounds(0, 9, 610, 45);
  Page3Title.Text('Select Components');
  Page3Title.FontSetting('Bahnschrift', 30, ALPalegoldenrod);
  Page3Title.TextSetting(False, txCenter, txLeading);
  Page3Title.HitTest(False);

  Page3CompoTxt.FCreate(Page3Rect.Handle);
  Page3CompoTxt.SetBounds(20, 70, 590, 24);
  Page3CompoTxt.Text('Select Components to Install of your choice.');
  Page3CompoTxt.FontSetting('Bahnschrift', 18, ALMintcream);
  Page3CompoTxt.TextSetting(False, txLeading, txLeading);
  Page3CompoTxt.HitTest(False);

  Page3ExtraTxt.FCreate(Page3Rect.Handle);
  Page3ExtraTxt.SetBounds(20, 210, 590, 24);
  Page3ExtraTxt.Text('Extra Configuration');
  Page3ExtraTxt.FontSetting('Bahnschrift', 18, ALMintcream);
  Page3ExtraTxt.TextSetting(False, txLeading, txLeading);
  Page3ExtraTxt.HitTest(False);

#ifdef Compo1Name
  Compo1CheckBox.FCreate(Page3Rect.Handle);
  Compo1CheckBox.SetBounds(40, 108, 270, 24);
  Compo1CheckBox.FontSetting('Bahnschrift', 13, ALMintcream);
  Compo1CheckBox.Text('{#Compo1Name}');
  Compo1CheckBox.SetChecked(True);
#endif

#ifdef Compo2Name
  Compo2CheckBox.FCreate(Page3Rect.Handle);
  Compo2CheckBox.SetBounds(40, 138, 270, 24);
  Compo2CheckBox.FontSetting('Bahnschrift', 13, ALMintcream);
  Compo2CheckBox.Text('{#Compo2Name}');
  Compo2CheckBox.SetChecked(True);
#endif

#ifdef Compo3Name
  Compo3CheckBox.FCreate(Page3Rect.Handle);
  Compo3CheckBox.SetBounds(318, 108, 270, 24);
  Compo3CheckBox.FontSetting('Bahnschrift', 13, ALMintcream);
  Compo3CheckBox.Text('{#Compo3Name}');
  Compo3CheckBox.SetChecked(True);
#endif

#ifdef Compo4Name
  Compo4CheckBox.FCreate(Page3Rect.Handle);
  Compo4CheckBox.SetBounds(318, 138, 270, 24);
  Compo4CheckBox.FontSetting('Bahnschrift', 13, ALMintcream);
  Compo4CheckBox.Text('{#Compo4Name}');
  Compo4CheckBox.SetChecked(True);
#endif

#ifdef AppExe1Name
  DesktopCheckBox.FCreate(Page3Rect.Handle);
  DesktopCheckBox.SetBounds(40, 250, 270, 24);
  DesktopCheckBox.FontSetting('Bahnschrift', 13, ALMintcream);
  DesktopCheckBox.Text('Create a Desktop Shortcut');
  DesktopCheckBox.SetChecked(True);
#endif

#ifdef AppExe2Name
  StartMenuCheckBox.FCreate(Page3Rect.Handle);
  StartMenuCheckBox.SetBounds(40, 280, 270, 24);
  StartMenuCheckBox.FontSetting('Bahnschrift', 13, ALMintcream);
  StartMenuCheckBox.Text('Start Menu Shortcut');
  StartMenuCheckBox.SetChecked(True);
#endif

#ifdef Redist1Name
  RedistCheckBox.FCreate(Page3Rect.Handle);
  RedistCheckBox.SetBounds(318, 250, 270, 24);
  RedistCheckBox.FontSetting('Bahnschrift', 13, ALMintcream);
  RedistCheckBox.Text('Install Redistributables');
  RedistCheckBox.SetChecked(True);
#endif

  Page4.FCreate(PageControl.Handle);

  Page4Rect.FCreate(Page4.Handle);
  Page4Rect.SetBounds(105, 50, 610, 340);
  Page4Rect.CornerStyle(8, 8, [tcTopLeft, tcTopRight, tcBottomLeft, tcBottomRight], ctRound);
  Page4Rect.FillGradient($4D2F4F4F, $FF2F4F4F, gsRadial);
  Page4Rect.StrokeColor(ALSilver);
  Page4Rect.StrokeSetting(1.0, scRound, sdDash, sjBevel);
  Page4Rect.HitTest(False);

  Page4Title.FCreate(Page4Rect.Handle);
  Page4Title.SetBounds(0, 9, 610, 45);
  Page4Title.Text('Setup Installing');
  Page4Title.FontSetting('Bahnschrift', 30, ALPalegoldenrod);
  Page4Title.TextSetting(False, txCenter, txLeading);
  Page4Title.HitTest(False);

  Page4Caption.FCreate(Page4Rect.Handle);
  Page4Caption.SetBounds(20, 70, 590, 24);
  Page4Caption.Text('Please wait while complete installation is done.');
  Page4Caption.FontSetting('Bahnschrift', 18, ALMintcream);
  Page4Caption.TextSetting(False, txLeading, txLeading);
  Page4Caption.HitTest(False);

  CurrentPBar.FCreate(Page4Rect.Handle);
  CurrentPBar.SetBounds(40, 120, 530, 8);
  CurrentPBar.BackColor($FFA4B4AA);
  CurrentPBar.Color($FF46A0C2);
  CurrentPBar.Corner(4);
  CurrentPBar.Max(1000);
  CurrentPBar.Value(0);

  OverallPBar.FCreate(Page4Rect.Handle);
  OverallPBar.SetBounds(40, 295, 530, 8);
  OverallPBar.BackColor($FFA4B4AA);
  OverallPBar.Color($FF46A0C2);
  OverallPBar.Corner(4);
  OverallPBar.Max(1000);
  OverallPBar.Value(0);

  CurrentTxt.FCreate(Page4Rect.Handle);
  CurrentTxt.SetBounds(40, 160, 530, 21);
  CurrentTxt.Text(CnvtUTF32ToUTF16('U+2726') + ' Current:');
  CurrentTxt.FontSetting('Bahnschrift', 14, $FFC0DCC0);
  CurrentTxt.TextSetting(False, txLeading, txLeading);
  CurrentTxt.HitTest(False);

  OverallTxt.FCreate(Page4Rect.Handle);
  OverallTxt.SetBounds(40, CurrentTxt.GetTop + CurrentTxt.GetHeight, 530, 21);
  OverallTxt.Text(CnvtUTF32ToUTF16('U+2726') + ' Overall:');
  OverallTxt.FontSetting('Bahnschrift', 14, $FFC0DCC0);
  OverallTxt.TextSetting(False, txLeading, txLeading);
  OverallTxt.HitTest(False);

  RemainingTxt.FCreate(Page4Rect.Handle);
  RemainingTxt.SetBounds(40, OverallTxt.GetTop + OverallTxt.GetHeight, 530, 21);
  RemainingTxt.Text(CnvtUTF32ToUTF16('U+2726') + ' Remaining:');
  RemainingTxt.FontSetting('Bahnschrift', 14, $FFC0DCC0);
  RemainingTxt.TextSetting(False, txLeading, txLeading);
  RemainingTxt.HitTest(False);

  ElapsedTxt.FCreate(Page4Rect.Handle);
  ElapsedTxt.SetBounds(40, RemainingTxt.GetTop + RemainingTxt.GetHeight, 530, 21);
  ElapsedTxt.Text(CnvtUTF32ToUTF16('U+2726') + ' Elapsed:');
  ElapsedTxt.FontSetting('Bahnschrift', 14, $FFC0DCC0);
  ElapsedTxt.TextSetting(False, txLeading, txLeading);
  ElapsedTxt.HitTest(False);

  AvgSpeedTxt.FCreate(Page4Rect.Handle);
  AvgSpeedTxt.SetBounds(40, ElapsedTxt.GetTop + ElapsedTxt.GetHeight, 530, 22);
  AvgSpeedTxt.Text(CnvtUTF32ToUTF16('U+2726') + ' Avg Speed:');
  AvgSpeedTxt.FontSetting('Bahnschrift', 14, $FFC0DCC0);
  AvgSpeedTxt.TextSetting(False, txLeading, txLeading);
  AvgSpeedTxt.HitTest(False);

  Page5.FCreate(PageControl.Handle);

  Page5Rect.FCreate(Page5.Handle);
  Page5Rect.SetBounds(160, 70, 500, 300);
  Page5Rect.CornerStyle(8, 8, [tcTopLeft, tcTopRight, tcBottomLeft, tcBottomRight], ctRound);
  Page5Rect.FillGradient($4D2F4F4F, $FF2F4F4F, gsRadial);
  Page5Rect.StrokeColor(ALSilver);
  Page5Rect.StrokeSetting(1.0, scRound, sdDash, sjBevel);
  Page5Rect.HitTest(False);

  Page5Title.FCreate(Page5Rect.Handle);
  Page5Title.SetBounds(0, 20, 500, 65);
  Page5Title.Text('Success!');
  Page5Title.FontSetting('Bahnschrift', 50, ALPalegoldenrod);
  Page5Title.TextSetting(False, txCenter, txLeading);
  Page5Title.HitTest(False);

  Page5Caption.FCreate(Page5Rect.Handle);
  Page5Caption.SetBounds(0, 130, 500, 75);
  Page5Caption.Text('Installer has finished installing the product on your computer. {#SetupSetting('AppName')} has been installed successfully.');
  Page5Caption.FontSetting('Bahnschrift', 20, ALMintcream);
  Page5Caption.TextSetting(True, txCenter, txCenter);
  Page5Caption.HitTest(False);

  BackBtn.FCreate(FormLayer.Handle);
  BackBtn.SetBounds(424, 451, 117, 32);
  BackBtn.SetImage(ExtractAndLoad('button1.png'));
  BackBtn.Text('Back');
  BackBtn.FontSetting('Bahnschrift', 15, ALMintcream);
  BackBtn.OnClick(@CommonOnClick);
  BackBtn.Visible(False);

  NextBtn.FCreate(FormLayer.Handle);
  NextBtn.SetBounds(BackBtn.GetLeft + BackBtn.GetWidth + 13, 451, 117, 32);
  NextBtn.SetImage(ExtractAndLoad('button1.png'));
  NextBtn.Text('Proceed');
  NextBtn.FontSetting('Bahnschrift', 15, ALMintcream);
  NextBtn.OnClick(@CommonOnClick);

  CloseBtn.FCreate(FormLayer.Handle);
  CloseBtn.SetBounds(NextBtn.GetLeft + NextBtn.GetWidth + 13, 451, 117, 32);
  CloseBtn.SetImage(ExtractAndLoad('button1.png'));
  CloseBtn.Text('Close');
  CloseBtn.FontSetting('Bahnschrift', 15, ALMintcream);
  CloseBtn.OnClick(@CommonOnClick);

  ExitForm.FCreateBlankForm(FMXForm.HandleHWND, ALPalegoldenrod, '', True);
  ExitForm.Height(178);
  ExitForm.Width(535);

  ExitFormTitle.FCreate(ExitForm.Handle);
  ExitFormTitle.SetBounds(60, 15, 505, 32);
  ExitFormTitle.Text('Are you sure to exit the installer?');
  ExitFormTitle.FontSetting('Bahnschrift', 23, ALCrimson);
  ExitFormTitle.TextSetting(False, txLeading, txLeading);
  ExitFormTitle.HitTest(False);

  ExitFormCaption.FCreate(ExitForm.Handle);
  ExitFormCaption.SetBounds(70, 62, 505, 45);
  ExitFormCaption.Text('This will closes the installer wizard.' + #13#10 + 'The product you are installing would not be installed.');
  ExitFormCaption.FontSetting('Bahnschrift', 17, ALDarkslategray);
  ExitFormCaption.TextSetting(False, txLeading, txCenter);
  ExitFormCaption.HitTest(False);

  ExitFormYesBtn.FCreate(ExitForm.Handle);
  ExitFormYesBtn.SetBounds(280, 132, 110, 29);
  ExitFormYesBtn.SetImage(ExtractAndLoad('button1.png'));
  ExitFormYesBtn.Text('Yes');
  ExitFormYesBtn.FontSetting('Bahnschrift', 14, ALMintcream);
  ExitFormYesBtn.OnClick(@CommonOnClick);

  ExitFormNoBtn.FCreate(ExitForm.Handle);
  ExitFormNoBtn.SetBounds(400, 132, 110, 29);
  ExitFormNoBtn.SetImage(ExtractAndLoad('button1.png'));
  ExitFormNoBtn.Text('No');
  ExitFormNoBtn.FontSetting('Bahnschrift', 14, ALMintcream);
  ExitFormNoBtn.OnClick(@CommonOnClick);

  AudioPlayer.OpenFile(ExtractAndLoad('music.mp3'), False, True);

  Spectrum.SetBandCount(24);
  Spectrum.CreateView(FormLayer.Handle, 10, 441, 130, 40);
  Spectrum.SetViewBarWidth(4.0);
  Spectrum.SetViewBarSpacing(1.0);
  Spectrum.SetViewBarRadius(1);
  Spectrum.SetViewBarStyle(sbsRounded);
  Spectrum.SetViewColors($FFDA8740, $FF58B8BF);

  SpectrumClick.FCreate(FormLayer.Handle);
  SpectrumClick.Cursor(crHandPoint);
  SpectrumClick.SetBounds(10, 441, 130, 40);
  SpectrumClick.HitTest(True);
  SpectrumClick.OnClick(@CommonOnClick);
  SpectrumClick.SetHint('Music ON/OFF');
end;

procedure InitializeWizard();
begin
  EmptyWizardForm(820, 500);

  FMXDesigning;
  FMXForm.Show;

  { FAExtract загружает unarc.dll при создании объекта, поэтому сначала извлекаем
    библиотеку во временный каталог Inno Setup и только потом вызываем InitFAExtract. }
  ExtractTemporaryFile('unarc.dll');

  Extractor := InitFAExtract;

  if Extractor = nil then
    EngineInitError := 'Failed to create the FAExtract object.'
  else if Extractor.GetState = FAEXTRACT_STATE_FAILED then
    EngineInitError := Extractor.GetErrorMessage;

  AudioPlayer.Play;
  Spectrum.SetEnabled(True);
  Spectrum.SetViewActive(True);
end;

function AddArchiveToQueue(const ArchiveName, ArchivePassword: String): Boolean;
var
  ArchivePath: String;
  Code: Integer;
begin
  Result := False;
  QueueErrorMessage := '';

  if Extractor = nil then
  begin
    QueueErrorMessage := 'FAExtract is not initialized.';
    Exit;
  end;

  { Архивы ищутся в каталоге, из которого запущен установщик; к имени архива добавляется путь этого каталога. }
  ArchivePath := ExpandConstant('{src}\' + ArchiveName);

  if not FileExists(ArchivePath) then
  begin
    QueueErrorMessage := 'Archive not found:' + #13#10 + ArchivePath;
    Exit;
  end;

  Code := Extractor.AddArchive(ArchivePath, ArchivePassword);

  if Code <> FAEXTRACT_OK then
  begin
    QueueErrorMessage := 'Failed to add archive to the queue:' + #13#10 + ArchivePath + #13#10 + 'Error code: ' + IntToStr(Code) + #13#10 + Extractor.GetErrorMessage;
    Exit;
  end;

  Result := True;
end;

function BuildArchiveQueue: Boolean;
var
  Code: Integer;
begin
  Result := False;
  QueueErrorMessage := '';

  if Extractor = nil then
  begin
    QueueErrorMessage := 'FAExtract is not initialized.';
    Exit;
  end;

  if EngineInitError <> '' then
  begin
    QueueErrorMessage := EngineInitError;
    Exit;
  end;

  { Очередь может строиться повторно после изменения выбора компонентов; очищаем
    старые записи, чтобы в ней не остались архивы от предыдущего набора. }
  Code := Extractor.ClearArchives;
  if Code <> FAEXTRACT_OK then
  begin
    QueueErrorMessage :=
      'Failed to clear the archive queue. Code: ' + IntToStr(Code);
    Exit;
  end;

  { Эти архивы обязательны для запуска приложения, поэтому добавляются независимо от состояния дополнительных компонентных флажков. }
  if not AddArchiveToQueue('{#Data1}', '{#DataPassword}') then Exit;
  if not AddArchiveToQueue('{#Data2}', '{#DataPassword}') then Exit;

  { Дополнительный архив включается в очередь только при выборе соответствующего компонента; снятая галочка исключает его распаковку. }
#ifdef Compo1Name
  if Compo1CheckBox.IsChecked then
    if not AddArchiveToQueue('{#Compo1File}', '{#DataPassword}') then Exit;
#endif

#ifdef Compo2Name
  if Compo2CheckBox.IsChecked then
    if not AddArchiveToQueue('{#Compo2File}', '{#DataPassword}') then Exit;
#endif

#ifdef Compo3Name
  if Compo3CheckBox.IsChecked then
    if not AddArchiveToQueue('{#Compo3File}', '{#DataPassword}') then Exit;
#endif

#ifdef Compo4Name
  if Compo4CheckBox.IsChecked then
    if not AddArchiveToQueue('{#Compo4File}', '{#DataPassword}') then Exit;
#endif

  Result := True;
end;

function FormatPercent(Value: Extended): String;
var
  P: Integer;
begin
  if Value < 0 then Value := 0;
  if Value > 100 then Value := 100;

  P := Round(Value * 10);
  Result := IntToStr(P div 10) + '.' + IntToStr(P mod 10) + '%';
end;

function ProgressPosition(Value: Extended): Integer;
begin
  { Проценты FAExtract имеют диапазон 0..100, а FMX-индикаторы настроены на 0..1000. }
  if Value < 0 then Value := 0;
  if Value > 100 then Value := 100;

  Result := Round(Value * 10);
end;

function FormatFixed2(Value: Extended): String;
var
  Scaled: Int64;
  Fraction: Int64;
begin
  if Value < 0 then
    Value := 0;

  Scaled := Round(Value * 100);
  Fraction := Scaled mod 100;

  Result := IntToStr(Scaled div 100) + '.';

  if Fraction < 10 then
    Result := Result + '0';

  Result := Result + IntToStr(Fraction);
end;

function FormatDuration(Seconds: Int64): String;
var
  Hours: Int64;
  Minutes: Int64;
  Remaining: Int64;
begin
  if Seconds < 0 then
    Result := '--:--:--'
  else
  begin
    Hours := Seconds div 3600;
    Minutes := (Seconds mod 3600) div 60;
    Remaining := Seconds mod 60;

    Result := IntToStr(Hours) + ':';

    if Minutes < 10 then
      Result := Result + '0';

    Result := Result + IntToStr(Minutes) + ':';

    if Remaining < 10 then
      Result := Result + '0';

    Result := Result + IntToStr(Remaining);
  end;
end;

procedure ProgressCallback;
var
  P: TFAExtractProgress;
  ElapsedSeconds: Int64;
  ArchiveName: String;
begin
  { ExtractAll вызывает callback во время распаковки; здесь обновляем только FMX-индикаторы
    и подписи, не изменяя очередь и состояние самого извлекателя. }
  if Extractor = nil then
    Exit;

  if Extractor.GetProgress(P) <> FAEXTRACT_OK then
    Exit;

  ArchiveName := Extractor.GetCurrentArchive;

  CurrentPBar.Value(ProgressPosition(P.ArchivePercent));
  CurrentTxt.Text(CnvtUTF32ToUTF16('U+2726') + ' Current archive: ' + FormatPercent(P.ArchivePercent));

  OverallPBar.Value(ProgressPosition(P.OverallPercent));
  OverallTxt.Text(CnvtUTF32ToUTF16('U+2726') + ' Overall progress: ' + FormatPercent(P.OverallPercent));

  ElapsedSeconds := (FAGetTickCount64 - ExtractionStartTick) div 1000;

  ElapsedTxt.Text(CnvtUTF32ToUTF16('U+2726') + ' Elapsed: ' + FormatDuration(ElapsedSeconds));

  RemainingTxt.Text(CnvtUTF32ToUTF16('U+2726') + ' Remaining: ' + FormatDuration(P.RemainingSeconds));

  if P.Stage = FAEXTRACT_STAGE_PREPARING then
    AvgSpeedTxt.Text(CnvtUTF32ToUTF16('U+2726') + ' Average speed: --')
  else
    AvgSpeedTxt.Text(CnvtUTF32ToUTF16('U+2726') + ' Average speed: ' + FormatFixed2(P.AverageSpeedBytesPerSec / 1048576.0) + ' MB/s');

  if ArchiveName <> '' then
    Page4Caption.Text('Archive ' + IntToStr(P.ArchiveIndex) + ' of ' + IntToStr(P.ArchiveCount) + ': ' + ExtractFileName(ArchiveName))
  else
    Page4Caption.Text('Preparing archives...');
end;

procedure CurStepChanged(CurStep: TSetupStep);
var
  R: Integer;
  ErrorText: String;
  UninstallResult: Integer;
begin
  if CurStep = ssPostInstall then
  begin
    if not ExtractionSucceeded then
    begin
      if not Exec(ExpandConstant('{uninstallexe}'), '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART', '', SW_HIDE, ewWaitUntilTerminated, UninstallResult) then
      begin
        MsgBox('Failed to start automatic uninstallation.' + #13#10 + SysErrorMessage(UninstallResult), mbError, MB_OK);
      end
      else if UninstallResult <> 0 then
      begin
        MsgBox('Automatic uninstallation failed. Exit code: ' + IntToStr(UninstallResult), mbError, MB_OK);
      end;
    end;

    Exit;
  end;

  { Реальная распаковка начинается на ssInstall. До этого этапа очередь только формируется
    и проверяется, поэтому ошибки отсутствующих архивов можно показать до запуска установки. }
  if CurStep <> ssInstall then
    Exit;

  ExtractionSucceeded := False;

  if Extractor = nil then
  begin
    Page4Caption.Text('FAExtract is not initialized.');
    Exit;
  end;

  ExtractionStartTick := FAGetTickCount64;

  CurrentPBar.Value(0);
  OverallPBar.Value(0);
  Page4Caption.Text('Preparing archives...');

  R := FAEXTRACT_RESULT_FAILED;
  ErrorText := '';

  try
    R := Extractor.ExtractAll(ExpandConstant('{app}'), ExpandConstant('{app}'), @ProgressCallback);
  except
    ErrorText := GetExceptionMessage;
  end;

  { Отмена — отдельный результат FAExtract, а не ошибка распаковки. Сохраняем её отдельно,
    чтобы на финальной странице показать правильный статус. }
  ExtractionSucceeded := R = FAEXTRACT_RESULT_SUCCESS;
  ExtractionCancelled := R = FAEXTRACT_RESULT_CANCELLED;

  { Сохраняем список завершённых файлов, включая частичную распаковку
    при отмене или ошибке. Это позволит удалить их при деинсталляции. }
  if not FAExtractManifestSave(Extractor, ExpandConstant('{app}')) then
  begin
    MsgBox('Failed to save the extraction manifest.' + #13#10 + 'Some extracted files may remain after uninstall.', mbError, MB_OK);
  end;

  if ExtractionSucceeded then
    Page4Caption.Text('Extraction completed.')
  else if ErrorText <> '' then
    Page4Caption.Text('Extraction error: ' + ErrorText)
  else
    Page4Caption.Text('Extraction error. Code: ' + IntToStr(R) + #13#10 + Extractor.GetErrorMessage);
end;

procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
begin
  if CurUninstallStep = usUninstall then
    FAExtractManifestUninstall(ExpandConstant('{app}'));
end;

procedure CurPageChanged(CurPageID: Integer);
begin
  { Финальную страницу FMX показываем только после того, как штатный мастер Inno Setup
    дошёл до wpFinished; к этому моменту уже выполнены и записи секции [Run]. }
  if CurPageID <> wpFinished then
    Exit;

  if PageControl.ActivePageIndex = 3 then
    PageControl.NextPage(pmNormal);

  if ExtractionSucceeded then
  begin
    Page5Title.Text('Extraction success!');
    Page5Caption.Text('All archives were extracted successfully.' + #13#10 + 'Installation is complete.');
  end
  else if ExtractionCancelled then
  begin
    Page5Title.Text('Extraction cancelled');
    Page5Caption.Text('Extraction was cancelled by the user.');
  end
  else
  begin
    Page5Title.Text('Extraction error!');

    if Extractor <> nil then
      Page5Caption.Text('Failed to extract the archives.' + #13#10 + Extractor.GetErrorMessage)
    else
      Page5Caption.Text('FAExtract was not initialized.');
  end;
end;
