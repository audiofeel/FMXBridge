
unit FMXBridge.Grids;

interface

uses
  System.Classes, System.Types, System.Rtti,
  System.UITypes, System.Generics.Collections,
  FMX.Types, FMX.Graphics, FMX.Grid.Style, FMX.Grid, FMX.ImgList;

// Grid events exposed to Inno Setup -------------------------------------------
type
  TGridGetValueEvent = procedure(Sender: TObject; const ACol, ARow: Integer;
    var Value: Variant) of object;

  TGridSetValueEvent = procedure(Sender: TObject; const ACol, ARow: Integer;
    const Value: Variant) of object;

  TGridGetImageIndexEvent = procedure(Column: TFmxObject; const Value: Variant;
    var ImageIndex: Integer) of object;

// =============================================================================
// FGridCanvas
// =============================================================================
  FGridCanvas = interface(IUnknown)
    ['{E2C7D03E-A8D9-4B91-8E1E-04BA3B9D2C11}']
    procedure FillRect(ALeft, ATop, ARight, ABottom: Single;
      AColor: TAlphaColor; AOpacity: Single); stdcall;
    procedure FillEllipse(ALeft, ATop, ARight, ABottom: Single;
      AColor: TAlphaColor; AOpacity: Single); stdcall;
    procedure DrawEllipse(ALeft, ATop, ARight, ABottom: Single;
      AColor: TAlphaColor; AStrokeWidth, AOpacity: Single); stdcall;
    procedure DrawLine(X1, Y1, X2, Y2: Single; AColor: TAlphaColor;
      AStrokeWidth, AOpacity: Single); stdcall;
    procedure FillText(ALeft, ATop, ARight, ABottom: Single;
      const AText, AFontName: WideString; AFontSize: Single;
      AColor: TAlphaColor; AHorzAlign, AVertAlign: TTextAlign;
      AWordWrap: Boolean; AOpacity: Single); stdcall;
  end;

  TGridDrawColumnBackgroundEvent = procedure(Sender: TObject;
    const Column: TFmxObject; const Row: Integer; const State: TGridDrawStates;
    var FillColor: TAlphaColor; var Handled: Boolean) of object;

  TGridDrawColumnCellEvent = procedure(Sender: TObject;
    const Canvas: FGridCanvas; const Column: TFmxObject;
    const Left, Top, Right, Bottom: Single; const Row: Integer;
    const Value: Variant; const State: TGridDrawStates) of object;

  TFGridCanvas = class(TInterfacedObject, FGridCanvas)
  private
    FCanvas: TCanvas;
    procedure Attach(ACanvas: TCanvas);
  public
    procedure FillRect(ALeft, ATop, ARight, ABottom: Single;
      AColor: TAlphaColor; AOpacity: Single); stdcall;
    procedure FillEllipse(ALeft, ATop, ARight, ABottom: Single;
      AColor: TAlphaColor; AOpacity: Single); stdcall;
    procedure DrawEllipse(ALeft, ATop, ARight, ABottom: Single;
      AColor: TAlphaColor; AStrokeWidth, AOpacity: Single); stdcall;
    procedure DrawLine(X1, Y1, X2, Y2: Single; AColor: TAlphaColor;
      AStrokeWidth, AOpacity: Single); stdcall;
    procedure FillText(ALeft, ATop, ARight, ABottom: Single;
      const AText, AFontName: WideString; AFontSize: Single;
      AColor: TAlphaColor; AHorzAlign, AVertAlign: TTextAlign;
      AWordWrap: Boolean; AOpacity: Single); stdcall;
  end;

