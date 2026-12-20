
[Setup]
AppName=FMXBridge_MarkdownViewer
AppVersion=1.0
CreateAppDir=no
SetupIconFile=Files\setup.ico
SetupArchitecture=x64
Compression=zip

[Files]
Source: "Modules\FMXBridge.dll"; Flags: dontcopy

Source: "Files\Styles\ChangeAccentColor.style"; Flags: dontcopy
Source: "Files\Markdown\MarkdownDemo.md"; Flags: dontcopy
Source: "Files\setup.ico"; Flags: dontcopy

[Code]
#include "Modules\FMXBridgeHandle.iss"

var
  FMXForm         : FForm;
  FormLayer       : FLayout;
  TitleBar        : FWinTitleBar;
  Markdown        : FMarkdownViewer;

  ThemeButton     : FButton;
  ZoomOutButton   : FButton;
  ZoomInButton    : FButton;
  ZoomResetButton : FButton;
  FindButton      : FButton;
  PreviousButton  : FButton;
  ClearButton     : FButton;
  CopyButton      : FButton;
  AppendButton    : FButton;

  DarkModeEnabled : Boolean;

procedure FMXInit;
begin
  FMXForm         := InitFormHandle;
  FormLayer       := InitLayoutHandle;
  TitleBar        := InitWinTitleBarHandle;
  Markdown        := InitMarkdownViewerHandle;

  ThemeButton     := InitButtonHandle;
  ZoomOutButton   := InitButtonHandle;
  ZoomInButton    := InitButtonHandle;
  ZoomResetButton := InitButtonHandle;
  FindButton      := InitButtonHandle;
  PreviousButton  := InitButtonHandle;
  ClearButton     := InitButtonHandle;
  CopyButton      := InitButtonHandle;
  AppendButton    := InitButtonHandle;
end;

function InitializeSetup(): Boolean;
begin
  FMXInit;
  Result := True;
end;

procedure DeinitializeSetup;
begin
  FMXBridgeShutDown;
end;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure TitleBarCloseClick(Sender: TObject);
begin
  WizardForm.CancelButton.OnClick(Sender);
end;

procedure TitleBarMinimizeClick(Sender: TObject);
begin
  FMXForm.Minimize;
end;

