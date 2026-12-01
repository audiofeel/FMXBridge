
unit FMXBridge.Markdown;

interface

uses
  FMX.Types,
  Markdown4D.FMX.Viewer;

// =============================================================================
// FMarkdownViewer
// =============================================================================
type
  TMarkdownBridgeLinkClickEvent = Markdown4D.FMX.Viewer.TMarkdownLinkClickEvent;

  FMarkdownViewer = interface(IUnknown)
    ['{F3A3A970-9C3A-4C8C-86A1-3B7A627D8A41}']
    procedure FCreate(FParent: TFmxObject); stdcall;
    procedure Left(FLeft: Single); stdcall;
    procedure Top(FTop: Single); stdcall;
    procedure Height(FHeight: Single); stdcall;
    procedure Width(FWidth: Single); stdcall;
    procedure SetBounds(FLeft, FTop, FWidth, FHeight: Single); stdcall;
    procedure Position(X, Y: Single); stdcall;
    procedure Align(Al: TAlignLayout); stdcall;
    procedure Margins(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure SetClipParent(FValue: Boolean); stdcall;
    procedure SetClipChildren(FValue: Boolean); stdcall;
    procedure BringToFront; stdcall;
    procedure SendToBack; stdcall;
    procedure SetTag(FTag: Integer); stdcall;
    procedure Markdown(const AValue: WideString); stdcall;
    function GetMarkdown: WideString; stdcall;
    procedure AppendMarkdown(const AValue: WideString); stdcall;
    procedure LoadFromFile(const AFileName: WideString); stdcall;
    procedure Clear; stdcall;
    procedure DarkMode(AValue: Boolean); stdcall;
    procedure Zoom(AValue: Integer); stdcall;
    function GetZoom: Integer; stdcall;
    procedure ResetZoom; stdcall;
    procedure AutoScroll(AValue: Boolean); stdcall;
    procedure ScrollOffset(AValue: Single); stdcall;
    function GetScrollOffset: Single; stdcall;
    function GetContentHeight: Integer; stdcall;
    procedure AllowRemoteImages(AValue: Boolean); stdcall;
    procedure RestrictImagesToDocumentFolder(AValue: Boolean); stdcall;
    procedure ImageBaseUrl(const AValue: WideString); stdcall;
    procedure MaxImageBytes(AValue: Integer); stdcall;
    procedure CopyAsMarkdown(AValue: Boolean); stdcall;
    procedure SelectAll; stdcall;
    procedure ClearSelection; stdcall;
    procedure CopySelectionToClipboard; stdcall;
    procedure CopySelectionAsMarkdown; stdcall;
    function GetSelectedText: WideString; stdcall;
    function GetSelectedMarkdown: WideString; stdcall;
    function FindText(const ANeedle: WideString): Boolean; stdcall;
    function FindPrevious(const ANeedle: WideString): Boolean; stdcall;
    function FindMatchCount(const ANeedle: WideString): Integer; stdcall;
    procedure HighlightMatches(const ANeedle: WideString); stdcall;
    procedure ClearHighlights; stdcall;
    function ScrollToAnchor(const AAnchor: WideString): Boolean; stdcall;
    procedure OnLinkClick(Event: TMarkdownBridgeLinkClickEvent); stdcall;
    procedure Visible(AValue: Boolean); stdcall;
    procedure Enabled(AValue: Boolean); stdcall;
    procedure SetFocus; stdcall;
    function GetTag: Integer; stdcall;
    function GetLeft: Single; stdcall;
    function GetTop: Single; stdcall;
    function GetWidth: Single; stdcall;
    function GetHeight: Single; stdcall;
    function GetObject: TFmxObject; stdcall;
    function Handle: TFmxObject; stdcall;
  end;

  TFMarkdownViewer = class(TInterfacedObject, FMarkdownViewer)
  private
    FControl: TMarkdownViewer;
    function GetControl: TMarkdownViewer;
  public
    procedure FCreate(FParent: TFmxObject); stdcall;

    procedure Left(FLeft: Single); stdcall;
    procedure Top(FTop: Single); stdcall;
    procedure Height(FHeight: Single); stdcall;
    procedure Width(FWidth: Single); stdcall;
    procedure SetBounds(FLeft, FTop, FWidth, FHeight: Single); stdcall;
    procedure Position(X, Y: Single); stdcall;
    procedure Align(Al: TAlignLayout); stdcall;
    procedure Margins(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure SetClipParent(FValue: Boolean); stdcall;
    procedure SetClipChildren(FValue: Boolean); stdcall;
    procedure BringToFront; stdcall;
    procedure SendToBack; stdcall;
    procedure SetTag(FTag: Integer); stdcall;
    procedure Markdown(const AValue: WideString); stdcall;
    function GetMarkdown: WideString; stdcall;
    procedure AppendMarkdown(const AValue: WideString); stdcall;
    procedure LoadFromFile(const AFileName: WideString); stdcall;
    procedure Clear; stdcall;
    procedure DarkMode(AValue: Boolean); stdcall;
    procedure Zoom(AValue: Integer); stdcall;
    function GetZoom: Integer; stdcall;
    procedure ResetZoom; stdcall;
    procedure AutoScroll(AValue: Boolean); stdcall;
    procedure ScrollOffset(AValue: Single); stdcall;
    function GetScrollOffset: Single; stdcall;
    function GetContentHeight: Integer; stdcall;
    procedure AllowRemoteImages(AValue: Boolean); stdcall;
    procedure RestrictImagesToDocumentFolder(AValue: Boolean); stdcall;
    procedure ImageBaseUrl(const AValue: WideString); stdcall;
    procedure MaxImageBytes(AValue: Integer); stdcall;
    procedure CopyAsMarkdown(AValue: Boolean); stdcall;
    procedure SelectAll; stdcall;
    procedure ClearSelection; stdcall;
    procedure CopySelectionToClipboard; stdcall;
    procedure CopySelectionAsMarkdown; stdcall;
    function GetSelectedText: WideString; stdcall;
    function GetSelectedMarkdown: WideString; stdcall;
    function FindText(const ANeedle: WideString): Boolean; stdcall;
    function FindPrevious(const ANeedle: WideString): Boolean; stdcall;
    function FindMatchCount(const ANeedle: WideString): Integer; stdcall;
    procedure HighlightMatches(const ANeedle: WideString); stdcall;
    procedure ClearHighlights; stdcall;
    function ScrollToAnchor(const AAnchor: WideString): Boolean; stdcall;
    procedure OnLinkClick(Event: TMarkdownBridgeLinkClickEvent); stdcall;
    procedure Visible(AValue: Boolean); stdcall;
    procedure Enabled(AValue: Boolean); stdcall;
    procedure SetFocus; stdcall;
    function GetTag: Integer; stdcall;
    function GetLeft: Single; stdcall;
    function GetTop: Single; stdcall;
    function GetWidth: Single; stdcall;
    function GetHeight: Single; stdcall;
    function GetObject: TFmxObject; stdcall;
    function Handle: TFmxObject; stdcall;
  end;

  // =============================================================================
  // Exports
  // =============================================================================
function InitMarkdownViewerHandle: FMarkdownViewer; stdcall;

implementation

uses
  System.SysUtils, System.Types,
  Markdown4D.Theme,
  Markdown4D.Extensions.Mermaid.BlockOverride;

function TFMarkdownViewer.GetControl: TMarkdownViewer;
begin
  if FControl = nil then
    raise Exception.Create
      ('Markdown viewer has not been created. Call FCreate first');
  Result := FControl;
end;

procedure TFMarkdownViewer.FCreate(FParent: TFmxObject);
begin
  if FParent = nil then
    raise EArgumentNilException.Create('FParent');

  if FControl <> nil then
  begin
    FControl.Parent := nil;
    FControl.Free;
    FControl := nil;
  end;

  TMermaidBlockOverride.RegisterOverride;

  FControl := TMarkdownViewer.Create(nil);
  FControl.Parent := FParent;
end;

procedure TFMarkdownViewer.Left(FLeft: Single);
begin
  GetControl.Position.X := FLeft;
end;

procedure TFMarkdownViewer.Top(FTop: Single);
begin
  GetControl.Position.Y := FTop;
end;

procedure TFMarkdownViewer.Height(FHeight: Single);
begin
  GetControl.Height := FHeight;
end;

procedure TFMarkdownViewer.Width(FWidth: Single);
begin
  GetControl.Width := FWidth;
end;

procedure TFMarkdownViewer.SetBounds(FLeft, FTop, FWidth, FHeight: Single);
begin
  GetControl.SetBounds(FLeft, FTop, FWidth, FHeight);
end;

procedure TFMarkdownViewer.Position(X, Y: Single);
begin
  GetControl.Position.Point := PointF(X, Y);
end;

procedure TFMarkdownViewer.Align(Al: TAlignLayout);
begin
  GetControl.Align := Al;
end;

procedure TFMarkdownViewer.Margins(FLeft, FTop, FRight, FBottom: Single);
begin
  GetControl.Margins.Left := FLeft;
  GetControl.Margins.Top := FTop;
  GetControl.Margins.Right := FRight;
  GetControl.Margins.Bottom := FBottom;
end;

procedure TFMarkdownViewer.SetClipParent(FValue: Boolean);
begin
  GetControl.ClipParent := FValue;
end;

procedure TFMarkdownViewer.SetClipChildren(FValue: Boolean);
begin
  GetControl.ClipChildren := FValue;
end;

procedure TFMarkdownViewer.BringToFront;
begin
  GetControl.BringToFront;
end;

procedure TFMarkdownViewer.SendToBack;
begin
  GetControl.SendToBack;
end;

procedure TFMarkdownViewer.SetTag(FTag: Integer);
begin
  GetControl.Tag := FTag;
end;

procedure TFMarkdownViewer.Markdown(const AValue: WideString);
begin
  GetControl.Text := string(AValue);
end;

function TFMarkdownViewer.GetMarkdown: WideString;
begin
  Result := WideString(GetControl.Text);
end;

procedure TFMarkdownViewer.AppendMarkdown(const AValue: WideString);
begin
  GetControl.AppendMarkdown(string(AValue));
end;

procedure TFMarkdownViewer.LoadFromFile(const AFileName: WideString);
begin
  GetControl.LoadFromFile(string(AFileName));
end;

procedure TFMarkdownViewer.Clear;
begin
  GetControl.Text := '';
end;

procedure TFMarkdownViewer.DarkMode(AValue: Boolean);
begin
  if AValue then
    GetControl.ThemePreset := TMarkdownThemePreset.Dark
  else
    GetControl.ThemePreset := TMarkdownThemePreset.Light;
end;

procedure TFMarkdownViewer.Zoom(AValue: Integer);
begin
  GetControl.Zoom := AValue;
end;

function TFMarkdownViewer.GetZoom: Integer;
begin
  Result := GetControl.Zoom;
end;

procedure TFMarkdownViewer.ResetZoom;
begin
  GetControl.ResetZoom;
end;

procedure TFMarkdownViewer.AutoScroll(AValue: Boolean);
begin
  GetControl.AutoScroll := AValue;
end;

procedure TFMarkdownViewer.ScrollOffset(AValue: Single);
begin
  GetControl.ScrollOffset := AValue;
end;

function TFMarkdownViewer.GetScrollOffset: Single;
begin
  Result := GetControl.ScrollOffset;
end;

function TFMarkdownViewer.GetContentHeight: Integer;
begin
  Result := GetControl.ContentHeight;
end;

procedure TFMarkdownViewer.AllowRemoteImages(AValue: Boolean);
begin
  GetControl.Images.AllowRemote := AValue;
end;

procedure TFMarkdownViewer.RestrictImagesToDocumentFolder(AValue: Boolean);
begin
  GetControl.Images.RestrictToDocumentFolder := AValue;
end;

procedure TFMarkdownViewer.ImageBaseUrl(const AValue: WideString);
begin
  GetControl.Images.BaseUrl := string(AValue);
end;

procedure TFMarkdownViewer.MaxImageBytes(AValue: Integer);
begin
  GetControl.Images.MaxBytes := AValue;
end;

procedure TFMarkdownViewer.CopyAsMarkdown(AValue: Boolean);
begin
  GetControl.CopyAsMarkdown := AValue;
end;

procedure TFMarkdownViewer.SelectAll;
begin
  GetControl.SelectAll;
end;

procedure TFMarkdownViewer.ClearSelection;
begin
  GetControl.ClearSelection;
end;

procedure TFMarkdownViewer.CopySelectionToClipboard;
begin
  GetControl.CopySelectionToClipboard;
end;

procedure TFMarkdownViewer.CopySelectionAsMarkdown;
begin
  GetControl.CopySelectionAsMarkdown;
end;

function TFMarkdownViewer.GetSelectedText: WideString;
begin
  Result := WideString(GetControl.SelectedText);
end;

function TFMarkdownViewer.GetSelectedMarkdown: WideString;
begin
  Result := WideString(GetControl.SelectedMarkdown);
end;

function TFMarkdownViewer.FindText(const ANeedle: WideString): Boolean;
begin
  Result := GetControl.FindText(string(ANeedle));
end;

function TFMarkdownViewer.FindPrevious(const ANeedle: WideString): Boolean;
begin
  Result := GetControl.FindPrevious(string(ANeedle));
end;

function TFMarkdownViewer.FindMatchCount(const ANeedle: WideString): Integer;
begin
  Result := GetControl.FindMatchCount(string(ANeedle));
end;

procedure TFMarkdownViewer.HighlightMatches(const ANeedle: WideString);
begin
  GetControl.HighlightMatches(string(ANeedle));
end;

procedure TFMarkdownViewer.ClearHighlights;
begin
  GetControl.ClearHighlights;
end;

function TFMarkdownViewer.ScrollToAnchor(const AAnchor: WideString): Boolean;
begin
  Result := GetControl.ScrollToAnchor(string(AAnchor));
end;

procedure TFMarkdownViewer.OnLinkClick(Event: TMarkdownBridgeLinkClickEvent);
begin
  GetControl.OnLinkClick := Event;
end;

procedure TFMarkdownViewer.Visible(AValue: Boolean);
begin
  GetControl.Visible := AValue;
end;

procedure TFMarkdownViewer.Enabled(AValue: Boolean);
begin
  GetControl.Enabled := AValue;
end;

procedure TFMarkdownViewer.SetFocus;
begin
  GetControl.SetFocus;
end;

function TFMarkdownViewer.GetTag: Integer;
begin
  Result := GetControl.Tag;
end;

function TFMarkdownViewer.GetLeft: Single;
begin
  Result := GetControl.Position.X;
end;

function TFMarkdownViewer.GetTop: Single;
begin
  Result := GetControl.Position.Y;
end;

function TFMarkdownViewer.GetWidth: Single;
begin
  Result := GetControl.Width;
end;

function TFMarkdownViewer.GetHeight: Single;
begin
  Result := GetControl.Height;
end;

function TFMarkdownViewer.GetObject: TFmxObject;
begin
  Result := GetControl;
end;

function TFMarkdownViewer.Handle: TFmxObject;
begin
  Result := GetControl;
end;

// =============================================================================
// Exports
// =============================================================================
function InitMarkdownViewerHandle: FMarkdownViewer;
begin
  Result := TFMarkdownViewer.Create;
end;

exports InitMarkdownViewerHandle;

end.