// =============================================================================
// FStringColumn
// =============================================================================
type
  FStringColumn = interface(IUnknown)
    ['{B2E6A7D4-1B70-4F4F-9CE8-5BB5E04E5F01}']
    procedure FCreate(FParent: TFmxObject); stdcall;
    procedure Header(const FText: WideString); stdcall;
    procedure Width(FWidth: Single); stdcall;
    procedure ReadOnly(FValue: Boolean); stdcall;
    procedure Visible(FValue: Boolean); stdcall;
    procedure Enabled(FValue: Boolean); stdcall;
    procedure HorzAlign(FAlign: TTextAlign); stdcall;
    procedure Padding(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Margins(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Opacity(FOpacity: Single); stdcall;
    procedure SetTag(FTag: Integer); stdcall;
    procedure SetHint(const FText: WideString); stdcall;
    procedure HeaderStyledSettings(FStyledSettings: TStyledSettings); stdcall;
    procedure HeaderFontSetting(const FontName: WideString; FontSize: Single;
      FontColor: TAlphaColor); stdcall;
    procedure HeaderTextSetting(FWordWrap: Boolean;
      FHorzAlign, FVertAlign: TTextAlign); stdcall;
    function GetHeader: WideString; stdcall;
    function GetWidth: Single; stdcall;
    function IsReadOnly: Boolean; stdcall;
    function IsVisible: Boolean; stdcall;
    function GetObject: TFmxObject; stdcall;
    function Handle: TFmxObject; stdcall;
  end;

  TFStringColumn = class(TInterfacedObject, FStringColumn)
  private
    ControlColumn: TStringColumn;
  public
    procedure FCreate(FParent: TFmxObject); stdcall;
    procedure Header(const FText: WideString); stdcall;
    procedure Width(FWidth: Single); stdcall;
    procedure ReadOnly(FValue: Boolean); stdcall;
    procedure Visible(FValue: Boolean); stdcall;
    procedure Enabled(FValue: Boolean); stdcall;
    procedure HorzAlign(FAlign: TTextAlign); stdcall;
    procedure Padding(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Margins(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Opacity(FOpacity: Single); stdcall;
    procedure SetTag(FTag: Integer); stdcall;
    procedure SetHint(const FText: WideString); stdcall;
    procedure HeaderStyledSettings(FStyledSettings: TStyledSettings); stdcall;
    procedure HeaderFontSetting(const FontName: WideString; FontSize: Single;
      FontColor: TAlphaColor); stdcall;
    procedure HeaderTextSetting(FWordWrap: Boolean;
      FHorzAlign, FVertAlign: TTextAlign); stdcall;
    function GetHeader: WideString; stdcall;
    function GetWidth: Single; stdcall;
    function IsReadOnly: Boolean; stdcall;
    function IsVisible: Boolean; stdcall;
    function GetObject: TFmxObject; stdcall;
    function Handle: TFmxObject; stdcall;
  end;

// =============================================================================
// FProgressColumn
// =============================================================================
type
  FProgressColumn = interface(IUnknown)
    ['{A60A4001-9B22-4A66-8A01-000000000001}']
    procedure FCreate(FParent: TFmxObject); stdcall;
    procedure Header(const FText: WideString); stdcall;
    procedure Width(FWidth: Single); stdcall;
    procedure ReadOnly(FValue: Boolean); stdcall;
    procedure Visible(FValue: Boolean); stdcall;
    procedure Enabled(FValue: Boolean); stdcall;
    procedure HorzAlign(FAlign: TTextAlign); stdcall;
    procedure Padding(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Margins(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Opacity(FOpacity: Single); stdcall;
    procedure SetTag(FTag: Integer); stdcall;
    procedure SetHint(const FText: WideString); stdcall;
    procedure HeaderStyledSettings(FStyledSettings: TStyledSettings); stdcall;
    procedure HeaderFontSetting(const FontName: WideString; FontSize: Single;
      FontColor: TAlphaColor); stdcall;
    procedure HeaderTextSetting(FWordWrap: Boolean;
      FHorzAlign, FVertAlign: TTextAlign); stdcall;
    function GetHeader: WideString; stdcall;
    function GetWidth: Single; stdcall;
    function IsReadOnly: Boolean; stdcall;
    function IsVisible: Boolean; stdcall;
    function GetObject: TFmxObject; stdcall;
    function Handle: TFmxObject; stdcall;
    procedure Min(FValue: Single); stdcall;
    procedure Max(FValue: Single); stdcall;
    function GetMin: Single; stdcall;
    function GetMax: Single; stdcall;
  end;

  TFProgressColumn = class(TInterfacedObject, FProgressColumn)
  private
    ControlColumn: TProgressColumn;
  public
    procedure FCreate(FParent: TFmxObject); stdcall;
    procedure Header(const FText: WideString); stdcall;
    procedure Width(FWidth: Single); stdcall;
    procedure ReadOnly(FValue: Boolean); stdcall;
    procedure Visible(FValue: Boolean); stdcall;
    procedure Enabled(FValue: Boolean); stdcall;
    procedure HorzAlign(FAlign: TTextAlign); stdcall;
    procedure Padding(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Margins(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Opacity(FOpacity: Single); stdcall;
    procedure SetTag(FTag: Integer); stdcall;
    procedure SetHint(const FText: WideString); stdcall;
    procedure HeaderStyledSettings(FStyledSettings: TStyledSettings); stdcall;
    procedure HeaderFontSetting(const FontName: WideString; FontSize: Single;
      FontColor: TAlphaColor); stdcall;
    procedure HeaderTextSetting(FWordWrap: Boolean;
      FHorzAlign, FVertAlign: TTextAlign); stdcall;
    function GetHeader: WideString; stdcall;
    function GetWidth: Single; stdcall;
    function IsReadOnly: Boolean; stdcall;
    function IsVisible: Boolean; stdcall;
    function GetObject: TFmxObject; stdcall;
    function Handle: TFmxObject; stdcall;
    procedure Min(FValue: Single); stdcall;
    procedure Max(FValue: Single); stdcall;
    function GetMin: Single; stdcall;
    function GetMax: Single; stdcall;
  end;

// =============================================================================
// FCheckColumn
// =============================================================================
type
  FCheckColumn = interface(IUnknown)
    ['{A60A4002-9B22-4A66-8A01-000000000002}']
    procedure FCreate(FParent: TFmxObject); stdcall;
    procedure Header(const FText: WideString); stdcall;
    procedure Width(FWidth: Single); stdcall;
    procedure ReadOnly(FValue: Boolean); stdcall;
    procedure Visible(FValue: Boolean); stdcall;
    procedure Enabled(FValue: Boolean); stdcall;
    procedure HorzAlign(FAlign: TTextAlign); stdcall;
    procedure Padding(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Margins(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Opacity(FOpacity: Single); stdcall;
    procedure SetTag(FTag: Integer); stdcall;
    procedure SetHint(const FText: WideString); stdcall;
    procedure HeaderStyledSettings(FStyledSettings: TStyledSettings); stdcall;
    procedure HeaderFontSetting(const FontName: WideString; FontSize: Single;
      FontColor: TAlphaColor); stdcall;
    procedure HeaderTextSetting(FWordWrap: Boolean;
      FHorzAlign, FVertAlign: TTextAlign); stdcall;
    function GetHeader: WideString; stdcall;
    function GetWidth: Single; stdcall;
    function IsReadOnly: Boolean; stdcall;
    function IsVisible: Boolean; stdcall;
    function GetObject: TFmxObject; stdcall;
    function Handle: TFmxObject; stdcall;
  end;

  TFCheckColumn = class(TInterfacedObject, FCheckColumn)
  private
    ControlColumn: TCheckColumn;
  public
    procedure FCreate(FParent: TFmxObject); stdcall;
    procedure Header(const FText: WideString); stdcall;
    procedure Width(FWidth: Single); stdcall;
    procedure ReadOnly(FValue: Boolean); stdcall;
    procedure Visible(FValue: Boolean); stdcall;
    procedure Enabled(FValue: Boolean); stdcall;
    procedure HorzAlign(FAlign: TTextAlign); stdcall;
    procedure Padding(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Margins(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Opacity(FOpacity: Single); stdcall;
    procedure SetTag(FTag: Integer); stdcall;
    procedure SetHint(const FText: WideString); stdcall;
    procedure HeaderStyledSettings(FStyledSettings: TStyledSettings); stdcall;
    procedure HeaderFontSetting(const FontName: WideString; FontSize: Single;
      FontColor: TAlphaColor); stdcall;
    procedure HeaderTextSetting(FWordWrap: Boolean;
      FHorzAlign, FVertAlign: TTextAlign); stdcall;
    function GetHeader: WideString; stdcall;
    function GetWidth: Single; stdcall;
    function IsReadOnly: Boolean; stdcall;
    function IsVisible: Boolean; stdcall;
    function GetObject: TFmxObject; stdcall;
    function Handle: TFmxObject; stdcall;
  end;

// =============================================================================
// FDateTimeColumn
// =============================================================================
type
  FDateTimeColumn = interface(IUnknown)
    ['{A60A4003-9B22-4A66-8A01-000000000003}']
    procedure FCreate(FParent: TFmxObject); stdcall;
    procedure Header(const FText: WideString); stdcall;
    procedure Width(FWidth: Single); stdcall;
    procedure ReadOnly(FValue: Boolean); stdcall;
    procedure Visible(FValue: Boolean); stdcall;
    procedure Enabled(FValue: Boolean); stdcall;
    procedure HorzAlign(FAlign: TTextAlign); stdcall;
    procedure Padding(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Margins(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Opacity(FOpacity: Single); stdcall;
    procedure SetTag(FTag: Integer); stdcall;
    procedure SetHint(const FText: WideString); stdcall;
    procedure HeaderStyledSettings(FStyledSettings: TStyledSettings); stdcall;
    procedure HeaderFontSetting(const FontName: WideString; FontSize: Single;
      FontColor: TAlphaColor); stdcall;
    procedure HeaderTextSetting(FWordWrap: Boolean;
      FHorzAlign, FVertAlign: TTextAlign); stdcall;
    function GetHeader: WideString; stdcall;
    function GetWidth: Single; stdcall;
    function IsReadOnly: Boolean; stdcall;
    function IsVisible: Boolean; stdcall;
    function GetObject: TFmxObject; stdcall;
    function Handle: TFmxObject; stdcall;
    procedure Format(const FText: WideString); stdcall;
    procedure ShowClearButton(FValue: Boolean); stdcall;
    function GetFormat: WideString; stdcall;
    function GetShowClearButton: Boolean; stdcall;
  end;

  TFDateTimeColumn = class(TInterfacedObject, FDateTimeColumn)
  private
    ControlColumn: TDateTimeColumn;
  public
    procedure FCreate(FParent: TFmxObject); stdcall;
    procedure Header(const FText: WideString); stdcall;
    procedure Width(FWidth: Single); stdcall;
    procedure ReadOnly(FValue: Boolean); stdcall;
    procedure Visible(FValue: Boolean); stdcall;
    procedure Enabled(FValue: Boolean); stdcall;
    procedure HorzAlign(FAlign: TTextAlign); stdcall;
    procedure Padding(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Margins(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Opacity(FOpacity: Single); stdcall;
    procedure SetTag(FTag: Integer); stdcall;
    procedure SetHint(const FText: WideString); stdcall;
    procedure HeaderStyledSettings(FStyledSettings: TStyledSettings); stdcall;
    procedure HeaderFontSetting(const FontName: WideString; FontSize: Single;
      FontColor: TAlphaColor); stdcall;
    procedure HeaderTextSetting(FWordWrap: Boolean;
      FHorzAlign, FVertAlign: TTextAlign); stdcall;
    function GetHeader: WideString; stdcall;
    function GetWidth: Single; stdcall;
    function IsReadOnly: Boolean; stdcall;
    function IsVisible: Boolean; stdcall;
    function GetObject: TFmxObject; stdcall;
    function Handle: TFmxObject; stdcall;
    procedure Format(const FText: WideString); stdcall;
    procedure ShowClearButton(FValue: Boolean); stdcall;
    function GetFormat: WideString; stdcall;
    function GetShowClearButton: Boolean; stdcall;
  end;

// =============================================================================
// FTimeColumn
// =============================================================================
type
  FTimeColumn = interface(IUnknown)
    ['{A60A4004-9B22-4A66-8A01-000000000004}']
    procedure FCreate(FParent: TFmxObject); stdcall;
    procedure Header(const FText: WideString); stdcall;
    procedure Width(FWidth: Single); stdcall;
    procedure ReadOnly(FValue: Boolean); stdcall;
    procedure Visible(FValue: Boolean); stdcall;
    procedure Enabled(FValue: Boolean); stdcall;
    procedure HorzAlign(FAlign: TTextAlign); stdcall;
    procedure Padding(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Margins(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Opacity(FOpacity: Single); stdcall;
    procedure SetTag(FTag: Integer); stdcall;
    procedure SetHint(const FText: WideString); stdcall;
    procedure HeaderStyledSettings(FStyledSettings: TStyledSettings); stdcall;
    procedure HeaderFontSetting(const FontName: WideString; FontSize: Single;
      FontColor: TAlphaColor); stdcall;
    procedure HeaderTextSetting(FWordWrap: Boolean;
      FHorzAlign, FVertAlign: TTextAlign); stdcall;
    function GetHeader: WideString; stdcall;
    function GetWidth: Single; stdcall;
    function IsReadOnly: Boolean; stdcall;
    function IsVisible: Boolean; stdcall;
    function GetObject: TFmxObject; stdcall;
    function Handle: TFmxObject; stdcall;
    procedure Format(const FText: WideString); stdcall;
    procedure ShowClearButton(FValue: Boolean); stdcall;
    function GetFormat: WideString; stdcall;
    function GetShowClearButton: Boolean; stdcall;
  end;

  TFTimeColumn = class(TInterfacedObject, FTimeColumn)
  private
    ControlColumn: TTimeColumn;
  public
    procedure FCreate(FParent: TFmxObject); stdcall;
    procedure Header(const FText: WideString); stdcall;
    procedure Width(FWidth: Single); stdcall;
    procedure ReadOnly(FValue: Boolean); stdcall;
    procedure Visible(FValue: Boolean); stdcall;
    procedure Enabled(FValue: Boolean); stdcall;
    procedure HorzAlign(FAlign: TTextAlign); stdcall;
    procedure Padding(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Margins(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Opacity(FOpacity: Single); stdcall;
    procedure SetTag(FTag: Integer); stdcall;
    procedure SetHint(const FText: WideString); stdcall;
    procedure HeaderStyledSettings(FStyledSettings: TStyledSettings); stdcall;
    procedure HeaderFontSetting(const FontName: WideString; FontSize: Single;
      FontColor: TAlphaColor); stdcall;
    procedure HeaderTextSetting(FWordWrap: Boolean;
      FHorzAlign, FVertAlign: TTextAlign); stdcall;
    function GetHeader: WideString; stdcall;
    function GetWidth: Single; stdcall;
    function IsReadOnly: Boolean; stdcall;
    function IsVisible: Boolean; stdcall;
    function GetObject: TFmxObject; stdcall;
    function Handle: TFmxObject; stdcall;
    procedure Format(const FText: WideString); stdcall;
    procedure ShowClearButton(FValue: Boolean); stdcall;
    function GetFormat: WideString; stdcall;
    function GetShowClearButton: Boolean; stdcall;
  end;

// =============================================================================
// FPopupColumn
// =============================================================================
type
  FPopupColumn = interface(IUnknown)
    ['{A60A4005-9B22-4A66-8A01-000000000005}']
    procedure FCreate(FParent: TFmxObject); stdcall;
    procedure Header(const FText: WideString); stdcall;
    procedure Width(FWidth: Single); stdcall;
    procedure ReadOnly(FValue: Boolean); stdcall;
    procedure Visible(FValue: Boolean); stdcall;
    procedure Enabled(FValue: Boolean); stdcall;
    procedure HorzAlign(FAlign: TTextAlign); stdcall;
    procedure Padding(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Margins(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Opacity(FOpacity: Single); stdcall;
    procedure SetTag(FTag: Integer); stdcall;
    procedure SetHint(const FText: WideString); stdcall;
    procedure HeaderStyledSettings(FStyledSettings: TStyledSettings); stdcall;
    procedure HeaderFontSetting(const FontName: WideString; FontSize: Single;
      FontColor: TAlphaColor); stdcall;
    procedure HeaderTextSetting(FWordWrap: Boolean;
      FHorzAlign, FVertAlign: TTextAlign); stdcall;
    function GetHeader: WideString; stdcall;
    function GetWidth: Single; stdcall;
    function IsReadOnly: Boolean; stdcall;
    function IsVisible: Boolean; stdcall;
    function GetObject: TFmxObject; stdcall;
    function Handle: TFmxObject; stdcall;
    procedure ItemsClear; stdcall;
    procedure ItemsAdd(const FText: WideString); stdcall;
    procedure ItemsSet(Index: Integer; const FText: WideString); stdcall;
    function ItemsCount: Integer; stdcall;
    function ItemsGet(Index: Integer): WideString; stdcall;
  end;

  TFPopupColumn = class(TInterfacedObject, FPopupColumn)
  private
    ControlColumn: TPopupColumn;
  public
    procedure FCreate(FParent: TFmxObject); stdcall;
    procedure Header(const FText: WideString); stdcall;
    procedure Width(FWidth: Single); stdcall;
    procedure ReadOnly(FValue: Boolean); stdcall;
    procedure Visible(FValue: Boolean); stdcall;
    procedure Enabled(FValue: Boolean); stdcall;
    procedure HorzAlign(FAlign: TTextAlign); stdcall;
    procedure Padding(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Margins(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Opacity(FOpacity: Single); stdcall;
    procedure SetTag(FTag: Integer); stdcall;
    procedure SetHint(const FText: WideString); stdcall;
    procedure HeaderStyledSettings(FStyledSettings: TStyledSettings); stdcall;
    procedure HeaderFontSetting(const FontName: WideString; FontSize: Single;
      FontColor: TAlphaColor); stdcall;
    procedure HeaderTextSetting(FWordWrap: Boolean;
      FHorzAlign, FVertAlign: TTextAlign); stdcall;
    function GetHeader: WideString; stdcall;
    function GetWidth: Single; stdcall;
    function IsReadOnly: Boolean; stdcall;
    function IsVisible: Boolean; stdcall;
    function GetObject: TFmxObject; stdcall;
    function Handle: TFmxObject; stdcall;
    procedure ItemsClear; stdcall;
    procedure ItemsAdd(const FText: WideString); stdcall;
    procedure ItemsSet(Index: Integer; const FText: WideString); stdcall;
    function ItemsCount: Integer; stdcall;
    function ItemsGet(Index: Integer): WideString; stdcall;
  end;

// =============================================================================
// FImageColumn
// =============================================================================
type
  FImageColumn = interface(IUnknown)
    ['{A60A4006-9B22-4A66-8A01-000000000006}']
    procedure FCreate(FParent: TFmxObject); stdcall;
    procedure Header(const FText: WideString); stdcall;
    procedure Width(FWidth: Single); stdcall;
    procedure ReadOnly(FValue: Boolean); stdcall;
    procedure Visible(FValue: Boolean); stdcall;
    procedure Enabled(FValue: Boolean); stdcall;
    procedure HorzAlign(FAlign: TTextAlign); stdcall;
    procedure Padding(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Margins(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Opacity(FOpacity: Single); stdcall;
    procedure SetTag(FTag: Integer); stdcall;
    procedure SetHint(const FText: WideString); stdcall;
    procedure HeaderStyledSettings(FStyledSettings: TStyledSettings); stdcall;
    procedure HeaderFontSetting(const FontName: WideString; FontSize: Single;
      FontColor: TAlphaColor); stdcall;
    procedure HeaderTextSetting(FWordWrap: Boolean;
      FHorzAlign, FVertAlign: TTextAlign); stdcall;
    function GetHeader: WideString; stdcall;
    function GetWidth: Single; stdcall;
    function IsReadOnly: Boolean; stdcall;
    function IsVisible: Boolean; stdcall;
    function GetObject: TFmxObject; stdcall;
    function Handle: TFmxObject; stdcall;
    procedure PreviewSize(FWidth, FHeight: Integer); stdcall;
    function GetPreviewWidth: Integer; stdcall;
    function GetPreviewHeight: Integer; stdcall;
  end;

  TFImageColumn = class(TInterfacedObject, FImageColumn)
  private
    ControlColumn: TImageColumn;
  public
    procedure FCreate(FParent: TFmxObject); stdcall;
    procedure Header(const FText: WideString); stdcall;
    procedure Width(FWidth: Single); stdcall;
    procedure ReadOnly(FValue: Boolean); stdcall;
    procedure Visible(FValue: Boolean); stdcall;
    procedure Enabled(FValue: Boolean); stdcall;
    procedure HorzAlign(FAlign: TTextAlign); stdcall;
    procedure Padding(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Margins(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Opacity(FOpacity: Single); stdcall;
    procedure SetTag(FTag: Integer); stdcall;
    procedure SetHint(const FText: WideString); stdcall;
    procedure HeaderStyledSettings(FStyledSettings: TStyledSettings); stdcall;
    procedure HeaderFontSetting(const FontName: WideString; FontSize: Single;
      FontColor: TAlphaColor); stdcall;
    procedure HeaderTextSetting(FWordWrap: Boolean;
      FHorzAlign, FVertAlign: TTextAlign); stdcall;
    function GetHeader: WideString; stdcall;
    function GetWidth: Single; stdcall;
    function IsReadOnly: Boolean; stdcall;
    function IsVisible: Boolean; stdcall;
    function GetObject: TFmxObject; stdcall;
    function Handle: TFmxObject; stdcall;
    procedure PreviewSize(FWidth, FHeight: Integer); stdcall;
    function GetPreviewWidth: Integer; stdcall;
    function GetPreviewHeight: Integer; stdcall;
  end;

// =============================================================================
// FCurrencyColumn
// =============================================================================
type
  FCurrencyColumn = interface(IUnknown)
    ['{A60A4007-9B22-4A66-8A01-000000000007}']
    procedure FCreate(FParent: TFmxObject); stdcall;
    procedure Header(const FText: WideString); stdcall;
    procedure Width(FWidth: Single); stdcall;
    procedure ReadOnly(FValue: Boolean); stdcall;
    procedure Visible(FValue: Boolean); stdcall;
    procedure Enabled(FValue: Boolean); stdcall;
    procedure HorzAlign(FAlign: TTextAlign); stdcall;
    procedure Padding(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Margins(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Opacity(FOpacity: Single); stdcall;
    procedure SetTag(FTag: Integer); stdcall;
    procedure SetHint(const FText: WideString); stdcall;
    procedure HeaderStyledSettings(FStyledSettings: TStyledSettings); stdcall;
    procedure HeaderFontSetting(const FontName: WideString; FontSize: Single;
      FontColor: TAlphaColor); stdcall;
    procedure HeaderTextSetting(FWordWrap: Boolean;
      FHorzAlign, FVertAlign: TTextAlign); stdcall;
    function GetHeader: WideString; stdcall;
    function GetWidth: Single; stdcall;
    function IsReadOnly: Boolean; stdcall;
    function IsVisible: Boolean; stdcall;
    function GetObject: TFmxObject; stdcall;
    function Handle: TFmxObject; stdcall;
    procedure DecimalDigits(FValue: Integer); stdcall;
    procedure ShowThousandSeparator(FValue: Boolean); stdcall;
    function GetDecimalDigits: Integer; stdcall;
    function GetShowThousandSeparator: Boolean; stdcall;
  end;

  TFCurrencyColumn = class(TInterfacedObject, FCurrencyColumn)
  private
    ControlColumn: TCurrencyColumn;
  public
    procedure FCreate(FParent: TFmxObject); stdcall;
    procedure Header(const FText: WideString); stdcall;
    procedure Width(FWidth: Single); stdcall;
    procedure ReadOnly(FValue: Boolean); stdcall;
    procedure Visible(FValue: Boolean); stdcall;
    procedure Enabled(FValue: Boolean); stdcall;
    procedure HorzAlign(FAlign: TTextAlign); stdcall;
    procedure Padding(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Margins(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Opacity(FOpacity: Single); stdcall;
    procedure SetTag(FTag: Integer); stdcall;
    procedure SetHint(const FText: WideString); stdcall;
    procedure HeaderStyledSettings(FStyledSettings: TStyledSettings); stdcall;
    procedure HeaderFontSetting(const FontName: WideString; FontSize: Single;
      FontColor: TAlphaColor); stdcall;
    procedure HeaderTextSetting(FWordWrap: Boolean;
      FHorzAlign, FVertAlign: TTextAlign); stdcall;
    function GetHeader: WideString; stdcall;
    function GetWidth: Single; stdcall;
    function IsReadOnly: Boolean; stdcall;
    function IsVisible: Boolean; stdcall;
    function GetObject: TFmxObject; stdcall;
    function Handle: TFmxObject; stdcall;
    procedure DecimalDigits(FValue: Integer); stdcall;
    procedure ShowThousandSeparator(FValue: Boolean); stdcall;
    function GetDecimalDigits: Integer; stdcall;
    function GetShowThousandSeparator: Boolean; stdcall;
  end;

// =============================================================================
// FFloatColumn
// =============================================================================
type
  FFloatColumn = interface(IUnknown)
    ['{A60A4008-9B22-4A66-8A01-000000000008}']
    procedure FCreate(FParent: TFmxObject); stdcall;
    procedure Header(const FText: WideString); stdcall;
    procedure Width(FWidth: Single); stdcall;
    procedure ReadOnly(FValue: Boolean); stdcall;
    procedure Visible(FValue: Boolean); stdcall;
    procedure Enabled(FValue: Boolean); stdcall;
    procedure HorzAlign(FAlign: TTextAlign); stdcall;
    procedure Padding(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Margins(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Opacity(FOpacity: Single); stdcall;
    procedure SetTag(FTag: Integer); stdcall;
    procedure SetHint(const FText: WideString); stdcall;
    procedure HeaderStyledSettings(FStyledSettings: TStyledSettings); stdcall;
    procedure HeaderFontSetting(const FontName: WideString; FontSize: Single;
      FontColor: TAlphaColor); stdcall;
    procedure HeaderTextSetting(FWordWrap: Boolean;
      FHorzAlign, FVertAlign: TTextAlign); stdcall;
    function GetHeader: WideString; stdcall;
    function GetWidth: Single; stdcall;
    function IsReadOnly: Boolean; stdcall;
    function IsVisible: Boolean; stdcall;
    function GetObject: TFmxObject; stdcall;
    function Handle: TFmxObject; stdcall;
    procedure DecimalDigits(FValue: Integer); stdcall;
    procedure ShowThousandSeparator(FValue: Boolean); stdcall;
    function GetDecimalDigits: Integer; stdcall;
    function GetShowThousandSeparator: Boolean; stdcall;
  end;

  TFFloatColumn = class(TInterfacedObject, FFloatColumn)
  private
    ControlColumn: TFloatColumn;
  public
    procedure FCreate(FParent: TFmxObject); stdcall;
    procedure Header(const FText: WideString); stdcall;
    procedure Width(FWidth: Single); stdcall;
    procedure ReadOnly(FValue: Boolean); stdcall;
    procedure Visible(FValue: Boolean); stdcall;
    procedure Enabled(FValue: Boolean); stdcall;
    procedure HorzAlign(FAlign: TTextAlign); stdcall;
    procedure Padding(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Margins(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Opacity(FOpacity: Single); stdcall;
    procedure SetTag(FTag: Integer); stdcall;
    procedure SetHint(const FText: WideString); stdcall;
    procedure HeaderStyledSettings(FStyledSettings: TStyledSettings); stdcall;
    procedure HeaderFontSetting(const FontName: WideString; FontSize: Single;
      FontColor: TAlphaColor); stdcall;
    procedure HeaderTextSetting(FWordWrap: Boolean;
      FHorzAlign, FVertAlign: TTextAlign); stdcall;
    function GetHeader: WideString; stdcall;
    function GetWidth: Single; stdcall;
    function IsReadOnly: Boolean; stdcall;
    function IsVisible: Boolean; stdcall;
    function GetObject: TFmxObject; stdcall;
    function Handle: TFmxObject; stdcall;
    procedure DecimalDigits(FValue: Integer); stdcall;
    procedure ShowThousandSeparator(FValue: Boolean); stdcall;
    function GetDecimalDigits: Integer; stdcall;
    function GetShowThousandSeparator: Boolean; stdcall;
  end;

// =============================================================================
// FIntegerColumn
// =============================================================================
type
  FIntegerColumn = interface(IUnknown)
    ['{A60A4009-9B22-4A66-8A01-000000000009}']
    procedure FCreate(FParent: TFmxObject); stdcall;
    procedure Header(const FText: WideString); stdcall;
    procedure Width(FWidth: Single); stdcall;
    procedure ReadOnly(FValue: Boolean); stdcall;
    procedure Visible(FValue: Boolean); stdcall;
    procedure Enabled(FValue: Boolean); stdcall;
    procedure HorzAlign(FAlign: TTextAlign); stdcall;
    procedure Padding(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Margins(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Opacity(FOpacity: Single); stdcall;
    procedure SetTag(FTag: Integer); stdcall;
    procedure SetHint(const FText: WideString); stdcall;
    procedure HeaderStyledSettings(FStyledSettings: TStyledSettings); stdcall;
    procedure HeaderFontSetting(const FontName: WideString; FontSize: Single;
      FontColor: TAlphaColor); stdcall;
    procedure HeaderTextSetting(FWordWrap: Boolean;
      FHorzAlign, FVertAlign: TTextAlign); stdcall;
    function GetHeader: WideString; stdcall;
    function GetWidth: Single; stdcall;
    function IsReadOnly: Boolean; stdcall;
    function IsVisible: Boolean; stdcall;
    function GetObject: TFmxObject; stdcall;
    function Handle: TFmxObject; stdcall;
    procedure DecimalDigits(FValue: Integer); stdcall;
    procedure ShowThousandSeparator(FValue: Boolean); stdcall;
    function GetDecimalDigits: Integer; stdcall;
    function GetShowThousandSeparator: Boolean; stdcall;
  end;

  TFIntegerColumn = class(TInterfacedObject, FIntegerColumn)
  private
    ControlColumn: TIntegerColumn;
  public
    procedure FCreate(FParent: TFmxObject); stdcall;
    procedure Header(const FText: WideString); stdcall;
    procedure Width(FWidth: Single); stdcall;
    procedure ReadOnly(FValue: Boolean); stdcall;
    procedure Visible(FValue: Boolean); stdcall;
    procedure Enabled(FValue: Boolean); stdcall;
    procedure HorzAlign(FAlign: TTextAlign); stdcall;
    procedure Padding(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Margins(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Opacity(FOpacity: Single); stdcall;
    procedure SetTag(FTag: Integer); stdcall;
    procedure SetHint(const FText: WideString); stdcall;
    procedure HeaderStyledSettings(FStyledSettings: TStyledSettings); stdcall;
    procedure HeaderFontSetting(const FontName: WideString; FontSize: Single;
      FontColor: TAlphaColor); stdcall;
    procedure HeaderTextSetting(FWordWrap: Boolean;
      FHorzAlign, FVertAlign: TTextAlign); stdcall;
    function GetHeader: WideString; stdcall;
    function GetWidth: Single; stdcall;
    function IsReadOnly: Boolean; stdcall;
    function IsVisible: Boolean; stdcall;
    function GetObject: TFmxObject; stdcall;
    function Handle: TFmxObject; stdcall;
    procedure DecimalDigits(FValue: Integer); stdcall;
    procedure ShowThousandSeparator(FValue: Boolean); stdcall;
    function GetDecimalDigits: Integer; stdcall;
    function GetShowThousandSeparator: Boolean; stdcall;
  end;

// =============================================================================
// FGlyphColumn
// =============================================================================
type
  FGlyphColumn = interface(IUnknown)
    ['{A60A4010-9B22-4A66-8A01-000000000010}']
    procedure FCreate(FParent: TFmxObject); stdcall;
    procedure Header(const FText: WideString); stdcall;
    procedure Width(FWidth: Single); stdcall;
    procedure ReadOnly(FValue: Boolean); stdcall;
    procedure Visible(FValue: Boolean); stdcall;
    procedure Enabled(FValue: Boolean); stdcall;
    procedure HorzAlign(FAlign: TTextAlign); stdcall;
    procedure Padding(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Margins(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Opacity(FOpacity: Single); stdcall;
    procedure SetTag(FTag: Integer); stdcall;
    procedure SetHint(const FText: WideString); stdcall;
    procedure HeaderStyledSettings(FStyledSettings: TStyledSettings); stdcall;
    procedure HeaderFontSetting(const FontName: WideString; FontSize: Single;
      FontColor: TAlphaColor); stdcall;
    procedure HeaderTextSetting(FWordWrap: Boolean;
      FHorzAlign, FVertAlign: TTextAlign); stdcall;
    function GetHeader: WideString; stdcall;
    function GetWidth: Single; stdcall;
    function IsReadOnly: Boolean; stdcall;
    function IsVisible: Boolean; stdcall;
    function GetObject: TFmxObject; stdcall;
    function Handle: TFmxObject; stdcall;
    procedure Stretch(FValue: Boolean); stdcall;
    function GetStretch: Boolean; stdcall;
    procedure OnGetImageIndex(Event: TGridGetImageIndexEvent); stdcall;
  end;

  TFGlyphColumn = class(TInterfacedObject, FGlyphColumn)
  private
    ControlColumn: TGlyphColumn;
    FOnGetImageIndex: TGridGetImageIndexEvent;
    procedure GridGetImageIndex(Column: TColumn; const Value: TValue;
      var ImageIndex: TImageIndex);
  public
    procedure FCreate(FParent: TFmxObject); stdcall;
    procedure Header(const FText: WideString); stdcall;
    procedure Width(FWidth: Single); stdcall;
    procedure ReadOnly(FValue: Boolean); stdcall;
    procedure Visible(FValue: Boolean); stdcall;
    procedure Enabled(FValue: Boolean); stdcall;
    procedure HorzAlign(FAlign: TTextAlign); stdcall;
    procedure Padding(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Margins(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Opacity(FOpacity: Single); stdcall;
    procedure SetTag(FTag: Integer); stdcall;
    procedure SetHint(const FText: WideString); stdcall;
    procedure HeaderStyledSettings(FStyledSettings: TStyledSettings); stdcall;
    procedure HeaderFontSetting(const FontName: WideString; FontSize: Single;
      FontColor: TAlphaColor); stdcall;
    procedure HeaderTextSetting(FWordWrap: Boolean;
      FHorzAlign, FVertAlign: TTextAlign); stdcall;
    function GetHeader: WideString; stdcall;
    function GetWidth: Single; stdcall;
    function IsReadOnly: Boolean; stdcall;
    function IsVisible: Boolean; stdcall;
    function GetObject: TFmxObject; stdcall;
    function Handle: TFmxObject; stdcall;
    procedure Stretch(FValue: Boolean); stdcall;
    function GetStretch: Boolean; stdcall;
    procedure OnGetImageIndex(Event: TGridGetImageIndexEvent); stdcall;
  end;

// =============================================================================
// FGrid
// =============================================================================
type
  FGrid = interface(IUnknown)
    ['{879D71EE-EF27-4F1B-BB23-2E10F4DFC9B1}']
    procedure FCreate(FParent: TFmxObject); stdcall;
    procedure Cursor(FCursor: TCursor); stdcall;
    procedure Left(FLeft: Single); stdcall;
    procedure Top(FTop: Single); stdcall;
    procedure Height(FHeight: Single); stdcall;
    procedure Width(FWidth: Single); stdcall;
    procedure SetBounds(FLeft, FTop, FWidth, FHeight: Single); stdcall;
    procedure Position(X, Y: Single); stdcall;
    procedure Align(Al: TAlignLayout); stdcall;
    procedure Margins(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Padding(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure SetHint(const FText: WideString); stdcall;
    procedure SetClipParent(FValue: Boolean); stdcall;
    procedure SetClipChildren(FValue: Boolean); stdcall;
    procedure BringToFront; stdcall;
    procedure SendToBack; stdcall;
    procedure SetTag(FTag: Integer); stdcall;
    procedure CanFocus(FValue: Boolean); stdcall;
    procedure CanParentFocus(FValue: Boolean); stdcall;
    procedure ReadOnly(FValue: Boolean); stdcall;
    procedure RowCount(FCount: Integer); stdcall;
    procedure RowHeight(FHeight: Single); stdcall;
    procedure GridOptions(FOptions: TGridOptions); stdcall;
    procedure DefaultDrawing(FValue: Boolean); stdcall;
    procedure Images(FImgList: TImageList); stdcall;
    procedure StyledSettings(FStyledSettings: TStyledSettings); stdcall;
    procedure FontSetting(const FontName: WideString; FontSize: Single;
      FontColor: TAlphaColor); stdcall;
    procedure TextSetting(FWordWrap: Boolean;
      FHorzAlign, FVertAlign: TTextAlign); stdcall;
    procedure FontStyle(FStyle: TFontStyles); stdcall;
    procedure Opacity(FOpacity: Single); stdcall;
    procedure RotationAngle(FValue: Single); stdcall;
    procedure RotationCenter(X, Y: Single); stdcall;
    procedure Enabled(FEnabled: Boolean); stdcall;
    procedure Visible(FVisible: Boolean); stdcall;
    procedure HitTest(FEnabled: Boolean); stdcall;
    procedure StyleLookUp(FStyle: WideString); stdcall;
    procedure AddColumn(FColumn: TFmxObject); stdcall;
    procedure InsertColumn(FIndex: Integer; FColumn: TFmxObject); stdcall;
    procedure DeleteColumn(FIndex: Integer); stdcall;
    procedure MoveColumn(FOldIndex, FNewIndex: Integer); stdcall;
    procedure ClearColumns; stdcall;
    procedure SetSelected(FIndex: Integer); stdcall;
    procedure SetCol(FIndex: Integer); stdcall;
    procedure SetRow(FIndex: Integer); stdcall;
    procedure SetTopRow(FIndex: Integer); stdcall;
    procedure SetLeftColumn(FIndex: Integer); stdcall;
    procedure SelectCell(FCol, FRow: Integer); stdcall;
    procedure SelectColumn(FCol: Integer); stdcall;
    procedure SelectRow(FRow: Integer); stdcall;
    procedure SetTopLeft(FCol, FRow: Integer); stdcall;
    procedure ScrollToSelectedCell; stdcall;
    procedure EditorMode(FValue: Boolean); stdcall;
    procedure BeginUpdate; stdcall;
    procedure EndUpdate; stdcall;
    function ColumnCount: Integer; stdcall;
    function GetColumn(FIndex: Integer): TFmxObject; stdcall;
    function GetRowCount: Integer; stdcall;
    function GetRowHeight: Single; stdcall;
    function GetGridOptions: TGridOptions; stdcall;
    function GetSelected: Integer; stdcall;
    function GetCol: Integer; stdcall;
    function GetRow: Integer; stdcall;
    function GetTopRow: Integer; stdcall;
    function GetBottomRow: Integer; stdcall;
    function GetLeftColumn: Integer; stdcall;
    function GetRightColumn: Integer; stdcall;
    function GetVisibleColumnCount: Integer; stdcall;
    function GetVisibleRows: Integer; stdcall;
    function CanEdit: Boolean; stdcall;
    function IsEditorMode: Boolean; stdcall;
    function IsReadOnly: Boolean; stdcall;
    function IsVisible: Boolean; stdcall;
    function GetTag: Integer; stdcall;
    function GetLeft: Single; stdcall;
    function GetTop: Single; stdcall;
    function GetHeight: Single; stdcall;
    function GetWidth: Single; stdcall;
    function GetObject: TFmxObject; stdcall;
    procedure OnGetValue(Event: TGridGetValueEvent); stdcall;
    procedure OnSetValue(Event: TGridSetValueEvent); stdcall;
    procedure OnHeaderClick(Event: THeaderClick); stdcall;
    procedure OnCellClick(Event: TCellClick); stdcall;
    procedure OnCellDblClick(Event: TCellClick); stdcall;
    procedure OnColumnMoved(Event: TColumnMovedEvent); stdcall;
    procedure OnSelectCell(Event: TSelectCell); stdcall;
    procedure OnSelChanged(Event: TNotifyEvent); stdcall;
    procedure OnEditingDone(Event: TOnEditingDone); stdcall;
    procedure OnResize(Event: TNotifyEvent); stdcall;
    procedure OnResized(Event: TNotifyEvent); stdcall;
    function Handle: TFmxObject; stdcall;
    procedure SetBitmapCell(ACol, ARow: Integer;
      const FileName: WideString); stdcall;
    procedure ClearBitmapCell(ACol, ARow: Integer); stdcall;
    function HasBitmapCell(ACol, ARow: Integer): Boolean; stdcall;
    procedure OnDrawColumnBackground
      (Event: TGridDrawColumnBackgroundEvent); stdcall;
    procedure OnDrawColumnCell(Event: TGridDrawColumnCellEvent); stdcall;
  end;

  TFGrid = class(TInterfacedObject, FGrid)
  private
    ControlGrid: TGrid;
    FOnGetValue: TGridGetValueEvent;
    FOnSetValue: TGridSetValueEvent;
    FCellBitmaps: TObjectDictionary<Int64, TBitmap>;
    FOnDrawColumnBackground: TGridDrawColumnBackgroundEvent;
    FOnDrawColumnCell: TGridDrawColumnCellEvent;
    FDrawCanvas: FGridCanvas;
    FDrawCanvasObject: TFGridCanvas;
    procedure GridGetValue(Sender: TObject; const ACol, ARow: Integer;
      var Value: TValue);
    procedure GridSetValue(Sender: TObject; const ACol, ARow: Integer;
      const Value: TValue);
    procedure GridDrawColumnBackground(Sender: TObject; const Canvas: TCanvas;
      const Column: TColumn; const Bounds: TRectF; const Row: Integer;
      const Value: TValue; const State: TGridDrawStates);
    procedure GridDrawColumnCell(Sender: TObject; const Canvas: TCanvas;
      const Column: TColumn; const Bounds: TRectF; const Row: Integer;
      const Value: TValue; const State: TGridDrawStates);
  public
    destructor Destroy; override;

    procedure FCreate(FParent: TFmxObject); stdcall;
    procedure Cursor(FCursor: TCursor); stdcall;
    procedure Left(FLeft: Single); stdcall;
    procedure Top(FTop: Single); stdcall;
    procedure Height(FHeight: Single); stdcall;
    procedure Width(FWidth: Single); stdcall;
    procedure SetBounds(FLeft, FTop, FWidth, FHeight: Single); stdcall;
    procedure Position(X, Y: Single); stdcall;
    procedure Align(Al: TAlignLayout); stdcall;
    procedure Margins(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Padding(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure SetHint(const FText: WideString); stdcall;
    procedure SetClipParent(FValue: Boolean); stdcall;
    procedure SetClipChildren(FValue: Boolean); stdcall;
    procedure BringToFront; stdcall;
    procedure SendToBack; stdcall;
    procedure SetTag(FTag: Integer); stdcall;
    procedure CanFocus(FValue: Boolean); stdcall;
    procedure CanParentFocus(FValue: Boolean); stdcall;
    procedure ReadOnly(FValue: Boolean); stdcall;
    procedure RowCount(FCount: Integer); stdcall;
    procedure RowHeight(FHeight: Single); stdcall;
    procedure GridOptions(FOptions: TGridOptions); stdcall;
    procedure DefaultDrawing(FValue: Boolean); stdcall;
    procedure Images(FImgList: TImageList); stdcall;
    procedure StyledSettings(FStyledSettings: TStyledSettings); stdcall;
    procedure FontSetting(const FontName: WideString; FontSize: Single;
      FontColor: TAlphaColor); stdcall;
    procedure TextSetting(FWordWrap: Boolean;
      FHorzAlign, FVertAlign: TTextAlign); stdcall;
    procedure FontStyle(FStyle: TFontStyles); stdcall;
    procedure Opacity(FOpacity: Single); stdcall;
    procedure RotationAngle(FValue: Single); stdcall;
    procedure RotationCenter(X, Y: Single); stdcall;
    procedure Enabled(FEnabled: Boolean); stdcall;
    procedure Visible(FVisible: Boolean); stdcall;
    procedure HitTest(FEnabled: Boolean); stdcall;
    procedure StyleLookUp(FStyle: WideString); stdcall;
    procedure AddColumn(FColumn: TFmxObject); stdcall;
    procedure InsertColumn(FIndex: Integer; FColumn: TFmxObject); stdcall;
    procedure DeleteColumn(FIndex: Integer); stdcall;
    procedure MoveColumn(FOldIndex, FNewIndex: Integer); stdcall;
    procedure ClearColumns; stdcall;
    procedure SetSelected(FIndex: Integer); stdcall;
    procedure SetCol(FIndex: Integer); stdcall;
    procedure SetRow(FIndex: Integer); stdcall;
    procedure SetTopRow(FIndex: Integer); stdcall;
    procedure SetLeftColumn(FIndex: Integer); stdcall;
    procedure SelectCell(FCol, FRow: Integer); stdcall;
    procedure SelectColumn(FCol: Integer); stdcall;
    procedure SelectRow(FRow: Integer); stdcall;
    procedure SetTopLeft(FCol, FRow: Integer); stdcall;
    procedure ScrollToSelectedCell; stdcall;
    procedure EditorMode(FValue: Boolean); stdcall;
    procedure BeginUpdate; stdcall;
    procedure EndUpdate; stdcall;
    function ColumnCount: Integer; stdcall;
    function GetColumn(FIndex: Integer): TFmxObject; stdcall;
    function GetRowCount: Integer; stdcall;
    function GetRowHeight: Single; stdcall;
    function GetGridOptions: TGridOptions; stdcall;
    function GetSelected: Integer; stdcall;
    function GetCol: Integer; stdcall;
    function GetRow: Integer; stdcall;
    function GetTopRow: Integer; stdcall;
    function GetBottomRow: Integer; stdcall;
    function GetLeftColumn: Integer; stdcall;
    function GetRightColumn: Integer; stdcall;
    function GetVisibleColumnCount: Integer; stdcall;
    function GetVisibleRows: Integer; stdcall;
    function CanEdit: Boolean; stdcall;
    function IsEditorMode: Boolean; stdcall;
    function IsReadOnly: Boolean; stdcall;
    function IsVisible: Boolean; stdcall;
    function GetTag: Integer; stdcall;
    function GetLeft: Single; stdcall;
    function GetTop: Single; stdcall;
    function GetHeight: Single; stdcall;
    function GetWidth: Single; stdcall;
    function GetObject: TFmxObject; stdcall;
    procedure OnGetValue(Event: TGridGetValueEvent); stdcall;
    procedure OnSetValue(Event: TGridSetValueEvent); stdcall;
    procedure OnHeaderClick(Event: THeaderClick); stdcall;
    procedure OnCellClick(Event: TCellClick); stdcall;
    procedure OnCellDblClick(Event: TCellClick); stdcall;
    procedure OnColumnMoved(Event: TColumnMovedEvent); stdcall;
    procedure OnSelectCell(Event: TSelectCell); stdcall;
    procedure OnSelChanged(Event: TNotifyEvent); stdcall;
    procedure OnEditingDone(Event: TOnEditingDone); stdcall;
    procedure OnResize(Event: TNotifyEvent); stdcall;
    procedure OnResized(Event: TNotifyEvent); stdcall;
    function Handle: TFmxObject; stdcall;
    procedure SetBitmapCell(ACol, ARow: Integer;
      const FileName: WideString); stdcall;
    procedure ClearBitmapCell(ACol, ARow: Integer); stdcall;
    function HasBitmapCell(ACol, ARow: Integer): Boolean; stdcall;
    procedure OnDrawColumnBackground
      (Event: TGridDrawColumnBackgroundEvent); stdcall;
    procedure OnDrawColumnCell(Event: TGridDrawColumnCellEvent); stdcall;
  end;

// =============================================================================
// FStringGrid
// =============================================================================
  FStringGrid = interface(IUnknown)
    ['{6F6C0E42-A1F6-4D93-AB21-8F27E4C3B970}']
    procedure FCreate(FParent: TFmxObject); stdcall;
    procedure Cursor(FCursor: TCursor); stdcall;
    procedure Left(FLeft: Single); stdcall;
    procedure Top(FTop: Single); stdcall;
    procedure Height(FHeight: Single); stdcall;
    procedure Width(FWidth: Single); stdcall;
    procedure SetBounds(FLeft, FTop, FWidth, FHeight: Single); stdcall;
    procedure Position(X, Y: Single); stdcall;
    procedure Align(Al: TAlignLayout); stdcall;
    procedure Margins(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Padding(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure SetHint(const FText: WideString); stdcall;
    procedure SetClipParent(FValue: Boolean); stdcall;
    procedure SetClipChildren(FValue: Boolean); stdcall;
    procedure BringToFront; stdcall;
    procedure SendToBack; stdcall;
    procedure SetTag(FTag: Integer); stdcall;
    procedure CanFocus(FValue: Boolean); stdcall;
    procedure CanParentFocus(FValue: Boolean); stdcall;
    procedure ReadOnly(FValue: Boolean); stdcall;
    procedure RowCount(FCount: Integer); stdcall;
    procedure RowHeight(FHeight: Single); stdcall;
    procedure GridOptions(FOptions: TGridOptions); stdcall;
    procedure DefaultDrawing(FValue: Boolean); stdcall;
    procedure Images(FImgList: TImageList); stdcall;
    procedure StyledSettings(FStyledSettings: TStyledSettings); stdcall;
    procedure FontSetting(const FontName: WideString; FontSize: Single;
      FontColor: TAlphaColor); stdcall;
    procedure TextSetting(FWordWrap: Boolean;
      FHorzAlign, FVertAlign: TTextAlign); stdcall;
    procedure FontStyle(FStyle: TFontStyles); stdcall;
    procedure Opacity(FOpacity: Single); stdcall;
    procedure RotationAngle(FValue: Single); stdcall;
    procedure RotationCenter(X, Y: Single); stdcall;
    procedure Enabled(FEnabled: Boolean); stdcall;
    procedure Visible(FVisible: Boolean); stdcall;
    procedure HitTest(FEnabled: Boolean); stdcall;
    procedure StyleLookUp(FStyle: WideString); stdcall;
    procedure AddColumn(FColumn: TFmxObject); stdcall;
    procedure InsertColumn(FIndex: Integer; FColumn: TFmxObject); stdcall;
    procedure DeleteColumn(FIndex: Integer); stdcall;
    procedure MoveColumn(FOldIndex, FNewIndex: Integer); stdcall;
    procedure ClearColumns; stdcall;
    procedure SetSelected(FIndex: Integer); stdcall;
    procedure SetCol(FIndex: Integer); stdcall;
    procedure SetRow(FIndex: Integer); stdcall;
    procedure SetTopRow(FIndex: Integer); stdcall;
    procedure SetLeftColumn(FIndex: Integer); stdcall;
    procedure SelectCell(FCol, FRow: Integer); stdcall;
    procedure SelectColumn(FCol: Integer); stdcall;
    procedure SelectRow(FRow: Integer); stdcall;
    procedure SetTopLeft(FCol, FRow: Integer); stdcall;
    procedure ScrollToSelectedCell; stdcall;
    procedure EditorMode(FValue: Boolean); stdcall;
    procedure BeginUpdate; stdcall;
    procedure EndUpdate; stdcall;
    function ColumnCount: Integer; stdcall;
    function GetColumn(FIndex: Integer): TFmxObject; stdcall;
    function GetRowCount: Integer; stdcall;
    function GetRowHeight: Single; stdcall;
    function GetGridOptions: TGridOptions; stdcall;
    function GetSelected: Integer; stdcall;
    function GetCol: Integer; stdcall;
    function GetRow: Integer; stdcall;
    function GetTopRow: Integer; stdcall;
    function GetBottomRow: Integer; stdcall;
    function GetLeftColumn: Integer; stdcall;
    function GetRightColumn: Integer; stdcall;
    function GetVisibleColumnCount: Integer; stdcall;
    function GetVisibleRows: Integer; stdcall;
    function CanEdit: Boolean; stdcall;
    function IsEditorMode: Boolean; stdcall;
    function IsReadOnly: Boolean; stdcall;
    function IsVisible: Boolean; stdcall;
    function GetTag: Integer; stdcall;
    function GetLeft: Single; stdcall;
    function GetTop: Single; stdcall;
    function GetHeight: Single; stdcall;
    function GetWidth: Single; stdcall;
    function GetObject: TFmxObject; stdcall;
    procedure OnGetValue(Event: TGridGetValueEvent); stdcall;
    procedure OnSetValue(Event: TGridSetValueEvent); stdcall;
    procedure OnHeaderClick(Event: THeaderClick); stdcall;
    procedure OnCellClick(Event: TCellClick); stdcall;
    procedure OnCellDblClick(Event: TCellClick); stdcall;
    procedure OnColumnMoved(Event: TColumnMovedEvent); stdcall;
    procedure OnSelectCell(Event: TSelectCell); stdcall;
    procedure OnSelChanged(Event: TNotifyEvent); stdcall;
    procedure OnEditingDone(Event: TOnEditingDone); stdcall;
    procedure OnResize(Event: TNotifyEvent); stdcall;
    procedure OnResized(Event: TNotifyEvent); stdcall;
    function Handle: TFmxObject; stdcall;
    function GetCell(ACol, ARow: Integer): WideString; stdcall;
    procedure SetCell(ACol, ARow: Integer; const Value: WideString); stdcall;
    procedure OnDrawColumnBackground
      (Event: TGridDrawColumnBackgroundEvent); stdcall;
    procedure OnDrawColumnCell(Event: TGridDrawColumnCellEvent); stdcall;
  end;

  TFStringGrid = class(TInterfacedObject, FStringGrid)
  private
    ControlStringGrid: TStringGrid;
    FOnGetValue: TGridGetValueEvent;
    FOnSetValue: TGridSetValueEvent;
    FOnDrawColumnBackground: TGridDrawColumnBackgroundEvent;
    FOnDrawColumnCell: TGridDrawColumnCellEvent;
    FDrawCanvas: FGridCanvas;
    FDrawCanvasObject: TFGridCanvas;
    procedure GridGetValue(Sender: TObject; const ACol, ARow: Integer;
      var Value: TValue);
    procedure GridSetValue(Sender: TObject; const ACol, ARow: Integer;
      const Value: TValue);
    procedure GridDrawColumnBackground(Sender: TObject; const Canvas: TCanvas;
      const Column: TColumn; const Bounds: TRectF; const Row: Integer;
      const Value: TValue; const State: TGridDrawStates);
    procedure GridDrawColumnCell(Sender: TObject; const Canvas: TCanvas;
      const Column: TColumn; const Bounds: TRectF; const Row: Integer;
      const Value: TValue; const State: TGridDrawStates);
  public
    procedure FCreate(FParent: TFmxObject); stdcall;
    procedure Cursor(FCursor: TCursor); stdcall;
    procedure Left(FLeft: Single); stdcall;
    procedure Top(FTop: Single); stdcall;
    procedure Height(FHeight: Single); stdcall;
    procedure Width(FWidth: Single); stdcall;
    procedure SetBounds(FLeft, FTop, FWidth, FHeight: Single); stdcall;
    procedure Position(X, Y: Single); stdcall;
    procedure Align(Al: TAlignLayout); stdcall;
    procedure Margins(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure Padding(FLeft, FTop, FRight, FBottom: Single); stdcall;
    procedure SetHint(const FText: WideString); stdcall;
    procedure SetClipParent(FValue: Boolean); stdcall;
    procedure SetClipChildren(FValue: Boolean); stdcall;
    procedure BringToFront; stdcall;
    procedure SendToBack; stdcall;
    procedure SetTag(FTag: Integer); stdcall;
    procedure CanFocus(FValue: Boolean); stdcall;
    procedure CanParentFocus(FValue: Boolean); stdcall;
    procedure ReadOnly(FValue: Boolean); stdcall;
    procedure RowCount(FCount: Integer); stdcall;
    procedure RowHeight(FHeight: Single); stdcall;
    procedure GridOptions(FOptions: TGridOptions); stdcall;
    procedure DefaultDrawing(FValue: Boolean); stdcall;
    procedure Images(FImgList: TImageList); stdcall;
    procedure StyledSettings(FStyledSettings: TStyledSettings); stdcall;
    procedure FontSetting(const FontName: WideString; FontSize: Single;
      FontColor: TAlphaColor); stdcall;
    procedure TextSetting(FWordWrap: Boolean;
      FHorzAlign, FVertAlign: TTextAlign); stdcall;
    procedure FontStyle(FStyle: TFontStyles); stdcall;
    procedure Opacity(FOpacity: Single); stdcall;
    procedure RotationAngle(FValue: Single); stdcall;
    procedure RotationCenter(X, Y: Single); stdcall;
    procedure Enabled(FEnabled: Boolean); stdcall;
    procedure Visible(FVisible: Boolean); stdcall;
    procedure HitTest(FEnabled: Boolean); stdcall;
    procedure StyleLookUp(FStyle: WideString); stdcall;
    procedure AddColumn(FColumn: TFmxObject); stdcall;
    procedure InsertColumn(FIndex: Integer; FColumn: TFmxObject); stdcall;
    procedure DeleteColumn(FIndex: Integer); stdcall;
    procedure MoveColumn(FOldIndex, FNewIndex: Integer); stdcall;
    procedure ClearColumns; stdcall;
    procedure SetSelected(FIndex: Integer); stdcall;
    procedure SetCol(FIndex: Integer); stdcall;
    procedure SetRow(FIndex: Integer); stdcall;
    procedure SetTopRow(FIndex: Integer); stdcall;
    procedure SetLeftColumn(FIndex: Integer); stdcall;
    procedure SelectCell(FCol, FRow: Integer); stdcall;
    procedure SelectColumn(FCol: Integer); stdcall;
    procedure SelectRow(FRow: Integer); stdcall;
    procedure SetTopLeft(FCol, FRow: Integer); stdcall;
    procedure ScrollToSelectedCell; stdcall;
    procedure EditorMode(FValue: Boolean); stdcall;
    procedure BeginUpdate; stdcall;
    procedure EndUpdate; stdcall;
    function ColumnCount: Integer; stdcall;
    function GetColumn(FIndex: Integer): TFmxObject; stdcall;
    function GetRowCount: Integer; stdcall;
    function GetRowHeight: Single; stdcall;
    function GetGridOptions: TGridOptions; stdcall;
    function GetSelected: Integer; stdcall;
    function GetCol: Integer; stdcall;
    function GetRow: Integer; stdcall;
    function GetTopRow: Integer; stdcall;
    function GetBottomRow: Integer; stdcall;
    function GetLeftColumn: Integer; stdcall;
    function GetRightColumn: Integer; stdcall;
    function GetVisibleColumnCount: Integer; stdcall;
    function GetVisibleRows: Integer; stdcall;
    function CanEdit: Boolean; stdcall;
    function IsEditorMode: Boolean; stdcall;
    function IsReadOnly: Boolean; stdcall;
    function IsVisible: Boolean; stdcall;
    function GetTag: Integer; stdcall;
    function GetLeft: Single; stdcall;
    function GetTop: Single; stdcall;
    function GetHeight: Single; stdcall;
    function GetWidth: Single; stdcall;
    function GetObject: TFmxObject; stdcall;
    procedure OnGetValue(Event: TGridGetValueEvent); stdcall;
    procedure OnSetValue(Event: TGridSetValueEvent); stdcall;
    procedure OnHeaderClick(Event: THeaderClick); stdcall;
    procedure OnCellClick(Event: TCellClick); stdcall;
    procedure OnCellDblClick(Event: TCellClick); stdcall;
    procedure OnColumnMoved(Event: TColumnMovedEvent); stdcall;
    procedure OnSelectCell(Event: TSelectCell); stdcall;
    procedure OnSelChanged(Event: TNotifyEvent); stdcall;
    procedure OnEditingDone(Event: TOnEditingDone); stdcall;
    procedure OnResize(Event: TNotifyEvent); stdcall;
    procedure OnResized(Event: TNotifyEvent); stdcall;
    function Handle: TFmxObject; stdcall;
    function GetCell(ACol, ARow: Integer): WideString; stdcall;
    procedure SetCell(ACol, ARow: Integer; const Value: WideString); stdcall;
    procedure OnDrawColumnBackground
      (Event: TGridDrawColumnBackgroundEvent); stdcall;
    procedure OnDrawColumnCell(Event: TGridDrawColumnCellEvent); stdcall;
  end;

// =============================================================================
// Exports
// =============================================================================
function InitStringColumnHandle: FStringColumn; stdcall;
function InitProgressColumnHandle: FProgressColumn; stdcall;
function InitCheckColumnHandle: FCheckColumn; stdcall;
function InitDateTimeColumnHandle: FDateTimeColumn; stdcall;
function InitTimeColumnHandle: FTimeColumn; stdcall;
function InitPopupColumnHandle: FPopupColumn; stdcall;
function InitImageColumnHandle: FImageColumn; stdcall;
function InitCurrencyColumnHandle: FCurrencyColumn; stdcall;
function InitFloatColumnHandle: FFloatColumn; stdcall;
function InitIntegerColumnHandle: FIntegerColumn; stdcall;
function InitGlyphColumnHandle: FGlyphColumn; stdcall;
function InitGridCanvas: FGridCanvas; stdcall;
function InitGridHandle: FGrid; stdcall;
function InitStringGridHandle: FStringGrid; stdcall;

implementation

uses
  System.SysUtils, System.Variants,
  FMX.Consts;

// =============================================================================
// FStringColumn
// =============================================================================
procedure TFStringColumn.FCreate(FParent: TFmxObject);
begin
  ControlColumn := TStringColumn.Create(TFmxObject(FParent));
end;

procedure TFStringColumn.Header(const FText: WideString);
begin
  ControlColumn.Header := string(FText);
end;

procedure TFStringColumn.Width(FWidth: Single);
begin
  ControlColumn.Width := FWidth;
end;

procedure TFStringColumn.ReadOnly(FValue: Boolean);
begin
  ControlColumn.ReadOnly := FValue;
end;

procedure TFStringColumn.Visible(FValue: Boolean);
begin
  ControlColumn.Visible := FValue;
end;

procedure TFStringColumn.Enabled(FValue: Boolean);
begin
  ControlColumn.Enabled := FValue;
end;

procedure TFStringColumn.HorzAlign(FAlign: TTextAlign);
begin
  ControlColumn.HorzAlign := TTextAlign(FAlign);
end;

procedure TFStringColumn.Padding(FLeft, FTop, FRight, FBottom: Single);
begin
  ControlColumn.Padding.Left := FLeft;
  ControlColumn.Padding.Top := FTop;
  ControlColumn.Padding.Right := FRight;
  ControlColumn.Padding.Bottom := FBottom;
end;

procedure TFStringColumn.Margins(FLeft, FTop, FRight, FBottom: Single);
begin
  ControlColumn.Margins.Left := FLeft;
  ControlColumn.Margins.Top := FTop;
  ControlColumn.Margins.Right := FRight;
  ControlColumn.Margins.Bottom := FBottom;
end;

procedure TFStringColumn.Opacity(FOpacity: Single);
begin
  ControlColumn.Opacity := FOpacity;
end;

procedure TFStringColumn.SetTag(FTag: Integer);
begin
  ControlColumn.Tag := FTag;
end;

procedure TFStringColumn.SetHint(const FText: WideString);
begin
  ControlColumn.ShowHint := True;
  ControlColumn.Hint := string(FText);
end;

procedure TFStringColumn.HeaderStyledSettings(FStyledSettings: TStyledSettings);
begin
  ControlColumn.HeaderSettings.StyledSettings :=
    TStyledSettings(FStyledSettings);
end;

procedure TFStringColumn.HeaderFontSetting(const FontName: WideString;
  FontSize: Single; FontColor: TAlphaColor);
begin
  ControlColumn.HeaderSettings.StyledSettings := [];
  ControlColumn.HeaderSettings.TextSettings.Font.Family := string(FontName);
  ControlColumn.HeaderSettings.TextSettings.Font.Size := FontSize;
  ControlColumn.HeaderSettings.TextSettings.FontColor := TAlphaColor(FontColor);
end;

procedure TFStringColumn.HeaderTextSetting(FWordWrap: Boolean;
  FHorzAlign, FVertAlign: TTextAlign);
begin
  ControlColumn.HeaderSettings.TextSettings.WordWrap := FWordWrap;
  ControlColumn.HeaderSettings.TextSettings.HorzAlign := TTextAlign(FHorzAlign);
  ControlColumn.HeaderSettings.TextSettings.VertAlign := TTextAlign(FVertAlign);
end;

function TFStringColumn.GetHeader: WideString;
begin
  Result := WideString(ControlColumn.Header);
end;

function TFStringColumn.GetWidth: Single;
begin
  Result := ControlColumn.Width;
end;

function TFStringColumn.IsReadOnly: Boolean;
begin
  Result := ControlColumn.ReadOnly;
end;

function TFStringColumn.IsVisible: Boolean;
begin
  Result := ControlColumn.Visible;
end;

function TFStringColumn.GetObject: TFmxObject;
begin
  Result := TFmxObject(ControlColumn);
end;

function TFStringColumn.Handle: TFmxObject;
begin
  Result := TFmxObject(ControlColumn);
end;

// =============================================================================
// FProgressColumn
// =============================================================================
procedure TFProgressColumn.FCreate(FParent: TFmxObject);
begin
  ControlColumn := TProgressColumn.Create(TFmxObject(FParent));
end;

procedure TFProgressColumn.Header(const FText: WideString);
begin
  ControlColumn.Header := string(FText);
end;

procedure TFProgressColumn.Width(FWidth: Single);
begin
  ControlColumn.Width := FWidth;
end;

procedure TFProgressColumn.ReadOnly(FValue: Boolean);
begin
  ControlColumn.ReadOnly := FValue;
end;

procedure TFProgressColumn.Visible(FValue: Boolean);
begin
  ControlColumn.Visible := FValue;
end;

procedure TFProgressColumn.Enabled(FValue: Boolean);
begin
  ControlColumn.Enabled := FValue;
end;

procedure TFProgressColumn.HorzAlign(FAlign: TTextAlign);
begin
  ControlColumn.HorzAlign := TTextAlign(FAlign);
end;

procedure TFProgressColumn.Padding(FLeft, FTop, FRight, FBottom: Single);
begin
  ControlColumn.Padding.Left := FLeft;
  ControlColumn.Padding.Top := FTop;
  ControlColumn.Padding.Right := FRight;
  ControlColumn.Padding.Bottom := FBottom;
end;

procedure TFProgressColumn.Margins(FLeft, FTop, FRight, FBottom: Single);
begin
  ControlColumn.Margins.Left := FLeft;
  ControlColumn.Margins.Top := FTop;
  ControlColumn.Margins.Right := FRight;
  ControlColumn.Margins.Bottom := FBottom;
end;

procedure TFProgressColumn.Opacity(FOpacity: Single);
begin
  ControlColumn.Opacity := FOpacity;
end;

procedure TFProgressColumn.SetTag(FTag: Integer);
begin
  ControlColumn.Tag := FTag;
end;

procedure TFProgressColumn.SetHint(const FText: WideString);
begin
  ControlColumn.ShowHint := True;
  ControlColumn.Hint := string(FText);
end;

procedure TFProgressColumn.HeaderStyledSettings(FStyledSettings
  : TStyledSettings);
begin
  ControlColumn.HeaderSettings.StyledSettings :=
    TStyledSettings(FStyledSettings);
end;

procedure TFProgressColumn.HeaderFontSetting(const FontName: WideString;
  FontSize: Single; FontColor: TAlphaColor);
begin
  ControlColumn.HeaderSettings.StyledSettings := [];
  ControlColumn.HeaderSettings.TextSettings.Font.Family := string(FontName);
  ControlColumn.HeaderSettings.TextSettings.Font.Size := FontSize;
  ControlColumn.HeaderSettings.TextSettings.FontColor := TAlphaColor(FontColor);
end;

procedure TFProgressColumn.HeaderTextSetting(FWordWrap: Boolean;
  FHorzAlign, FVertAlign: TTextAlign);
begin
  ControlColumn.HeaderSettings.TextSettings.WordWrap := FWordWrap;
  ControlColumn.HeaderSettings.TextSettings.HorzAlign := TTextAlign(FHorzAlign);
  ControlColumn.HeaderSettings.TextSettings.VertAlign := TTextAlign(FVertAlign);
end;

function TFProgressColumn.GetHeader: WideString;
begin
  Result := WideString(ControlColumn.Header);
end;

function TFProgressColumn.GetWidth: Single;
begin
  Result := ControlColumn.Width;
end;

function TFProgressColumn.IsReadOnly: Boolean;
begin
  Result := ControlColumn.ReadOnly;
end;

function TFProgressColumn.IsVisible: Boolean;
begin
  Result := ControlColumn.Visible;
end;

function TFProgressColumn.GetObject: TFmxObject;
begin
  Result := TFmxObject(ControlColumn);
end;

function TFProgressColumn.Handle: TFmxObject;
begin
  Result := TFmxObject(ControlColumn);
end;

procedure TFProgressColumn.Min(FValue: Single);
begin
  ControlColumn.Min := FValue;
end;

procedure TFProgressColumn.Max(FValue: Single);
begin
  ControlColumn.Max := FValue;
end;

function TFProgressColumn.GetMin: Single;
begin
  Result := ControlColumn.Min;
end;

function TFProgressColumn.GetMax: Single;
begin
  Result := ControlColumn.Max;
end;

// =============================================================================
// FCheckColumn
// =============================================================================
procedure TFCheckColumn.FCreate(FParent: TFmxObject);
begin
  ControlColumn := TCheckColumn.Create(TFmxObject(FParent));
end;

procedure TFCheckColumn.Header(const FText: WideString);
begin
  ControlColumn.Header := string(FText);
end;

procedure TFCheckColumn.Width(FWidth: Single);
begin
  ControlColumn.Width := FWidth;
end;

procedure TFCheckColumn.ReadOnly(FValue: Boolean);
begin
  ControlColumn.ReadOnly := FValue;
end;

procedure TFCheckColumn.Visible(FValue: Boolean);
begin
  ControlColumn.Visible := FValue;
end;

procedure TFCheckColumn.Enabled(FValue: Boolean);
begin
  ControlColumn.Enabled := FValue;
end;

procedure TFCheckColumn.HorzAlign(FAlign: TTextAlign);
begin
  ControlColumn.HorzAlign := TTextAlign(FAlign);
end;

procedure TFCheckColumn.Padding(FLeft, FTop, FRight, FBottom: Single);
begin
  ControlColumn.Padding.Left := FLeft;
  ControlColumn.Padding.Top := FTop;
  ControlColumn.Padding.Right := FRight;
  ControlColumn.Padding.Bottom := FBottom;
end;

procedure TFCheckColumn.Margins(FLeft, FTop, FRight, FBottom: Single);
begin
  ControlColumn.Margins.Left := FLeft;
  ControlColumn.Margins.Top := FTop;
  ControlColumn.Margins.Right := FRight;
  ControlColumn.Margins.Bottom := FBottom;
end;

procedure TFCheckColumn.Opacity(FOpacity: Single);
begin
  ControlColumn.Opacity := FOpacity;
end;

procedure TFCheckColumn.SetTag(FTag: Integer);
begin
  ControlColumn.Tag := FTag;
end;

procedure TFCheckColumn.SetHint(const FText: WideString);
begin
  ControlColumn.ShowHint := True;
  ControlColumn.Hint := string(FText);
end;

procedure TFCheckColumn.HeaderStyledSettings(FStyledSettings: TStyledSettings);
begin
  ControlColumn.HeaderSettings.StyledSettings :=
    TStyledSettings(FStyledSettings);
end;

procedure TFCheckColumn.HeaderFontSetting(const FontName: WideString;
  FontSize: Single; FontColor: TAlphaColor);
begin
  ControlColumn.HeaderSettings.StyledSettings := [];
  ControlColumn.HeaderSettings.TextSettings.Font.Family := string(FontName);
  ControlColumn.HeaderSettings.TextSettings.Font.Size := FontSize;
  ControlColumn.HeaderSettings.TextSettings.FontColor := TAlphaColor(FontColor);
end;

procedure TFCheckColumn.HeaderTextSetting(FWordWrap: Boolean;
  FHorzAlign, FVertAlign: TTextAlign);
begin
  ControlColumn.HeaderSettings.TextSettings.WordWrap := FWordWrap;
  ControlColumn.HeaderSettings.TextSettings.HorzAlign := TTextAlign(FHorzAlign);
  ControlColumn.HeaderSettings.TextSettings.VertAlign := TTextAlign(FVertAlign);
end;

function TFCheckColumn.GetHeader: WideString;
begin
  Result := WideString(ControlColumn.Header);
end;

function TFCheckColumn.GetWidth: Single;
begin
  Result := ControlColumn.Width;
end;

function TFCheckColumn.IsReadOnly: Boolean;
begin
  Result := ControlColumn.ReadOnly;
end;

function TFCheckColumn.IsVisible: Boolean;
begin
  Result := ControlColumn.Visible;
end;

function TFCheckColumn.GetObject: TFmxObject;
begin
  Result := TFmxObject(ControlColumn);
end;

function TFCheckColumn.Handle: TFmxObject;
begin
  Result := TFmxObject(ControlColumn);
end;

// =============================================================================
// FDateTimeColumn
// =============================================================================
procedure TFDateTimeColumn.FCreate(FParent: TFmxObject);
begin
  ControlColumn := TDateTimeColumn.Create(TFmxObject(FParent));
end;

procedure TFDateTimeColumn.Header(const FText: WideString);
begin
  ControlColumn.Header := string(FText);
end;

procedure TFDateTimeColumn.Width(FWidth: Single);
begin
  ControlColumn.Width := FWidth;
end;

procedure TFDateTimeColumn.ReadOnly(FValue: Boolean);
begin
  ControlColumn.ReadOnly := FValue;
end;

procedure TFDateTimeColumn.Visible(FValue: Boolean);
begin
  ControlColumn.Visible := FValue;
end;

procedure TFDateTimeColumn.Enabled(FValue: Boolean);
begin
  ControlColumn.Enabled := FValue;
end;

procedure TFDateTimeColumn.HorzAlign(FAlign: TTextAlign);
begin
  ControlColumn.HorzAlign := TTextAlign(FAlign);
end;

procedure TFDateTimeColumn.Padding(FLeft, FTop, FRight, FBottom: Single);
begin
  ControlColumn.Padding.Left := FLeft;
  ControlColumn.Padding.Top := FTop;
  ControlColumn.Padding.Right := FRight;
  ControlColumn.Padding.Bottom := FBottom;
end;

procedure TFDateTimeColumn.Margins(FLeft, FTop, FRight, FBottom: Single);
begin
  ControlColumn.Margins.Left := FLeft;
  ControlColumn.Margins.Top := FTop;
  ControlColumn.Margins.Right := FRight;
  ControlColumn.Margins.Bottom := FBottom;
end;

procedure TFDateTimeColumn.Opacity(FOpacity: Single);
begin
  ControlColumn.Opacity := FOpacity;
end;

procedure TFDateTimeColumn.SetTag(FTag: Integer);
begin
  ControlColumn.Tag := FTag;
end;

procedure TFDateTimeColumn.SetHint(const FText: WideString);
begin
  ControlColumn.ShowHint := True;
  ControlColumn.Hint := string(FText);
end;

procedure TFDateTimeColumn.HeaderStyledSettings(FStyledSettings
  : TStyledSettings);
begin
  ControlColumn.HeaderSettings.StyledSettings :=
    TStyledSettings(FStyledSettings);
end;

procedure TFDateTimeColumn.HeaderFontSetting(const FontName: WideString;
  FontSize: Single; FontColor: TAlphaColor);
begin
  ControlColumn.HeaderSettings.StyledSettings := [];
  ControlColumn.HeaderSettings.TextSettings.Font.Family := string(FontName);
  ControlColumn.HeaderSettings.TextSettings.Font.Size := FontSize;
  ControlColumn.HeaderSettings.TextSettings.FontColor := TAlphaColor(FontColor);
end;

procedure TFDateTimeColumn.HeaderTextSetting(FWordWrap: Boolean;
  FHorzAlign, FVertAlign: TTextAlign);
begin
  ControlColumn.HeaderSettings.TextSettings.WordWrap := FWordWrap;
  ControlColumn.HeaderSettings.TextSettings.HorzAlign := TTextAlign(FHorzAlign);
  ControlColumn.HeaderSettings.TextSettings.VertAlign := TTextAlign(FVertAlign);
end;

function TFDateTimeColumn.GetHeader: WideString;
begin
  Result := WideString(ControlColumn.Header);
end;

function TFDateTimeColumn.GetWidth: Single;
begin
  Result := ControlColumn.Width;
end;

function TFDateTimeColumn.IsReadOnly: Boolean;
begin
  Result := ControlColumn.ReadOnly;
end;

function TFDateTimeColumn.IsVisible: Boolean;
begin
  Result := ControlColumn.Visible;
end;

function TFDateTimeColumn.GetObject: TFmxObject;
begin
  Result := TFmxObject(ControlColumn);
end;

function TFDateTimeColumn.Handle: TFmxObject;
begin
  Result := TFmxObject(ControlColumn);
end;

procedure TFDateTimeColumn.Format(const FText: WideString);
begin
  ControlColumn.Format := string(FText);
end;

procedure TFDateTimeColumn.ShowClearButton(FValue: Boolean);
begin
  ControlColumn.ShowClearButton := FValue;
end;

function TFDateTimeColumn.GetFormat: WideString;
begin
  Result := WideString(ControlColumn.Format);
end;

function TFDateTimeColumn.GetShowClearButton: Boolean;
begin
  Result := ControlColumn.ShowClearButton;
end;

// =============================================================================
// FTimeColumn
// =============================================================================
procedure TFTimeColumn.FCreate(FParent: TFmxObject);
begin
  ControlColumn := TTimeColumn.Create(TFmxObject(FParent));
end;

procedure TFTimeColumn.Header(const FText: WideString);
begin
  ControlColumn.Header := string(FText);
end;

procedure TFTimeColumn.Width(FWidth: Single);
begin
  ControlColumn.Width := FWidth;
end;

procedure TFTimeColumn.ReadOnly(FValue: Boolean);
begin
  ControlColumn.ReadOnly := FValue;
end;

procedure TFTimeColumn.Visible(FValue: Boolean);
begin
  ControlColumn.Visible := FValue;
end;

procedure TFTimeColumn.Enabled(FValue: Boolean);
begin
  ControlColumn.Enabled := FValue;
end;

procedure TFTimeColumn.HorzAlign(FAlign: TTextAlign);
begin
  ControlColumn.HorzAlign := TTextAlign(FAlign);
end;

procedure TFTimeColumn.Padding(FLeft, FTop, FRight, FBottom: Single);
begin
  ControlColumn.Padding.Left := FLeft;
  ControlColumn.Padding.Top := FTop;
  ControlColumn.Padding.Right := FRight;
  ControlColumn.Padding.Bottom := FBottom;
end;

procedure TFTimeColumn.Margins(FLeft, FTop, FRight, FBottom: Single);
begin
  ControlColumn.Margins.Left := FLeft;
  ControlColumn.Margins.Top := FTop;
  ControlColumn.Margins.Right := FRight;
  ControlColumn.Margins.Bottom := FBottom;
end;

procedure TFTimeColumn.Opacity(FOpacity: Single);
begin
  ControlColumn.Opacity := FOpacity;
end;

procedure TFTimeColumn.SetTag(FTag: Integer);
begin
  ControlColumn.Tag := FTag;
end;

procedure TFTimeColumn.SetHint(const FText: WideString);
begin
  ControlColumn.ShowHint := True;
  ControlColumn.Hint := string(FText);
end;

procedure TFTimeColumn.HeaderStyledSettings(FStyledSettings: TStyledSettings);
begin
  ControlColumn.HeaderSettings.StyledSettings :=
    TStyledSettings(FStyledSettings);
end;

procedure TFTimeColumn.HeaderFontSetting(const FontName: WideString;
  FontSize: Single; FontColor: TAlphaColor);
begin
  ControlColumn.HeaderSettings.StyledSettings := [];
  ControlColumn.HeaderSettings.TextSettings.Font.Family := string(FontName);
  ControlColumn.HeaderSettings.TextSettings.Font.Size := FontSize;
  ControlColumn.HeaderSettings.TextSettings.FontColor := TAlphaColor(FontColor);
end;

procedure TFTimeColumn.HeaderTextSetting(FWordWrap: Boolean;
  FHorzAlign, FVertAlign: TTextAlign);
begin
  ControlColumn.HeaderSettings.TextSettings.WordWrap := FWordWrap;
  ControlColumn.HeaderSettings.TextSettings.HorzAlign := TTextAlign(FHorzAlign);
  ControlColumn.HeaderSettings.TextSettings.VertAlign := TTextAlign(FVertAlign);
end;

function TFTimeColumn.GetHeader: WideString;
begin
  Result := WideString(ControlColumn.Header);
end;

function TFTimeColumn.GetWidth: Single;
begin
  Result := ControlColumn.Width;
end;

function TFTimeColumn.IsReadOnly: Boolean;
begin
  Result := ControlColumn.ReadOnly;
end;

function TFTimeColumn.IsVisible: Boolean;
begin
  Result := ControlColumn.Visible;
end;

function TFTimeColumn.GetObject: TFmxObject;
begin
  Result := TFmxObject(ControlColumn);
end;

function TFTimeColumn.Handle: TFmxObject;
begin
  Result := TFmxObject(ControlColumn);
end;

procedure TFTimeColumn.Format(const FText: WideString);
begin
  ControlColumn.Format := string(FText);
end;

procedure TFTimeColumn.ShowClearButton(FValue: Boolean);
begin
  ControlColumn.ShowClearButton := FValue;
end;

function TFTimeColumn.GetFormat: WideString;
begin
  Result := WideString(ControlColumn.Format);
end;

function TFTimeColumn.GetShowClearButton: Boolean;
begin
  Result := ControlColumn.ShowClearButton;
end;

// =============================================================================
// FPopupColumn
// =============================================================================
procedure TFPopupColumn.FCreate(FParent: TFmxObject);
begin
  ControlColumn := TPopupColumn.Create(TFmxObject(FParent));
end;

procedure TFPopupColumn.Header(const FText: WideString);
begin
  ControlColumn.Header := string(FText);
end;

procedure TFPopupColumn.Width(FWidth: Single);
begin
  ControlColumn.Width := FWidth;
end;

procedure TFPopupColumn.ReadOnly(FValue: Boolean);
begin
  ControlColumn.ReadOnly := FValue;
end;

procedure TFPopupColumn.Visible(FValue: Boolean);
begin
  ControlColumn.Visible := FValue;
end;

procedure TFPopupColumn.Enabled(FValue: Boolean);
begin
  ControlColumn.Enabled := FValue;
end;

procedure TFPopupColumn.HorzAlign(FAlign: TTextAlign);
begin
  ControlColumn.HorzAlign := TTextAlign(FAlign);
end;

procedure TFPopupColumn.Padding(FLeft, FTop, FRight, FBottom: Single);
begin
  ControlColumn.Padding.Left := FLeft;
  ControlColumn.Padding.Top := FTop;
  ControlColumn.Padding.Right := FRight;
  ControlColumn.Padding.Bottom := FBottom;
end;

procedure TFPopupColumn.Margins(FLeft, FTop, FRight, FBottom: Single);
begin
  ControlColumn.Margins.Left := FLeft;
  ControlColumn.Margins.Top := FTop;
  ControlColumn.Margins.Right := FRight;
  ControlColumn.Margins.Bottom := FBottom;
end;

procedure TFPopupColumn.Opacity(FOpacity: Single);
begin
  ControlColumn.Opacity := FOpacity;
end;

procedure TFPopupColumn.SetTag(FTag: Integer);
begin
  ControlColumn.Tag := FTag;
end;

procedure TFPopupColumn.SetHint(const FText: WideString);
begin
  ControlColumn.ShowHint := True;
  ControlColumn.Hint := string(FText);
end;

procedure TFPopupColumn.HeaderStyledSettings(FStyledSettings: TStyledSettings);
begin
  ControlColumn.HeaderSettings.StyledSettings :=
    TStyledSettings(FStyledSettings);
end;

procedure TFPopupColumn.HeaderFontSetting(const FontName: WideString;
  FontSize: Single; FontColor: TAlphaColor);
begin
  ControlColumn.HeaderSettings.StyledSettings := [];
  ControlColumn.HeaderSettings.TextSettings.Font.Family := string(FontName);
  ControlColumn.HeaderSettings.TextSettings.Font.Size := FontSize;
  ControlColumn.HeaderSettings.TextSettings.FontColor := TAlphaColor(FontColor);
end;

procedure TFPopupColumn.HeaderTextSetting(FWordWrap: Boolean;
  FHorzAlign, FVertAlign: TTextAlign);
begin
  ControlColumn.HeaderSettings.TextSettings.WordWrap := FWordWrap;
  ControlColumn.HeaderSettings.TextSettings.HorzAlign := TTextAlign(FHorzAlign);
  ControlColumn.HeaderSettings.TextSettings.VertAlign := TTextAlign(FVertAlign);
end;

function TFPopupColumn.GetHeader: WideString;
begin
  Result := WideString(ControlColumn.Header);
end;

function TFPopupColumn.GetWidth: Single;
begin
  Result := ControlColumn.Width;
end;

function TFPopupColumn.IsReadOnly: Boolean;
begin
  Result := ControlColumn.ReadOnly;
end;

function TFPopupColumn.IsVisible: Boolean;
begin
  Result := ControlColumn.Visible;
end;

function TFPopupColumn.GetObject: TFmxObject;
begin
  Result := TFmxObject(ControlColumn);
end;

function TFPopupColumn.Handle: TFmxObject;
begin
  Result := TFmxObject(ControlColumn);
end;

procedure TFPopupColumn.ItemsClear;
begin
  ControlColumn.Items.Clear;
end;

procedure TFPopupColumn.ItemsAdd(const FText: WideString);
begin
  ControlColumn.Items.Add(string(FText));
end;

procedure TFPopupColumn.ItemsSet(Index: Integer; const FText: WideString);
begin
  ControlColumn.Items[Index] := string(FText);
end;

function TFPopupColumn.ItemsCount: Integer;
begin
  Result := ControlColumn.Items.Count;
end;

function TFPopupColumn.ItemsGet(Index: Integer): WideString;
begin
  Result := WideString(ControlColumn.Items[Index]);
end;

// =============================================================================
// FImageColumn
// =============================================================================
procedure TFImageColumn.FCreate(FParent: TFmxObject);
begin
  ControlColumn := TImageColumn.Create(TFmxObject(FParent));
end;

procedure TFImageColumn.Header(const FText: WideString);
begin
  ControlColumn.Header := string(FText);
end;

procedure TFImageColumn.Width(FWidth: Single);
begin
  ControlColumn.Width := FWidth;
end;

procedure TFImageColumn.ReadOnly(FValue: Boolean);
begin
  ControlColumn.ReadOnly := FValue;
end;

procedure TFImageColumn.Visible(FValue: Boolean);
begin
  ControlColumn.Visible := FValue;
end;

procedure TFImageColumn.Enabled(FValue: Boolean);
begin
  ControlColumn.Enabled := FValue;
end;

procedure TFImageColumn.HorzAlign(FAlign: TTextAlign);
begin
  ControlColumn.HorzAlign := TTextAlign(FAlign);
end;

procedure TFImageColumn.Padding(FLeft, FTop, FRight, FBottom: Single);
begin
  ControlColumn.Padding.Left := FLeft;
  ControlColumn.Padding.Top := FTop;
  ControlColumn.Padding.Right := FRight;
  ControlColumn.Padding.Bottom := FBottom;
end;

procedure TFImageColumn.Margins(FLeft, FTop, FRight, FBottom: Single);
begin
  ControlColumn.Margins.Left := FLeft;
  ControlColumn.Margins.Top := FTop;
  ControlColumn.Margins.Right := FRight;
  ControlColumn.Margins.Bottom := FBottom;
end;

procedure TFImageColumn.Opacity(FOpacity: Single);
begin
  ControlColumn.Opacity := FOpacity;
end;

procedure TFImageColumn.SetTag(FTag: Integer);
begin
  ControlColumn.Tag := FTag;
end;

procedure TFImageColumn.SetHint(const FText: WideString);
begin
  ControlColumn.ShowHint := True;
  ControlColumn.Hint := string(FText);
end;

procedure TFImageColumn.HeaderStyledSettings(FStyledSettings: TStyledSettings);
begin
  ControlColumn.HeaderSettings.StyledSettings :=
    TStyledSettings(FStyledSettings);
end;

procedure TFImageColumn.HeaderFontSetting(const FontName: WideString;
  FontSize: Single; FontColor: TAlphaColor);
begin
  ControlColumn.HeaderSettings.StyledSettings := [];
  ControlColumn.HeaderSettings.TextSettings.Font.Family := string(FontName);
  ControlColumn.HeaderSettings.TextSettings.Font.Size := FontSize;
  ControlColumn.HeaderSettings.TextSettings.FontColor := TAlphaColor(FontColor);
end;

procedure TFImageColumn.HeaderTextSetting(FWordWrap: Boolean;
  FHorzAlign, FVertAlign: TTextAlign);
begin
  ControlColumn.HeaderSettings.TextSettings.WordWrap := FWordWrap;
  ControlColumn.HeaderSettings.TextSettings.HorzAlign := TTextAlign(FHorzAlign);
  ControlColumn.HeaderSettings.TextSettings.VertAlign := TTextAlign(FVertAlign);
end;

function TFImageColumn.GetHeader: WideString;
begin
  Result := WideString(ControlColumn.Header);
end;

function TFImageColumn.GetWidth: Single;
begin
  Result := ControlColumn.Width;
end;

function TFImageColumn.IsReadOnly: Boolean;
begin
  Result := ControlColumn.ReadOnly;
end;

function TFImageColumn.IsVisible: Boolean;
begin
  Result := ControlColumn.Visible;
end;

function TFImageColumn.GetObject: TFmxObject;
begin
  Result := TFmxObject(ControlColumn);
end;

function TFImageColumn.Handle: TFmxObject;
begin
  Result := TFmxObject(ControlColumn);
end;

procedure TFImageColumn.PreviewSize(FWidth, FHeight: Integer);
begin
  ControlColumn.PreviewSize := TSize.Create(FWidth, FHeight);
end;

function TFImageColumn.GetPreviewWidth: Integer;
begin
  Result := ControlColumn.PreviewSize.Width;
end;

function TFImageColumn.GetPreviewHeight: Integer;
begin
  Result := ControlColumn.PreviewSize.Height;
end;

// =============================================================================
// FCurrencyColumn
// =============================================================================
procedure TFCurrencyColumn.FCreate(FParent: TFmxObject);
begin
  ControlColumn := TCurrencyColumn.Create(TFmxObject(FParent));
end;

procedure TFCurrencyColumn.Header(const FText: WideString);
begin
  ControlColumn.Header := string(FText);
end;

procedure TFCurrencyColumn.Width(FWidth: Single);
begin
  ControlColumn.Width := FWidth;
end;

procedure TFCurrencyColumn.ReadOnly(FValue: Boolean);
begin
  ControlColumn.ReadOnly := FValue;
end;

procedure TFCurrencyColumn.Visible(FValue: Boolean);
begin
  ControlColumn.Visible := FValue;
end;

procedure TFCurrencyColumn.Enabled(FValue: Boolean);
begin
  ControlColumn.Enabled := FValue;
end;

procedure TFCurrencyColumn.HorzAlign(FAlign: TTextAlign);
begin
  ControlColumn.HorzAlign := TTextAlign(FAlign);
end;

procedure TFCurrencyColumn.Padding(FLeft, FTop, FRight, FBottom: Single);
begin
  ControlColumn.Padding.Left := FLeft;
  ControlColumn.Padding.Top := FTop;
  ControlColumn.Padding.Right := FRight;
  ControlColumn.Padding.Bottom := FBottom;
end;

procedure TFCurrencyColumn.Margins(FLeft, FTop, FRight, FBottom: Single);
begin
  ControlColumn.Margins.Left := FLeft;
  ControlColumn.Margins.Top := FTop;
  ControlColumn.Margins.Right := FRight;
  ControlColumn.Margins.Bottom := FBottom;
end;

procedure TFCurrencyColumn.Opacity(FOpacity: Single);
begin
  ControlColumn.Opacity := FOpacity;
end;

procedure TFCurrencyColumn.SetTag(FTag: Integer);
begin
  ControlColumn.Tag := FTag;
end;

procedure TFCurrencyColumn.SetHint(const FText: WideString);
begin
  ControlColumn.ShowHint := True;
  ControlColumn.Hint := string(FText);
end;

procedure TFCurrencyColumn.HeaderStyledSettings(FStyledSettings
  : TStyledSettings);
begin
  ControlColumn.HeaderSettings.StyledSettings :=
    TStyledSettings(FStyledSettings);
end;

procedure TFCurrencyColumn.HeaderFontSetting(const FontName: WideString;
  FontSize: Single; FontColor: TAlphaColor);
begin
  ControlColumn.HeaderSettings.StyledSettings := [];
  ControlColumn.HeaderSettings.TextSettings.Font.Family := string(FontName);
  ControlColumn.HeaderSettings.TextSettings.Font.Size := FontSize;
  ControlColumn.HeaderSettings.TextSettings.FontColor := TAlphaColor(FontColor);
end;

procedure TFCurrencyColumn.HeaderTextSetting(FWordWrap: Boolean;
  FHorzAlign, FVertAlign: TTextAlign);
begin
  ControlColumn.HeaderSettings.TextSettings.WordWrap := FWordWrap;
  ControlColumn.HeaderSettings.TextSettings.HorzAlign := TTextAlign(FHorzAlign);
  ControlColumn.HeaderSettings.TextSettings.VertAlign := TTextAlign(FVertAlign);
end;

function TFCurrencyColumn.GetHeader: WideString;
begin
  Result := WideString(ControlColumn.Header);
end;

function TFCurrencyColumn.GetWidth: Single;
begin
  Result := ControlColumn.Width;
end;

function TFCurrencyColumn.IsReadOnly: Boolean;
begin
  Result := ControlColumn.ReadOnly;
end;

function TFCurrencyColumn.IsVisible: Boolean;
begin
  Result := ControlColumn.Visible;
end;

function TFCurrencyColumn.GetObject: TFmxObject;
begin
  Result := TFmxObject(ControlColumn);
end;

function TFCurrencyColumn.Handle: TFmxObject;
begin
  Result := TFmxObject(ControlColumn);
end;

procedure TFCurrencyColumn.DecimalDigits(FValue: Integer);
begin
  ControlColumn.DecimalDigits := FValue;
end;

procedure TFCurrencyColumn.ShowThousandSeparator(FValue: Boolean);
begin
  ControlColumn.ShowThousandSeparator := FValue;
end;

function TFCurrencyColumn.GetDecimalDigits: Integer;
begin
  Result := ControlColumn.DecimalDigits;
end;

function TFCurrencyColumn.GetShowThousandSeparator: Boolean;
begin
  Result := ControlColumn.ShowThousandSeparator;
end;

// =============================================================================
// FFloatColumn
// =============================================================================
procedure TFFloatColumn.FCreate(FParent: TFmxObject);
begin
  ControlColumn := TFloatColumn.Create(TFmxObject(FParent));
end;

procedure TFFloatColumn.Header(const FText: WideString);
begin
  ControlColumn.Header := string(FText);
end;

procedure TFFloatColumn.Width(FWidth: Single);
begin
  ControlColumn.Width := FWidth;
end;

procedure TFFloatColumn.ReadOnly(FValue: Boolean);
begin
  ControlColumn.ReadOnly := FValue;
end;

procedure TFFloatColumn.Visible(FValue: Boolean);
begin
  ControlColumn.Visible := FValue;
end;

procedure TFFloatColumn.Enabled(FValue: Boolean);
begin
  ControlColumn.Enabled := FValue;
end;

procedure TFFloatColumn.HorzAlign(FAlign: TTextAlign);
begin
  ControlColumn.HorzAlign := TTextAlign(FAlign);
end;

procedure TFFloatColumn.Padding(FLeft, FTop, FRight, FBottom: Single);
begin
  ControlColumn.Padding.Left := FLeft;
  ControlColumn.Padding.Top := FTop;
  ControlColumn.Padding.Right := FRight;
  ControlColumn.Padding.Bottom := FBottom;
end;

procedure TFFloatColumn.Margins(FLeft, FTop, FRight, FBottom: Single);
begin
  ControlColumn.Margins.Left := FLeft;
  ControlColumn.Margins.Top := FTop;
  ControlColumn.Margins.Right := FRight;
  ControlColumn.Margins.Bottom := FBottom;
end;

procedure TFFloatColumn.Opacity(FOpacity: Single);
begin
  ControlColumn.Opacity := FOpacity;
end;

procedure TFFloatColumn.SetTag(FTag: Integer);
begin
  ControlColumn.Tag := FTag;
end;

procedure TFFloatColumn.SetHint(const FText: WideString);
begin
  ControlColumn.ShowHint := True;
  ControlColumn.Hint := string(FText);
end;

procedure TFFloatColumn.HeaderStyledSettings(FStyledSettings: TStyledSettings);
begin
  ControlColumn.HeaderSettings.StyledSettings :=
    TStyledSettings(FStyledSettings);
end;

procedure TFFloatColumn.HeaderFontSetting(const FontName: WideString;
  FontSize: Single; FontColor: TAlphaColor);
begin
  ControlColumn.HeaderSettings.StyledSettings := [];
  ControlColumn.HeaderSettings.TextSettings.Font.Family := string(FontName);
  ControlColumn.HeaderSettings.TextSettings.Font.Size := FontSize;
  ControlColumn.HeaderSettings.TextSettings.FontColor := TAlphaColor(FontColor);
end;

procedure TFFloatColumn.HeaderTextSetting(FWordWrap: Boolean;
  FHorzAlign, FVertAlign: TTextAlign);
begin
  ControlColumn.HeaderSettings.TextSettings.WordWrap := FWordWrap;
  ControlColumn.HeaderSettings.TextSettings.HorzAlign := TTextAlign(FHorzAlign);
  ControlColumn.HeaderSettings.TextSettings.VertAlign := TTextAlign(FVertAlign);
end;

function TFFloatColumn.GetHeader: WideString;
begin
  Result := WideString(ControlColumn.Header);
end;

function TFFloatColumn.GetWidth: Single;
begin
  Result := ControlColumn.Width;
end;

function TFFloatColumn.IsReadOnly: Boolean;
begin
  Result := ControlColumn.ReadOnly;
end;

function TFFloatColumn.IsVisible: Boolean;
begin
  Result := ControlColumn.Visible;
end;

function TFFloatColumn.GetObject: TFmxObject;
begin
  Result := TFmxObject(ControlColumn);
end;

function TFFloatColumn.Handle: TFmxObject;
begin
  Result := TFmxObject(ControlColumn);
end;

procedure TFFloatColumn.DecimalDigits(FValue: Integer);
begin
  ControlColumn.DecimalDigits := FValue;
end;

procedure TFFloatColumn.ShowThousandSeparator(FValue: Boolean);
begin
  ControlColumn.ShowThousandSeparator := FValue;
end;

function TFFloatColumn.GetDecimalDigits: Integer;
begin
  Result := ControlColumn.DecimalDigits;
end;

function TFFloatColumn.GetShowThousandSeparator: Boolean;
begin
  Result := ControlColumn.ShowThousandSeparator;
end;

// =============================================================================
// FIntegerColumn
// =============================================================================
procedure TFIntegerColumn.FCreate(FParent: TFmxObject);
begin
  ControlColumn := TIntegerColumn.Create(TFmxObject(FParent));
end;

procedure TFIntegerColumn.Header(const FText: WideString);
begin
  ControlColumn.Header := string(FText);
end;

procedure TFIntegerColumn.Width(FWidth: Single);
begin
  ControlColumn.Width := FWidth;
end;

procedure TFIntegerColumn.ReadOnly(FValue: Boolean);
begin
  ControlColumn.ReadOnly := FValue;
end;

procedure TFIntegerColumn.Visible(FValue: Boolean);
begin
  ControlColumn.Visible := FValue;
end;

procedure TFIntegerColumn.Enabled(FValue: Boolean);
begin
  ControlColumn.Enabled := FValue;
end;

procedure TFIntegerColumn.HorzAlign(FAlign: TTextAlign);
begin
  ControlColumn.HorzAlign := TTextAlign(FAlign);
end;

procedure TFIntegerColumn.Padding(FLeft, FTop, FRight, FBottom: Single);
begin
  ControlColumn.Padding.Left := FLeft;
  ControlColumn.Padding.Top := FTop;
  ControlColumn.Padding.Right := FRight;
  ControlColumn.Padding.Bottom := FBottom;
end;

procedure TFIntegerColumn.Margins(FLeft, FTop, FRight, FBottom: Single);
begin
  ControlColumn.Margins.Left := FLeft;
  ControlColumn.Margins.Top := FTop;
  ControlColumn.Margins.Right := FRight;
  ControlColumn.Margins.Bottom := FBottom;
end;

procedure TFIntegerColumn.Opacity(FOpacity: Single);
begin
  ControlColumn.Opacity := FOpacity;
end;

procedure TFIntegerColumn.SetTag(FTag: Integer);
begin
  ControlColumn.Tag := FTag;
end;

procedure TFIntegerColumn.SetHint(const FText: WideString);
begin
  ControlColumn.ShowHint := True;
  ControlColumn.Hint := string(FText);
end;

procedure TFIntegerColumn.HeaderStyledSettings(FStyledSettings
  : TStyledSettings);
begin
  ControlColumn.HeaderSettings.StyledSettings :=
    TStyledSettings(FStyledSettings);
end;

procedure TFIntegerColumn.HeaderFontSetting(const FontName: WideString;
  FontSize: Single; FontColor: TAlphaColor);
begin
  ControlColumn.HeaderSettings.StyledSettings := [];
  ControlColumn.HeaderSettings.TextSettings.Font.Family := string(FontName);
  ControlColumn.HeaderSettings.TextSettings.Font.Size := FontSize;
  ControlColumn.HeaderSettings.TextSettings.FontColor := TAlphaColor(FontColor);
end;

procedure TFIntegerColumn.HeaderTextSetting(FWordWrap: Boolean;
  FHorzAlign, FVertAlign: TTextAlign);
begin
  ControlColumn.HeaderSettings.TextSettings.WordWrap := FWordWrap;
  ControlColumn.HeaderSettings.TextSettings.HorzAlign := TTextAlign(FHorzAlign);
  ControlColumn.HeaderSettings.TextSettings.VertAlign := TTextAlign(FVertAlign);
end;

function TFIntegerColumn.GetHeader: WideString;
begin
  Result := WideString(ControlColumn.Header);
end;

function TFIntegerColumn.GetWidth: Single;
begin
  Result := ControlColumn.Width;
end;

function TFIntegerColumn.IsReadOnly: Boolean;
begin
  Result := ControlColumn.ReadOnly;
end;

function TFIntegerColumn.IsVisible: Boolean;
begin
  Result := ControlColumn.Visible;
end;

function TFIntegerColumn.GetObject: TFmxObject;
begin
  Result := TFmxObject(ControlColumn);
end;

function TFIntegerColumn.Handle: TFmxObject;
begin
  Result := TFmxObject(ControlColumn);
end;

procedure TFIntegerColumn.DecimalDigits(FValue: Integer);
begin
  ControlColumn.DecimalDigits := FValue;
end;

procedure TFIntegerColumn.ShowThousandSeparator(FValue: Boolean);
begin
  ControlColumn.ShowThousandSeparator := FValue;
end;

function TFIntegerColumn.GetDecimalDigits: Integer;
begin
  Result := ControlColumn.DecimalDigits;
end;

function TFIntegerColumn.GetShowThousandSeparator: Boolean;
begin
  Result := ControlColumn.ShowThousandSeparator;
end;

// =============================================================================
// FGlyphColumn
// =============================================================================
procedure TFGlyphColumn.FCreate(FParent: TFmxObject);
begin
  ControlColumn := TGlyphColumn.Create(TFmxObject(FParent));
  if Assigned(FOnGetImageIndex) then
    ControlColumn.OnGetImageIndex := GridGetImageIndex;
end;

procedure TFGlyphColumn.Header(const FText: WideString);
begin
  ControlColumn.Header := string(FText);
end;

procedure TFGlyphColumn.Width(FWidth: Single);
begin
  ControlColumn.Width := FWidth;
end;

procedure TFGlyphColumn.ReadOnly(FValue: Boolean);
begin
  ControlColumn.ReadOnly := FValue;
end;

procedure TFGlyphColumn.Visible(FValue: Boolean);
begin
  ControlColumn.Visible := FValue;
end;

procedure TFGlyphColumn.Enabled(FValue: Boolean);
begin
  ControlColumn.Enabled := FValue;
end;

procedure TFGlyphColumn.HorzAlign(FAlign: TTextAlign);
begin
  ControlColumn.HorzAlign := TTextAlign(FAlign);
end;

procedure TFGlyphColumn.Padding(FLeft, FTop, FRight, FBottom: Single);
begin
  ControlColumn.Padding.Left := FLeft;
  ControlColumn.Padding.Top := FTop;
  ControlColumn.Padding.Right := FRight;
  ControlColumn.Padding.Bottom := FBottom;
end;

procedure TFGlyphColumn.Margins(FLeft, FTop, FRight, FBottom: Single);
begin
  ControlColumn.Margins.Left := FLeft;
  ControlColumn.Margins.Top := FTop;
  ControlColumn.Margins.Right := FRight;
  ControlColumn.Margins.Bottom := FBottom;
end;

procedure TFGlyphColumn.Opacity(FOpacity: Single);
begin
  ControlColumn.Opacity := FOpacity;
end;

procedure TFGlyphColumn.SetTag(FTag: Integer);
begin
  ControlColumn.Tag := FTag;
end;

procedure TFGlyphColumn.SetHint(const FText: WideString);
begin
  ControlColumn.ShowHint := True;
  ControlColumn.Hint := string(FText);
end;

procedure TFGlyphColumn.HeaderStyledSettings(FStyledSettings: TStyledSettings);
begin
  ControlColumn.HeaderSettings.StyledSettings :=
    TStyledSettings(FStyledSettings);
end;

procedure TFGlyphColumn.HeaderFontSetting(const FontName: WideString;
  FontSize: Single; FontColor: TAlphaColor);
begin
  ControlColumn.HeaderSettings.StyledSettings := [];
  ControlColumn.HeaderSettings.TextSettings.Font.Family := string(FontName);
  ControlColumn.HeaderSettings.TextSettings.Font.Size := FontSize;
  ControlColumn.HeaderSettings.TextSettings.FontColor := TAlphaColor(FontColor);
end;

procedure TFGlyphColumn.HeaderTextSetting(FWordWrap: Boolean;
  FHorzAlign, FVertAlign: TTextAlign);
begin
  ControlColumn.HeaderSettings.TextSettings.WordWrap := FWordWrap;
  ControlColumn.HeaderSettings.TextSettings.HorzAlign := TTextAlign(FHorzAlign);
  ControlColumn.HeaderSettings.TextSettings.VertAlign := TTextAlign(FVertAlign);
end;

function TFGlyphColumn.GetHeader: WideString;
begin
  Result := WideString(ControlColumn.Header);
end;

function TFGlyphColumn.GetWidth: Single;
begin
  Result := ControlColumn.Width;
end;

function TFGlyphColumn.IsReadOnly: Boolean;
begin
  Result := ControlColumn.ReadOnly;
end;

function TFGlyphColumn.IsVisible: Boolean;
begin
  Result := ControlColumn.Visible;
end;

function TFGlyphColumn.GetObject: TFmxObject;
begin
  Result := TFmxObject(ControlColumn);
end;

function TFGlyphColumn.Handle: TFmxObject;
begin
  Result := TFmxObject(ControlColumn);
end;

procedure TFGlyphColumn.Stretch(FValue: Boolean);
begin
  ControlColumn.Stretch := FValue;
end;

function TFGlyphColumn.GetStretch: Boolean;
begin
  Result := ControlColumn.Stretch;
end;

procedure TFGlyphColumn.OnGetImageIndex(Event: TGridGetImageIndexEvent);
begin
  FOnGetImageIndex := Event;
  if Assigned(ControlColumn) then
    if Assigned(FOnGetImageIndex) then
      ControlColumn.OnGetImageIndex := GridGetImageIndex
    else
      ControlColumn.OnGetImageIndex := nil;
end;

procedure TFGlyphColumn.GridGetImageIndex(Column: TColumn; const Value: TValue;
  var ImageIndex: TImageIndex);
var
  V: Variant;
  LImageIndex: Integer;
begin
  if not Assigned(FOnGetImageIndex) then
    Exit;

  if Value.IsEmpty then
    V := Unassigned
  else
    V := Value.AsVariant;

  LImageIndex := ImageIndex;
  FOnGetImageIndex(TFmxObject(Column), V, LImageIndex);
  ImageIndex := LImageIndex;
end;

// =============================================================================
// FGridCanvas
// =============================================================================
procedure TFGridCanvas.Attach(ACanvas: TCanvas);
begin
  FCanvas := ACanvas;
end;

procedure TFGridCanvas.FillRect(ALeft, ATop, ARight, ABottom: Single;
  AColor: TAlphaColor; AOpacity: Single);
var
  CanvasState: TCanvasSaveState;
begin
  if FCanvas = nil then
    Exit;

  CanvasState := FCanvas.SaveState;
  try
    FCanvas.Fill.Kind := TBrushKind.Solid;
    FCanvas.Fill.Color := AColor;
    FCanvas.FillRect(RectF(ALeft, ATop, ARight, ABottom), AOpacity);
  finally
    FCanvas.RestoreState(CanvasState);
  end;
end;

procedure TFGridCanvas.FillEllipse(ALeft, ATop, ARight, ABottom: Single;
  AColor: TAlphaColor; AOpacity: Single);
var
  CanvasState: TCanvasSaveState;
begin
  if FCanvas = nil then
    Exit;

  CanvasState := FCanvas.SaveState;
  try
    FCanvas.Fill.Kind := TBrushKind.Solid;
    FCanvas.Fill.Color := AColor;
    FCanvas.FillEllipse(RectF(ALeft, ATop, ARight, ABottom), AOpacity);
  finally
    FCanvas.RestoreState(CanvasState);
  end;
end;

procedure TFGridCanvas.DrawEllipse(ALeft, ATop, ARight, ABottom: Single;
  AColor: TAlphaColor; AStrokeWidth, AOpacity: Single);
var
  CanvasState: TCanvasSaveState;
begin
  if FCanvas = nil then
    Exit;

  CanvasState := FCanvas.SaveState;
  try
    FCanvas.Stroke.Kind := TBrushKind.Solid;
    FCanvas.Stroke.Color := AColor;
    FCanvas.Stroke.Thickness := AStrokeWidth;
    FCanvas.DrawEllipse(RectF(ALeft, ATop, ARight, ABottom), AOpacity);
  finally
    FCanvas.RestoreState(CanvasState);
  end;
end;

procedure TFGridCanvas.DrawLine(X1, Y1, X2, Y2: Single; AColor: TAlphaColor;
  AStrokeWidth, AOpacity: Single);
var
  CanvasState: TCanvasSaveState;
begin
  if FCanvas = nil then
    Exit;

  CanvasState := FCanvas.SaveState;
  try
    FCanvas.Stroke.Kind := TBrushKind.Solid;
    FCanvas.Stroke.Color := AColor;
    FCanvas.Stroke.Thickness := AStrokeWidth;
    FCanvas.DrawLine(PointF(X1, Y1), PointF(X2, Y2), AOpacity);
  finally
    FCanvas.RestoreState(CanvasState);
  end;
end;

procedure TFGridCanvas.FillText(ALeft, ATop, ARight, ABottom: Single;
  const AText, AFontName: WideString; AFontSize: Single; AColor: TAlphaColor;
  AHorzAlign, AVertAlign: TTextAlign; AWordWrap: Boolean; AOpacity: Single);
var
  CanvasState: TCanvasSaveState;
begin
  if FCanvas = nil then
    Exit;

  CanvasState := FCanvas.SaveState;
  try
    FCanvas.Fill.Kind := TBrushKind.Solid;
    FCanvas.Fill.Color := AColor;
    FCanvas.Font.Family := string(AFontName);
    FCanvas.Font.Size := AFontSize;
    FCanvas.Font.Style := [];
    FCanvas.FillText(RectF(ALeft, ATop, ARight, ABottom), string(AText),
      AWordWrap, AOpacity, [], AHorzAlign, AVertAlign);
  finally
    FCanvas.RestoreState(CanvasState);
  end;
end;

// =============================================================================
// FGrid
// =============================================================================
function GridCellKey(ACol, ARow: Integer): Int64;
begin
  Result := Int64((UInt64(Cardinal(ACol)) shl 32) or UInt64(Cardinal(ARow)));
end;

destructor TFGrid.Destroy;
begin
  FreeAndNil(FCellBitmaps);
  inherited;
end;

procedure TFGrid.FCreate(FParent: TFmxObject);
begin
  FDrawCanvasObject := TFGridCanvas.Create;
  FDrawCanvas := FDrawCanvasObject;

  ControlGrid := TGrid.Create(nil);

  if FCellBitmaps = nil then
    FCellBitmaps := TObjectDictionary<Int64, TBitmap>.Create([doOwnsValues]);

  // Keep the internal callback installed even when no external OnGetValue
  // handler is assigned. It also supplies bitmap objects stored by SetBitmapCell.
  ControlGrid.OnGetValue := GridGetValue;

  ControlGrid.Parent := TFmxObject(FParent);

  if Assigned(FOnSetValue) then
    ControlGrid.OnSetValue := GridSetValue;

  if Assigned(FOnDrawColumnBackground) then
    ControlGrid.OnDrawColumnBackground := GridDrawColumnBackground;
  if Assigned(FOnDrawColumnCell) then
    ControlGrid.OnDrawColumnCell := GridDrawColumnCell;
end;

procedure TFGrid.GridGetValue(Sender: TObject; const ACol, ARow: Integer;
  var Value: TValue);
var
  V: Variant;
  Bitmap: TBitmap;
begin
  if (FCellBitmaps <> nil) and FCellBitmaps.TryGetValue(GridCellKey(ACol, ARow),
    Bitmap) then
  begin
    Value := TValue.From<TBitmap>(Bitmap);
    Exit;
  end;

  if not Assigned(FOnGetValue) then
  begin
    Value := TValue.Empty;
    Exit;
  end;

  V := Unassigned;
  FOnGetValue(Sender, ACol, ARow, V);

  if VarIsEmpty(V) then
    Value := TValue.Empty
  else
    Value := TValue.FromVariant(V);
end;

procedure TFGrid.GridSetValue(Sender: TObject; const ACol, ARow: Integer;
  const Value: TValue);
var
  V: Variant;
begin
  if not Assigned(FOnSetValue) then
    Exit;

  if Value.IsEmpty then
    V := Unassigned
  else
    V := Value.AsVariant;

  FOnSetValue(Sender, ACol, ARow, V);
end;

procedure TFGrid.SetBitmapCell(ACol, ARow: Integer; const FileName: WideString);
var
  Bitmap: TBitmap;
  Key: Int64;
begin
  if (ACol < 0) or (ACol >= ControlGrid.ColumnCount) then
    raise EArgumentOutOfRangeException.Create('Invalid grid column index');

  if (ARow < 0) or (ARow >= ControlGrid.RowCount) then
    raise EArgumentOutOfRangeException.Create('Invalid grid row index');

  if not(ControlGrid.Columns[ACol] is TImageColumn) then
    raise EArgumentException.Create
      ('The specified column is not a TImageColumn');

  if FileName = '' then
  begin
    ClearBitmapCell(ACol, ARow);
    Exit;
  end;

  Key := GridCellKey(ACol, ARow);
  Bitmap := TBitmap.Create;
  try
    Bitmap.LoadFromFile(string(FileName));

    if FCellBitmaps = nil then
      FCellBitmaps := TObjectDictionary<Int64, TBitmap>.Create([doOwnsValues]);

    if FCellBitmaps.ContainsKey(Key) then
      FCellBitmaps.Remove(Key);

    FCellBitmaps.Add(Key, Bitmap);
    Bitmap := nil;
  finally
    Bitmap.Free;
  end;

  ControlGrid.Model.DataChanged(ACol, ARow);
end;

procedure TFGrid.ClearBitmapCell(ACol, ARow: Integer);
var
  Key: Int64;
begin
  if (ACol < 0) or (ACol >= ControlGrid.ColumnCount) then
    raise EArgumentOutOfRangeException.Create('Invalid grid column index');

  if (ARow < 0) or (ARow >= ControlGrid.RowCount) then
    raise EArgumentOutOfRangeException.Create('Invalid grid row index');

  if FCellBitmaps <> nil then
  begin
    Key := GridCellKey(ACol, ARow);
    FCellBitmaps.Remove(Key);
  end;

  ControlGrid.Model.DataChanged(ACol, ARow);
end;

function TFGrid.HasBitmapCell(ACol, ARow: Integer): Boolean;
begin
  Result := (FCellBitmaps <> nil) and FCellBitmaps.ContainsKey
    (GridCellKey(ACol, ARow));
end;

procedure TFGrid.Cursor(FCursor: TCursor);
begin
  ControlGrid.Cursor := TCursor(FCursor);
end;

procedure TFGrid.Left(FLeft: Single);
begin
  ControlGrid.Position.X := FLeft;
end;

procedure TFGrid.Top(FTop: Single);
begin
  ControlGrid.Position.Y := FTop;
end;

procedure TFGrid.Height(FHeight: Single);
begin
  ControlGrid.Size.Height := FHeight;
end;

procedure TFGrid.Width(FWidth: Single);
begin
  ControlGrid.Size.Width := FWidth;
end;

procedure TFGrid.SetBounds(FLeft, FTop, FWidth, FHeight: Single);
begin
  ControlGrid.SetBounds(FLeft, FTop, FWidth, FHeight);
end;

procedure TFGrid.Position(X, Y: Single);
begin
  ControlGrid.Position.X := X;
  ControlGrid.Position.Y := Y;
end;

procedure TFGrid.Align(Al: TAlignLayout);
begin
  ControlGrid.Align := TAlignLayout(Al);
end;

procedure TFGrid.Margins(FLeft, FTop, FRight, FBottom: Single);
begin
  ControlGrid.Margins.Left := FLeft;
  ControlGrid.Margins.Top := FTop;
  ControlGrid.Margins.Right := FRight;
  ControlGrid.Margins.Bottom := FBottom;
end;

procedure TFGrid.Padding(FLeft, FTop, FRight, FBottom: Single);
begin
  ControlGrid.Padding.Left := FLeft;
  ControlGrid.Padding.Top := FTop;
  ControlGrid.Padding.Right := FRight;
  ControlGrid.Padding.Bottom := FBottom;
end;

procedure TFGrid.SetHint(const FText: WideString);
begin
  ControlGrid.ShowHint := True;
  ControlGrid.Hint := string(FText);
end;

procedure TFGrid.SetClipParent(FValue: Boolean);
begin
  ControlGrid.ClipParent := FValue;
end;

procedure TFGrid.SetClipChildren(FValue: Boolean);
begin
  ControlGrid.ClipChildren := FValue;
end;

procedure TFGrid.BringToFront;
begin
  ControlGrid.BringToFront;
end;

procedure TFGrid.SendToBack;
begin
  ControlGrid.SendToBack;
end;

procedure TFGrid.SetTag(FTag: Integer);
begin
  ControlGrid.Tag := FTag;
end;

procedure TFGrid.CanFocus(FValue: Boolean);
begin
  ControlGrid.CanFocus := FValue;
end;

procedure TFGrid.CanParentFocus(FValue: Boolean);
begin
  ControlGrid.CanParentFocus := FValue;
end;

procedure TFGrid.ReadOnly(FValue: Boolean);
begin
  ControlGrid.ReadOnly := FValue;
end;

procedure TFGrid.RowCount(FCount: Integer);
begin
  ControlGrid.RowCount := FCount;
end;

procedure TFGrid.RowHeight(FHeight: Single);
begin
  ControlGrid.RowHeight := FHeight;
end;

procedure TFGrid.GridOptions(FOptions: TGridOptions);
begin
  ControlGrid.Options := TGridOptions(FOptions);
end;

procedure TFGrid.DefaultDrawing(FValue: Boolean);
begin
  ControlGrid.DefaultDrawing := FValue;
end;

procedure TFGrid.Images(FImgList: TImageList);
begin
  ControlGrid.Images := TImageList(FImgList);
end;

procedure TFGrid.StyledSettings(FStyledSettings: TStyledSettings);
begin
  ControlGrid.StyledSettings := TStyledSettings(FStyledSettings);
end;

procedure TFGrid.FontSetting(const FontName: WideString; FontSize: Single;
  FontColor: TAlphaColor);
begin
  ControlGrid.StyledSettings := [];
  ControlGrid.TextSettings.Font.Family := string(FontName);
  ControlGrid.TextSettings.Font.Size := FontSize;
  ControlGrid.TextSettings.FontColor := TAlphaColor(FontColor);
end;

procedure TFGrid.TextSetting(FWordWrap: Boolean;
  FHorzAlign, FVertAlign: TTextAlign);
begin
  ControlGrid.TextSettings.WordWrap := FWordWrap;
  ControlGrid.TextSettings.HorzAlign := TTextAlign(FHorzAlign);
  ControlGrid.TextSettings.VertAlign := TTextAlign(FVertAlign);
end;

procedure TFGrid.FontStyle(FStyle: TFontStyles);
begin
  ControlGrid.TextSettings.Font.Style := TFontStyles(FStyle);
end;

procedure TFGrid.Opacity(FOpacity: Single);
begin
  ControlGrid.Opacity := FOpacity;
end;

procedure TFGrid.RotationAngle(FValue: Single);
begin
  ControlGrid.RotationAngle := FValue;
end;

procedure TFGrid.RotationCenter(X, Y: Single);
begin
  ControlGrid.RotationCenter.X := X;
  ControlGrid.RotationCenter.Y := Y;
end;

procedure TFGrid.Enabled(FEnabled: Boolean);
begin
  ControlGrid.Enabled := FEnabled;
end;

procedure TFGrid.Visible(FVisible: Boolean);
begin
  ControlGrid.Visible := FVisible;
end;

procedure TFGrid.HitTest(FEnabled: Boolean);
begin
  ControlGrid.HitTest := FEnabled;
end;

procedure TFGrid.StyleLookUp(FStyle: WideString);
begin
  ControlGrid.StyleLookUp := string(FStyle);
end;

procedure TFGrid.AddColumn(FColumn: TFmxObject);
begin
  if not(FColumn is TColumn) then
    raise EArgumentException.Create
      ('FColumn must reference a TColumn instance');
  ControlGrid.Model.InsertColumn(ControlGrid.ColumnCount, TColumn(FColumn));
end;

procedure TFGrid.InsertColumn(FIndex: Integer; FColumn: TFmxObject);
begin
  if not(FColumn is TColumn) then
    raise EArgumentException.Create
      ('FColumn must reference a TColumn instance');
  if (FIndex < 0) or (FIndex > ControlGrid.ColumnCount) then
    raise EArgumentOutOfRangeException.Create('FIndex');
  ControlGrid.Model.InsertColumn(FIndex, TColumn(FColumn));
end;

procedure TFGrid.DeleteColumn(FIndex: Integer);
begin
  if (FIndex >= 0) and (FIndex < ControlGrid.ColumnCount) then
    ControlGrid.Columns[FIndex].Free;
end;

procedure TFGrid.MoveColumn(FOldIndex, FNewIndex: Integer);
begin
  if (FOldIndex < 0) or (FOldIndex >= ControlGrid.ColumnCount) then
    Exit;
  if (FNewIndex < 0) or (FNewIndex >= ControlGrid.ColumnCount) then
    Exit;

  ControlGrid.Model.MoveColumn(FOldIndex, FNewIndex);
end;

procedure TFGrid.ClearColumns;
begin
  ControlGrid.ClearColumns;
end;

procedure TFGrid.SetSelected(FIndex: Integer);
begin
  ControlGrid.Selected := FIndex;
end;

procedure TFGrid.SetCol(FIndex: Integer);
begin
  ControlGrid.Col := FIndex;
end;

procedure TFGrid.SetRow(FIndex: Integer);
begin
  ControlGrid.Row := FIndex;
end;

procedure TFGrid.SetTopRow(FIndex: Integer);
begin
  ControlGrid.TopRow := FIndex;
end;

procedure TFGrid.SetLeftColumn(FIndex: Integer);
begin
  ControlGrid.LeftColumn := FIndex;
end;

procedure TFGrid.SelectCell(FCol, FRow: Integer);
begin
  ControlGrid.SelectCell(FCol, FRow);
end;

procedure TFGrid.SelectColumn(FCol: Integer);
begin
  ControlGrid.SelectColumn(FCol);
end;

procedure TFGrid.SelectRow(FRow: Integer);
begin
  ControlGrid.SelectRow(FRow);
end;

procedure TFGrid.SetTopLeft(FCol, FRow: Integer);
begin
  ControlGrid.SetTopLeft(FCol, FRow);
end;

procedure TFGrid.ScrollToSelectedCell;
begin
  ControlGrid.ScrollToSelectedCell;
end;

procedure TFGrid.EditorMode(FValue: Boolean);
begin
  ControlGrid.EditorMode := FValue;
end;

procedure TFGrid.BeginUpdate;
begin
  ControlGrid.BeginUpdate;
end;

procedure TFGrid.EndUpdate;
begin
  ControlGrid.EndUpdate;
end;

function TFGrid.ColumnCount: Integer;
begin
  Result := ControlGrid.ColumnCount;
end;

function TFGrid.GetColumn(FIndex: Integer): TFmxObject;
begin
  if (FIndex >= 0) and (FIndex < ControlGrid.ColumnCount) then
    Result := TFmxObject(ControlGrid.Columns[FIndex])
  else
    Result := nil;
end;

function TFGrid.GetRowCount: Integer;
begin
  Result := ControlGrid.RowCount;
end;

function TFGrid.GetRowHeight: Single;
begin
  Result := ControlGrid.RowHeight;
end;

function TFGrid.GetGridOptions: TGridOptions;
begin
  Result := ControlGrid.Options;
end;

function TFGrid.GetSelected: Integer;
begin
  Result := ControlGrid.Selected;
end;

function TFGrid.GetCol: Integer;
begin
  Result := ControlGrid.Col;
end;

function TFGrid.GetRow: Integer;
begin
  Result := ControlGrid.Row;
end;

function TFGrid.GetTopRow: Integer;
begin
  Result := ControlGrid.TopRow;
end;

function TFGrid.GetBottomRow: Integer;
begin
  Result := ControlGrid.BottomRow;
end;

function TFGrid.GetLeftColumn: Integer;
begin
  Result := ControlGrid.LeftColumn;
end;

function TFGrid.GetRightColumn: Integer;
begin
  Result := ControlGrid.RightColumn;
end;

function TFGrid.GetVisibleColumnCount: Integer;
begin
  Result := ControlGrid.VisibleColumnCount;
end;

function TFGrid.GetVisibleRows: Integer;
begin
  Result := ControlGrid.VisibleRows;
end;

function TFGrid.CanEdit: Boolean;
begin
  Result := ControlGrid.CanEdit;
end;

function TFGrid.IsEditorMode: Boolean;
begin
  Result := ControlGrid.EditorMode;
end;

function TFGrid.IsReadOnly: Boolean;
begin
  Result := ControlGrid.ReadOnly;
end;

function TFGrid.IsVisible: Boolean;
begin
  Result := ControlGrid.Visible;
end;

function TFGrid.GetTag: Integer;
begin
  Result := ControlGrid.Tag;
end;

function TFGrid.GetLeft: Single;
begin
  Result := ControlGrid.Position.X;
end;

function TFGrid.GetTop: Single;
begin
  Result := ControlGrid.Position.Y;
end;

function TFGrid.GetHeight: Single;
begin
  Result := ControlGrid.Size.Height;
end;

function TFGrid.GetWidth: Single;
begin
  Result := ControlGrid.Size.Width;
end;

function TFGrid.GetObject: TFmxObject;
begin
  Result := TFmxObject(ControlGrid);
end;

procedure TFGrid.OnGetValue(Event: TGridGetValueEvent);
begin
  FOnGetValue := Event;
  ControlGrid.OnGetValue := GridGetValue;
end;

procedure TFGrid.OnSetValue(Event: TGridSetValueEvent);
begin
  FOnSetValue := Event;
  if Assigned(Event) then
    ControlGrid.OnSetValue := GridSetValue
  else
    ControlGrid.OnSetValue := nil;
end;

procedure TFGrid.OnHeaderClick(Event: THeaderClick);
begin
  ControlGrid.OnHeaderClick := Event;
end;

procedure TFGrid.OnCellClick(Event: TCellClick);
begin
  ControlGrid.OnCellClick := Event;
end;

procedure TFGrid.OnCellDblClick(Event: TCellClick);
begin
  ControlGrid.OnCellDblClick := Event;
end;

procedure TFGrid.OnColumnMoved(Event: TColumnMovedEvent);
begin
  ControlGrid.OnColumnMoved := Event;
end;

procedure TFGrid.OnSelectCell(Event: TSelectCell);
begin
  ControlGrid.OnSelectCell := Event;
end;

procedure TFGrid.OnSelChanged(Event: TNotifyEvent);
begin
  ControlGrid.OnSelChanged := TNotifyEvent(Event);
end;

procedure TFGrid.OnEditingDone(Event: TOnEditingDone);
begin
  ControlGrid.OnEditingDone := Event;
end;

procedure TFGrid.GridDrawColumnBackground(Sender: TObject;
  const Canvas: TCanvas; const Column: TColumn; const Bounds: TRectF;
  const Row: Integer; const Value: TValue; const State: TGridDrawStates);
var
  FillColor: TAlphaColor;
  Handled: Boolean;
  CanvasState: TCanvasSaveState;
begin
  if not Assigned(FOnDrawColumnBackground) then
    Exit;

  FillColor := 0;
  Handled := False;

  FOnDrawColumnBackground(Sender, TFmxObject(Column), Row, State,
    FillColor, Handled);

  if not Handled then
  begin
    Column.DefaultDrawCell(Canvas, Bounds, Row, Value, State);
    Exit;
  end;

  CanvasState := Canvas.SaveState;
  try
    Canvas.Fill.Kind := TBrushKind.Solid;
    Canvas.Fill.Color := FillColor;
    Canvas.FillRect(Bounds, 1.0);
  finally
    Canvas.RestoreState(CanvasState);
  end;
end;

procedure TFGrid.OnDrawColumnBackground(Event: TGridDrawColumnBackgroundEvent);
begin
  FOnDrawColumnBackground := Event;

  if not Assigned(ControlGrid) then
    Exit;

  if Assigned(Event) then
    ControlGrid.OnDrawColumnBackground := GridDrawColumnBackground
  else
    ControlGrid.OnDrawColumnBackground := nil;
end;

procedure TFGrid.GridDrawColumnCell(Sender: TObject; const Canvas: TCanvas;
  const Column: TColumn; const Bounds: TRectF; const Row: Integer;
  const Value: TValue; const State: TGridDrawStates);
var
  V: Variant;
begin
  if not Assigned(FOnDrawColumnCell) or (FDrawCanvasObject = nil) then
    Exit;

  if Value.IsEmpty then
    V := Unassigned
  else if Value.IsType<TBitmap> then
    V := '[Bitmap]'
  else
    try
      V := Value.AsVariant;
    except
      V := Value.ToString;
    end;

  FDrawCanvasObject.Attach(Canvas);
  try
    FOnDrawColumnCell(Sender, FDrawCanvas, TFmxObject(Column), Bounds.Left,
      Bounds.Top, Bounds.Right, Bounds.Bottom, Row, V, State);
  finally
    FDrawCanvasObject.Attach(nil);
  end;
end;

procedure TFGrid.OnDrawColumnCell(Event: TGridDrawColumnCellEvent);
begin
  FOnDrawColumnCell := Event;

  if not Assigned(ControlGrid) then
    Exit;

  if Assigned(Event) then
    ControlGrid.OnDrawColumnCell := GridDrawColumnCell
  else
    ControlGrid.OnDrawColumnCell := nil;
end;

procedure TFGrid.OnResize(Event: TNotifyEvent);
begin
  ControlGrid.OnResize := TNotifyEvent(Event);
end;

procedure TFGrid.OnResized(Event: TNotifyEvent);
begin
  ControlGrid.OnResized := TNotifyEvent(Event);
end;

function TFGrid.Handle: TFmxObject;
begin
  Result := TFmxObject(ControlGrid);
end;

// =============================================================================
// TStringGrid
// =============================================================================
procedure TFStringGrid.FCreate(FParent: TFmxObject);
begin
  FDrawCanvasObject := TFGridCanvas.Create;
  FDrawCanvas := FDrawCanvasObject;

  ControlStringGrid := TStringGrid.Create(nil);
  ControlStringGrid.Parent := TFmxObject(FParent);

  if Assigned(FOnGetValue) then
    ControlStringGrid.OnGetValue := GridGetValue;
  if Assigned(FOnSetValue) then
    ControlStringGrid.OnSetValue := GridSetValue;
  if Assigned(FOnDrawColumnBackground) then
    ControlStringGrid.OnDrawColumnBackground := GridDrawColumnBackground;
  if Assigned(FOnDrawColumnCell) then
    ControlStringGrid.OnDrawColumnCell := GridDrawColumnCell;
end;

procedure TFStringGrid.GridGetValue(Sender: TObject; const ACol, ARow: Integer;
  var Value: TValue);
var
  V: Variant;
begin
  if not Assigned(FOnGetValue) then
  begin
    Value := TValue.Empty;
    Exit;
  end;

  V := Unassigned;
  FOnGetValue(Sender, ACol, ARow, V);

  if VarIsEmpty(V) then
    Value := TValue.Empty
  else
    Value := TValue.FromVariant(V);
end;

procedure TFStringGrid.GridSetValue(Sender: TObject; const ACol, ARow: Integer;
  const Value: TValue);
var
  V: Variant;
begin
  if not Assigned(FOnSetValue) then
    Exit;

  if Value.IsEmpty then
    V := Unassigned
  else
    V := Value.AsVariant;

  FOnSetValue(Sender, ACol, ARow, V);
end;

procedure TFStringGrid.Cursor(FCursor: TCursor);
begin
  ControlStringGrid.Cursor := TCursor(FCursor);
end;

procedure TFStringGrid.Left(FLeft: Single);
begin
  ControlStringGrid.Position.X := FLeft;
end;

procedure TFStringGrid.Top(FTop: Single);
begin
  ControlStringGrid.Position.Y := FTop;
end;

procedure TFStringGrid.Height(FHeight: Single);
begin
  ControlStringGrid.Size.Height := FHeight;
end;

procedure TFStringGrid.Width(FWidth: Single);
begin
  ControlStringGrid.Size.Width := FWidth;
end;

procedure TFStringGrid.SetBounds(FLeft, FTop, FWidth, FHeight: Single);
begin
  ControlStringGrid.SetBounds(FLeft, FTop, FWidth, FHeight);
end;

procedure TFStringGrid.Position(X, Y: Single);
begin
  ControlStringGrid.Position.X := X;
  ControlStringGrid.Position.Y := Y;
end;

procedure TFStringGrid.Align(Al: TAlignLayout);
begin
  ControlStringGrid.Align := TAlignLayout(Al);
end;

procedure TFStringGrid.Margins(FLeft, FTop, FRight, FBottom: Single);
begin
  ControlStringGrid.Margins.Left := FLeft;
  ControlStringGrid.Margins.Top := FTop;
  ControlStringGrid.Margins.Right := FRight;
  ControlStringGrid.Margins.Bottom := FBottom;
end;

procedure TFStringGrid.Padding(FLeft, FTop, FRight, FBottom: Single);
begin
  ControlStringGrid.Padding.Left := FLeft;
  ControlStringGrid.Padding.Top := FTop;
  ControlStringGrid.Padding.Right := FRight;
  ControlStringGrid.Padding.Bottom := FBottom;
end;

procedure TFStringGrid.SetHint(const FText: WideString);
begin
  ControlStringGrid.ShowHint := True;
  ControlStringGrid.Hint := string(FText);
end;

procedure TFStringGrid.SetClipParent(FValue: Boolean);
begin
  ControlStringGrid.ClipParent := FValue;
end;

procedure TFStringGrid.SetClipChildren(FValue: Boolean);
begin
  ControlStringGrid.ClipChildren := FValue;
end;

procedure TFStringGrid.BringToFront;
begin
  ControlStringGrid.BringToFront;
end;

procedure TFStringGrid.SendToBack;
begin
  ControlStringGrid.SendToBack;
end;

procedure TFStringGrid.SetTag(FTag: Integer);
begin
  ControlStringGrid.Tag := FTag;
end;

procedure TFStringGrid.CanFocus(FValue: Boolean);
begin
  ControlStringGrid.CanFocus := FValue;
end;

procedure TFStringGrid.CanParentFocus(FValue: Boolean);
begin
  ControlStringGrid.CanParentFocus := FValue;
end;

procedure TFStringGrid.ReadOnly(FValue: Boolean);
begin
  ControlStringGrid.ReadOnly := FValue;
end;

procedure TFStringGrid.RowCount(FCount: Integer);
begin
  ControlStringGrid.RowCount := FCount;
end;

procedure TFStringGrid.RowHeight(FHeight: Single);
begin
  ControlStringGrid.RowHeight := FHeight;
end;

procedure TFStringGrid.GridOptions(FOptions: TGridOptions);
begin
  ControlStringGrid.Options := TGridOptions(FOptions);
end;

procedure TFStringGrid.DefaultDrawing(FValue: Boolean);
begin
  ControlStringGrid.DefaultDrawing := FValue;
end;

procedure TFStringGrid.Images(FImgList: TImageList);
begin
  ControlStringGrid.Images := TImageList(FImgList);
end;

procedure TFStringGrid.StyledSettings(FStyledSettings: TStyledSettings);
begin
  ControlStringGrid.StyledSettings := TStyledSettings(FStyledSettings);
end;

procedure TFStringGrid.FontSetting(const FontName: WideString; FontSize: Single;
  FontColor: TAlphaColor);
begin
  ControlStringGrid.StyledSettings := [];
  ControlStringGrid.TextSettings.Font.Family := string(FontName);
  ControlStringGrid.TextSettings.Font.Size := FontSize;
  ControlStringGrid.TextSettings.FontColor := TAlphaColor(FontColor);
end;

procedure TFStringGrid.TextSetting(FWordWrap: Boolean;
  FHorzAlign, FVertAlign: TTextAlign);
begin
  ControlStringGrid.TextSettings.WordWrap := FWordWrap;
  ControlStringGrid.TextSettings.HorzAlign := TTextAlign(FHorzAlign);
  ControlStringGrid.TextSettings.VertAlign := TTextAlign(FVertAlign);
end;

procedure TFStringGrid.FontStyle(FStyle: TFontStyles);
begin
  ControlStringGrid.TextSettings.Font.Style := TFontStyles(FStyle);
end;

procedure TFStringGrid.Opacity(FOpacity: Single);
begin
  ControlStringGrid.Opacity := FOpacity;
end;

procedure TFStringGrid.RotationAngle(FValue: Single);
begin
  ControlStringGrid.RotationAngle := FValue;
end;

procedure TFStringGrid.RotationCenter(X, Y: Single);
begin
  ControlStringGrid.RotationCenter.X := X;
  ControlStringGrid.RotationCenter.Y := Y;
end;

procedure TFStringGrid.Enabled(FEnabled: Boolean);
begin
  ControlStringGrid.Enabled := FEnabled;
end;

procedure TFStringGrid.Visible(FVisible: Boolean);
begin
  ControlStringGrid.Visible := FVisible;
end;

procedure TFStringGrid.HitTest(FEnabled: Boolean);
begin
  ControlStringGrid.HitTest := FEnabled;
end;

procedure TFStringGrid.StyleLookUp(FStyle: WideString);
begin
  ControlStringGrid.StyleLookUp := string(FStyle);
end;

procedure TFStringGrid.AddColumn(FColumn: TFmxObject);
begin
  if not(FColumn is TColumn) then
    raise EArgumentException.Create
      ('FColumn must reference a TColumn instance');
  ControlStringGrid.Model.InsertColumn(ControlStringGrid.ColumnCount,
    TColumn(FColumn));
end;

procedure TFStringGrid.InsertColumn(FIndex: Integer; FColumn: TFmxObject);
begin
  if not(FColumn is TColumn) then
    raise EArgumentException.Create
      ('FColumn must reference a TColumn instance');
  if (FIndex < 0) or (FIndex > ControlStringGrid.ColumnCount) then
    raise EArgumentOutOfRangeException.Create('FIndex');
  ControlStringGrid.Model.InsertColumn(FIndex, TColumn(FColumn));
end;

procedure TFStringGrid.DeleteColumn(FIndex: Integer);
begin
  if (FIndex >= 0) and (FIndex < ControlStringGrid.ColumnCount) then
    ControlStringGrid.Columns[FIndex].Free;
end;

procedure TFStringGrid.MoveColumn(FOldIndex, FNewIndex: Integer);
begin
  if (FOldIndex < 0) or (FOldIndex >= ControlStringGrid.ColumnCount) then
    Exit;
  if (FNewIndex < 0) or (FNewIndex >= ControlStringGrid.ColumnCount) then
    Exit;

  ControlStringGrid.Model.MoveColumn(FOldIndex, FNewIndex);
end;

procedure TFStringGrid.ClearColumns;
begin
  ControlStringGrid.ClearColumns;
end;

procedure TFStringGrid.SetSelected(FIndex: Integer);
begin
  ControlStringGrid.Selected := FIndex;
end;

procedure TFStringGrid.SetCol(FIndex: Integer);
begin
  ControlStringGrid.Col := FIndex;
end;

procedure TFStringGrid.SetRow(FIndex: Integer);
begin
  ControlStringGrid.Row := FIndex;
end;

procedure TFStringGrid.SetTopRow(FIndex: Integer);
begin
  ControlStringGrid.TopRow := FIndex;
end;

procedure TFStringGrid.SetLeftColumn(FIndex: Integer);
begin
  ControlStringGrid.LeftColumn := FIndex;
end;

procedure TFStringGrid.SelectCell(FCol, FRow: Integer);
begin
  ControlStringGrid.SelectCell(FCol, FRow);
end;

procedure TFStringGrid.SelectColumn(FCol: Integer);
begin
  ControlStringGrid.SelectColumn(FCol);
end;

procedure TFStringGrid.SelectRow(FRow: Integer);
begin
  ControlStringGrid.SelectRow(FRow);
end;

procedure TFStringGrid.SetTopLeft(FCol, FRow: Integer);
begin
  ControlStringGrid.SetTopLeft(FCol, FRow);
end;

procedure TFStringGrid.ScrollToSelectedCell;
begin
  ControlStringGrid.ScrollToSelectedCell;
end;

procedure TFStringGrid.EditorMode(FValue: Boolean);
begin
  ControlStringGrid.EditorMode := FValue;
end;

procedure TFStringGrid.BeginUpdate;
begin
  ControlStringGrid.BeginUpdate;
end;

procedure TFStringGrid.EndUpdate;
begin
  ControlStringGrid.EndUpdate;
end;

function TFStringGrid.ColumnCount: Integer;
begin
  Result := ControlStringGrid.ColumnCount;
end;

function TFStringGrid.GetColumn(FIndex: Integer): TFmxObject;
begin
  if (FIndex >= 0) and (FIndex < ControlStringGrid.ColumnCount) then
    Result := TFmxObject(ControlStringGrid.Columns[FIndex])
  else
    Result := nil;
end;

function TFStringGrid.GetRowCount: Integer;
begin
  Result := ControlStringGrid.RowCount;
end;

function TFStringGrid.GetRowHeight: Single;
begin
  Result := ControlStringGrid.RowHeight;
end;

function TFStringGrid.GetGridOptions: TGridOptions;
begin
  Result := ControlStringGrid.Options;
end;

function TFStringGrid.GetSelected: Integer;
begin
  Result := ControlStringGrid.Selected;
end;

function TFStringGrid.GetCol: Integer;
begin
  Result := ControlStringGrid.Col;
end;

function TFStringGrid.GetRow: Integer;
begin
  Result := ControlStringGrid.Row;
end;

function TFStringGrid.GetTopRow: Integer;
begin
  Result := ControlStringGrid.TopRow;
end;

function TFStringGrid.GetBottomRow: Integer;
begin
  Result := ControlStringGrid.BottomRow;
end;

function TFStringGrid.GetLeftColumn: Integer;
begin
  Result := ControlStringGrid.LeftColumn;
end;

function TFStringGrid.GetRightColumn: Integer;
begin
  Result := ControlStringGrid.RightColumn;
end;

function TFStringGrid.GetVisibleColumnCount: Integer;
begin
  Result := ControlStringGrid.VisibleColumnCount;
end;

function TFStringGrid.GetVisibleRows: Integer;
begin
  Result := ControlStringGrid.VisibleRows;
end;

function TFStringGrid.CanEdit: Boolean;
begin
  Result := ControlStringGrid.CanEdit;
end;

function TFStringGrid.IsEditorMode: Boolean;
begin
  Result := ControlStringGrid.EditorMode;
end;

function TFStringGrid.IsReadOnly: Boolean;
begin
  Result := ControlStringGrid.ReadOnly;
end;

function TFStringGrid.IsVisible: Boolean;
begin
  Result := ControlStringGrid.Visible;
end;

function TFStringGrid.GetTag: Integer;
begin
  Result := ControlStringGrid.Tag;
end;

function TFStringGrid.GetLeft: Single;
begin
  Result := ControlStringGrid.Position.X;
end;

function TFStringGrid.GetTop: Single;
begin
  Result := ControlStringGrid.Position.Y;
end;

function TFStringGrid.GetHeight: Single;
begin
  Result := ControlStringGrid.Size.Height;
end;

function TFStringGrid.GetWidth: Single;
begin
  Result := ControlStringGrid.Size.Width;
end;

function TFStringGrid.GetObject: TFmxObject;
begin
  Result := TFmxObject(ControlStringGrid);
end;

procedure TFStringGrid.OnGetValue(Event: TGridGetValueEvent);
begin
  FOnGetValue := Event;
  if Assigned(Event) then
    ControlStringGrid.OnGetValue := GridGetValue
  else
    ControlStringGrid.OnGetValue := nil;
end;

procedure TFStringGrid.OnSetValue(Event: TGridSetValueEvent);
begin
  FOnSetValue := Event;
  if Assigned(Event) then
    ControlStringGrid.OnSetValue := GridSetValue
  else
    ControlStringGrid.OnSetValue := nil;
end;

procedure TFStringGrid.OnHeaderClick(Event: THeaderClick);
begin
  ControlStringGrid.OnHeaderClick := Event;
end;

procedure TFStringGrid.OnCellClick(Event: TCellClick);
begin
  ControlStringGrid.OnCellClick := Event;
end;

procedure TFStringGrid.OnCellDblClick(Event: TCellClick);
begin
  ControlStringGrid.OnCellDblClick := Event;
end;

procedure TFStringGrid.OnColumnMoved(Event: TColumnMovedEvent);
begin
  ControlStringGrid.OnColumnMoved := Event;
end;

procedure TFStringGrid.OnSelectCell(Event: TSelectCell);
begin
  ControlStringGrid.OnSelectCell := Event;
end;

procedure TFStringGrid.OnSelChanged(Event: TNotifyEvent);
begin
  ControlStringGrid.OnSelChanged := TNotifyEvent(Event);
end;

procedure TFStringGrid.OnEditingDone(Event: TOnEditingDone);
begin
  ControlStringGrid.OnEditingDone := Event;
end;

procedure TFStringGrid.GridDrawColumnBackground(Sender: TObject;
  const Canvas: TCanvas; const Column: TColumn; const Bounds: TRectF;
  const Row: Integer; const Value: TValue; const State: TGridDrawStates);
var
  FillColor: TAlphaColor;
  Handled: Boolean;
  CanvasState: TCanvasSaveState;
begin
  if not Assigned(FOnDrawColumnBackground) then
    Exit;

  FillColor := 0;
  Handled := False;

  FOnDrawColumnBackground(Sender, TFmxObject(Column), Row, State,
    FillColor, Handled);

  if not Handled then
  begin
    Column.DefaultDrawCell(Canvas, Bounds, Row, Value, State);
    Exit;
  end;

  CanvasState := Canvas.SaveState;
  try
    Canvas.Fill.Kind := TBrushKind.Solid;
    Canvas.Fill.Color := FillColor;
    Canvas.FillRect(Bounds, 1.0);
  finally
    Canvas.RestoreState(CanvasState);
  end;
end;

procedure TFStringGrid.OnDrawColumnBackground
  (Event: TGridDrawColumnBackgroundEvent);
begin
  FOnDrawColumnBackground := Event;

  if not Assigned(ControlStringGrid) then
    Exit;

  if Assigned(Event) then
    ControlStringGrid.OnDrawColumnBackground := GridDrawColumnBackground
  else
    ControlStringGrid.OnDrawColumnBackground := nil;
end;

procedure TFStringGrid.GridDrawColumnCell(Sender: TObject;
  const Canvas: TCanvas; const Column: TColumn; const Bounds: TRectF;
  const Row: Integer; const Value: TValue; const State: TGridDrawStates);
var
  V: Variant;
begin
  if not Assigned(FOnDrawColumnCell) or (FDrawCanvasObject = nil) then
    Exit;

  if Value.IsEmpty then
    V := Unassigned
  else if Value.IsType<TBitmap> then
    V := '[Bitmap]'
  else
    try
      V := Value.AsVariant;
    except
      V := Value.ToString;
    end;

  FDrawCanvasObject.Attach(Canvas);
  try
    FOnDrawColumnCell(Sender, FDrawCanvas, TFmxObject(Column), Bounds.Left,
      Bounds.Top, Bounds.Right, Bounds.Bottom, Row, V, State);
  finally
    FDrawCanvasObject.Attach(nil);
  end;
end;

procedure TFStringGrid.OnDrawColumnCell(Event: TGridDrawColumnCellEvent);
begin
  FOnDrawColumnCell := Event;

  if not Assigned(ControlStringGrid) then
    Exit;

  if Assigned(Event) then
    ControlStringGrid.OnDrawColumnCell := GridDrawColumnCell
  else
    ControlStringGrid.OnDrawColumnCell := nil;
end;

procedure TFStringGrid.OnResize(Event: TNotifyEvent);
begin
  ControlStringGrid.OnResize := TNotifyEvent(Event);
end;

procedure TFStringGrid.OnResized(Event: TNotifyEvent);
begin
  ControlStringGrid.OnResized := TNotifyEvent(Event);
end;

function TFStringGrid.Handle: TFmxObject;
begin
  Result := TFmxObject(ControlStringGrid);
end;

function TFStringGrid.GetCell(ACol, ARow: Integer): WideString;
begin
  Result := WideString(ControlStringGrid.Cells[ACol, ARow]);
end;

procedure TFStringGrid.SetCell(ACol, ARow: Integer; const Value: WideString);
begin
  ControlStringGrid.Cells[ACol, ARow] := string(Value);
end;

// =============================================================================
// Exports
// =============================================================================
function InitStringColumnHandle: FStringColumn;
begin
  Result := TFStringColumn.Create;
end;

function InitProgressColumnHandle: FProgressColumn;
begin
  Result := TFProgressColumn.Create;
end;

function InitCheckColumnHandle: FCheckColumn;
begin
  Result := TFCheckColumn.Create;
end;

function InitDateTimeColumnHandle: FDateTimeColumn;
begin
  Result := TFDateTimeColumn.Create;
end;

function InitTimeColumnHandle: FTimeColumn;
begin
  Result := TFTimeColumn.Create;
end;

function InitPopupColumnHandle: FPopupColumn;
begin
  Result := TFPopupColumn.Create;
end;

function InitImageColumnHandle: FImageColumn;
begin
  Result := TFImageColumn.Create;
end;

function InitCurrencyColumnHandle: FCurrencyColumn;
begin
  Result := TFCurrencyColumn.Create;
end;

function InitFloatColumnHandle: FFloatColumn;
begin
  Result := TFFloatColumn.Create;
end;

function InitIntegerColumnHandle: FIntegerColumn;
begin
  Result := TFIntegerColumn.Create;
end;

function InitGlyphColumnHandle: FGlyphColumn;
begin
  Result := TFGlyphColumn.Create;
end;

function InitGridCanvas: FGridCanvas;
begin
  Result := TFGridCanvas.Create;
end;

function InitGridHandle: FGrid;
begin
  Result := TFGrid.Create;
end;

function InitStringGridHandle: FStringGrid;
begin
  Result := TFStringGrid.Create;
end;

exports
  InitStringColumnHandle,
  InitProgressColumnHandle,
  InitCheckColumnHandle,
  InitDateTimeColumnHandle,
  InitTimeColumnHandle,
  InitPopupColumnHandle,
  InitImageColumnHandle,
  InitCurrencyColumnHandle,
  InitFloatColumnHandle,
  InitIntegerColumnHandle,
  InitGlyphColumnHandle,
  InitGridCanvas,
  InitGridHandle,
  InitStringGridHandle;

end.