procedure MarkdownLinkClick(Sender: TObject; const URL: WideString);
begin
  MsgBox('Markdown link callback:' + #13#10 + URL, mbInformation, MB_OK);
end;

procedure UpdateZoomButton;
begin
  ZoomResetButton.Text('RESET ' + IntToStr(Markdown.GetZoom) + '%');
end;

procedure MarkdownToolClick(Sender: TObject);
begin
  if Sender = TObject(ThemeButton.GetObject) then
  begin
    DarkModeEnabled := not DarkModeEnabled;
    Markdown.DarkMode(DarkModeEnabled);

    if DarkModeEnabled then
      ThemeButton.Text('LIGHT MODE')
    else
      ThemeButton.Text('DARK MODE');
  end
  else if Sender = TObject(ZoomOutButton.GetObject) then
  begin
    Markdown.Zoom(Markdown.GetZoom - 10);
    UpdateZoomButton;
  end
  else if Sender = TObject(ZoomInButton.GetObject) then
  begin
    Markdown.Zoom(Markdown.GetZoom + 10);
    UpdateZoomButton;
  end
  else if Sender = TObject(ZoomResetButton.GetObject) then
  begin
    Markdown.ResetZoom;
    UpdateZoomButton;
  end
  else if Sender = TObject(FindButton.GetObject) then
  begin
    Markdown.HighlightMatches('Markdown4D');
    if not Markdown.FindText('Markdown4D') then
      MsgBox('Text "Markdown4D" was not found.', mbInformation, MB_OK);
  end
  else if Sender = TObject(PreviousButton.GetObject) then
  begin
    if not Markdown.FindPrevious('Markdown4D') then
      MsgBox('No previous match.', mbInformation, MB_OK);
  end
  else if Sender = TObject(ClearButton.GetObject) then
  begin
    Markdown.ClearHighlights;
    Markdown.ClearSelection;
  end
  else if Sender = TObject(CopyButton.GetObject) then
  begin
    Markdown.SelectAll;
    Markdown.CopySelectionAsMarkdown;
    MsgBox('The complete Markdown source was copied to the clipboard.',
      mbInformation, MB_OK);
  end
  else if Sender = TObject(AppendButton.GetObject) then
  begin
    Markdown.AppendMarkdown(#13#10#13#10 +
      '---' + #13#10#13#10 +
      '## Live append' + #13#10#13#10 +
      'This paragraph was added at runtime with `AppendMarkdown`.' + #13#10 +
      'The viewer updates the document without replacing the existing text.');
  end;
end;

procedure CreateToolButtons;
begin
  ThemeButton.FCreate(FormLayer.Handle);
  ThemeButton.SetBounds(16, 48, 100, 32);
  ThemeButton.Text('DARK MODE');
  ThemeButton.OnClick(@MarkdownToolClick);

  ZoomOutButton.FCreate(FormLayer.Handle);
  ZoomOutButton.SetBounds(124, 48, 76, 32);
  ZoomOutButton.Text('ZOOM -');
  ZoomOutButton.OnClick(@MarkdownToolClick);

  ZoomInButton.FCreate(FormLayer.Handle);
  ZoomInButton.SetBounds(208, 48, 76, 32);
  ZoomInButton.Text('ZOOM +');
  ZoomInButton.OnClick(@MarkdownToolClick);

  ZoomResetButton.FCreate(FormLayer.Handle);
  ZoomResetButton.SetBounds(292, 48, 100, 32);
  ZoomResetButton.Text('RESET 100%');
  ZoomResetButton.OnClick(@MarkdownToolClick);

  FindButton.FCreate(FormLayer.Handle);
  FindButton.SetBounds(400, 48, 104, 32);
  FindButton.Text('FIND NEXT');
  FindButton.OnClick(@MarkdownToolClick);

  PreviousButton.FCreate(FormLayer.Handle);
  PreviousButton.SetBounds(512, 48, 104, 32);
  PreviousButton.Text('PREVIOUS');
  PreviousButton.OnClick(@MarkdownToolClick);

  ClearButton.FCreate(FormLayer.Handle);
  ClearButton.SetBounds(624, 48, 104, 32);
  ClearButton.Text('CLEAR MARKS');
  ClearButton.OnClick(@MarkdownToolClick);

  CopyButton.FCreate(FormLayer.Handle);
  CopyButton.SetBounds(736, 48, 116, 32);
  CopyButton.Text('COPY MARKDOWN');
  CopyButton.OnClick(@MarkdownToolClick);

  AppendButton.FCreate(FormLayer.Handle);
  AppendButton.SetBounds(860, 48, 124, 32);
  AppendButton.Text('APPEND TEXT');
  AppendButton.OnClick(@MarkdownToolClick);
end;

procedure FMXDesigning;
begin
  DarkModeEnabled := True;

  FMXForm.FCreateBlankForm(WizardForm.Handle, $FF171B25, '', True);
  FMXForm.LoadStyleFromFile(ExtractAndLoad('ChangeAccentColor.style'), ALDarkViolet);
  FMXForm.Caption('FMXBridge - MarkdownViewer');

  FormLayer.FCreate(FMXForm.Handle);
  FormLayer.Align(Client);

  TitleBar.FCreate(FormLayer.Handle, True);
  TitleBar.SetColor($FF202C40);
  TitleBar.CloseBtnOnClick(@TitleBarCloseClick);
  TitleBar.MinimizeBtnOnClick(@TitleBarMinimizeClick);

  Markdown.FCreate(FormLayer.Handle);
  Markdown.SetBounds(16, 90, 988, 644);
  Markdown.DarkMode(DarkModeEnabled);
  Markdown.AutoScroll(True);

  Markdown.AllowRemoteImages(False);
  Markdown.RestrictImagesToDocumentFolder(True);
  Markdown.MaxImageBytes(8 * 1024 * 1024);
  Markdown.CopyAsMarkdown(True);
  Markdown.OnLinkClick(@MarkdownLinkClick);
  Markdown.LoadFromFile(ExtractAndLoad('MarkdownDemo.md'));

  CreateToolButtons;
  UpdateZoomButton;
end;

procedure InitializeWizard;
begin
  EmptyWizardForm(1020, 760);
  FMXDesigning;
  FMXForm.Show;
end;
