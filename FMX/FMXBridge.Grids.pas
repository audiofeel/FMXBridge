
unit FMXBridge.Grids;

interface

uses
  System.Classes, System.Types, System.UITypes, System.Rtti,
  System.Generics.Collections,
  FMX.Types, FMX.Graphics, FMX.Grid, FMX.ImgList;

// =============================================================================
// FStringGrid
// =============================================================================
type
  TGridCellEvent = procedure(Sender: TObject; const ACol, ARow: Integer)
    of object;

  TGridDrawColumnCellEvent = procedure(Sender: TObject;
    const ACol, ARow: Integer; const AValue: WideString;
    ALeft, ATop, ARight, ABottom: Single; AState: TGridDrawStates) of object;

  FStringGrid = interface(IUnknown)
    ['{E4EED6A7-6FE6-4D9C-9707-99367B6C7AB5}']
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
    procedure SetFocus; stdcall;
    procedure RowCount(FCount: Integer); stdcall;
    procedure RowHeight(FHeight: Single); stdcall;
    procedure ClearColumns; stdcall;
    procedure SetColumnHeader(FIndex: Integer;
      const FHeader: WideString); stdcall;
    procedure SetColumnWidth(FIndex: Integer; FWidth: Single); stdcall;
    procedure SetCell(FCol, FRow: Integer; const FText: WideString); stdcall;
    procedure SelectCell(FCol, FRow: Integer); stdcall;
    procedure ReadOnly(FValue: Boolean); stdcall;
    procedure RowSelect(FValue: Boolean); stdcall;
    procedure AlwaysShowSelection(FValue: Boolean); stdcall;
    procedure ShowHeader(FValue: Boolean); stdcall;
    procedure AllowColumnResize(FValue: Boolean); stdcall;
    procedure AllowColumnMove(FValue: Boolean); stdcall;
    procedure BeginUpdate; stdcall;
    procedure EndUpdate; stdcall;
    procedure SetColumnReadOnly(FIndex: Integer; FValue: Boolean); stdcall;
    procedure SetProgressRange(FIndex: Integer; FMin, FMax: Single); stdcall;
    procedure AddPopupItem(FIndex: Integer; const FText: WideString); stdcall;
    procedure ClearPopupItems(FIndex: Integer); stdcall;
    procedure SetGlyphCell(FCol, FRow, FImageIndex: Integer); stdcall;
    procedure AlternatingRowBackground(FValue: Boolean); stdcall;
    procedure ColLines(FValue: Boolean); stdcall;
    procedure RowLines(FValue: Boolean); stdcall;
    procedure ColumnMove(FValue: Boolean); stdcall;
    procedure ColumnResize(FValue: Boolean); stdcall;
    procedure ColumnWidth(FCol: Integer; FWidth: Single); stdcall;
    procedure ColumnHeader(FCol: Integer; const FText: WideString); stdcall;
    procedure ColumnReadOnly(FCol: Integer; FValue: Boolean); stdcall;
    procedure SetCellColor(ACol, ARow: Integer; AColor: TAlphaColor); stdcall;
    procedure ClearCellColor(ACol, ARow: Integer); stdcall;
    procedure SetNumberFormat(FIndex, FDecimalDigits: Integer;
      FShowThousandSeparator: Boolean); stdcall;
    procedure CanvasFillRect(ALeft, ATop, ARight, ABottom: Single;
      AColor: TAlphaColor); stdcall;
    procedure CanvasDrawLine(X1, Y1, X2, Y2: Single; AColor: TAlphaColor;
      AWidth: Single); stdcall;
    procedure CanvasDrawRect(ALeft, ATop, ARight, ABottom: Single;
      AColor: TAlphaColor; AWidth: Single); stdcall;
    procedure RotationAngle(FValue: Single); stdcall;
    procedure RotationCenter(X, Y: Single); stdcall;
    procedure Opacity(FOpacity: Single); stdcall;
    procedure Enabled(FEnabled: Boolean); stdcall;
    procedure Visible(FVisible: Boolean); stdcall;
    procedure HitTest(FEnabled: Boolean); stdcall;
    procedure StyleLookUp(FStyle: WideString); stdcall;
    function GetRowCount: Integer; stdcall;
    function GetRowHeight: Single; stdcall;
    function AddColumn(const FHeader: WideString; FWidth: Single)
      : Integer; stdcall;
    function GetColumnCount: Integer; stdcall;
    function GetColumnHeader(FIndex: Integer): WideString; stdcall;
    function GetColumnWidth(FIndex: Integer): Single; stdcall;
    function GetCell(FCol, FRow: Integer): WideString; stdcall;
    function GetCol: Integer; stdcall;
    function GetRow: Integer; stdcall;
    function CanEdit: Boolean; stdcall;
    function AddTypedColumn(FKind: Integer; const FHeader: WideString;
      FWidth: Single): Integer; stdcall;
    function AddImageFromFile(const FFileName: WideString): Integer; stdcall;
    function IsVisible: Boolean; stdcall;
    function GetTag: Integer; stdcall;
    function GetLeft: Single; stdcall;
    function GetTop: Single; stdcall;
    function GetHeight: Single; stdcall;
    function GetWidth: Single; stdcall;
    function GetObject: TFmxObject; stdcall;
    procedure OnClick(Event: TNotifyEvent); stdcall;
    procedure OnMouseDown(Event: TMouseEvent); stdcall;
    procedure OnMouseEnter(Event: TNotifyEvent); stdcall;
    procedure OnMouseLeave(Event: TNotifyEvent); stdcall;
    procedure OnMouseUp(Event: TMouseEvent); stdcall;
    procedure OnSelChanged(Event: TNotifyEvent); stdcall;
    procedure OnCellClick(Event: TGridCellEvent); stdcall;
    procedure OnCellDblClick(Event: TGridCellEvent); stdcall;
    procedure OnEditingDone(Event: TGridCellEvent); stdcall;
    procedure OnDrawColumnCell(Event: TGridDrawColumnCellEvent); stdcall;
    function Handle: TFmxObject; stdcall;
  end;

  TFStringGrid = class(TInterfacedObject, FStringGrid)
  private
    ControlGrid: TStringGrid;
    FOnEditingDone: TGridCellEvent;
    FOnCellClick: TGridCellEvent;
    FOnCellDblClick: TGridCellEvent;
    FOnDrawColumnCell: TGridDrawColumnCellEvent;
    FCurrentCanvas: TCanvas;
    FImageList: TImageList;
    FImageCount: Integer;
    FCellColors: TDictionary<Int64, TAlphaColor>;

    function CellColorKey(ACol, ARow: Integer): Int64;
    procedure GridDrawColumnBackground(Sender: TObject; const Canvas: TCanvas;
      const Column: TColumn; const Bounds: TRectF; const Row: Integer;
      const Value: TValue; const State: TGridDrawStates);
    procedure SetGridOption(const AOption: TGridOption; const AValue: Boolean);
    procedure GridEditingDone(Sender: TObject; const ACol, ARow: Integer);
    procedure GridCellClick(const Column: TColumn; const Row: Integer);
    procedure GridCellDblClick(const Column: TColumn; const Row: Integer);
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
    procedure SetFocus; stdcall;
    procedure RowCount(FCount: Integer); stdcall;
    procedure RowHeight(FHeight: Single); stdcall;
    procedure ClearColumns; stdcall;
    procedure SetColumnHeader(FIndex: Integer;
      const FHeader: WideString); stdcall;
    procedure SetColumnWidth(FIndex: Integer; FWidth: Single); stdcall;
    procedure SetCell(FCol, FRow: Integer; const FText: WideString); stdcall;
    procedure SelectCell(FCol, FRow: Integer); stdcall;
    procedure ReadOnly(FValue: Boolean); stdcall;
    procedure RowSelect(FValue: Boolean); stdcall;
    procedure AlwaysShowSelection(FValue: Boolean); stdcall;
    procedure ShowHeader(FValue: Boolean); stdcall;
    procedure AllowColumnResize(FValue: Boolean); stdcall;
    procedure AllowColumnMove(FValue: Boolean); stdcall;
    procedure BeginUpdate; stdcall;
    procedure EndUpdate; stdcall;
    procedure SetColumnReadOnly(FIndex: Integer; FValue: Boolean); stdcall;
    procedure SetProgressRange(FIndex: Integer; FMin, FMax: Single); stdcall;
    procedure AddPopupItem(FIndex: Integer; const FText: WideString); stdcall;
    procedure ClearPopupItems(FIndex: Integer); stdcall;
    procedure SetGlyphCell(FCol, FRow, FImageIndex: Integer); stdcall;
    procedure AlternatingRowBackground(FValue: Boolean); stdcall;
    procedure ColLines(FValue: Boolean); stdcall;
    procedure RowLines(FValue: Boolean); stdcall;
    procedure ColumnMove(FValue: Boolean); stdcall;
    procedure ColumnResize(FValue: Boolean); stdcall;
    procedure ColumnWidth(FCol: Integer; FWidth: Single); stdcall;
    procedure ColumnHeader(FCol: Integer; const FText: WideString); stdcall;
    procedure ColumnReadOnly(FCol: Integer; FValue: Boolean); stdcall;
    procedure SetCellColor(ACol, ARow: Integer; AColor: TAlphaColor); stdcall;
    procedure ClearCellColor(ACol, ARow: Integer); stdcall;
    procedure SetNumberFormat(FIndex, FDecimalDigits: Integer;
      FShowThousandSeparator: Boolean); stdcall;
    procedure CanvasFillRect(ALeft, ATop, ARight, ABottom: Single;
      AColor: TAlphaColor); stdcall;
    procedure CanvasDrawLine(X1, Y1, X2, Y2: Single; AColor: TAlphaColor;
      AWidth: Single); stdcall;
    procedure CanvasDrawRect(ALeft, ATop, ARight, ABottom: Single;
      AColor: TAlphaColor; AWidth: Single); stdcall;
    procedure RotationAngle(FValue: Single); stdcall;
    procedure RotationCenter(X, Y: Single); stdcall;
    procedure Opacity(FOpacity: Single); stdcall;
    procedure Enabled(FEnabled: Boolean); stdcall;
    procedure Visible(FVisible: Boolean); stdcall;
    procedure HitTest(FEnabled: Boolean); stdcall;
    procedure StyleLookUp(FStyle: WideString); stdcall;
    function GetRowCount: Integer; stdcall;
    function GetRowHeight: Single; stdcall;
    function AddColumn(const FHeader: WideString; FWidth: Single)
      : Integer; stdcall;
    function GetColumnCount: Integer; stdcall;
    function GetColumnHeader(FIndex: Integer): WideString; stdcall;
    function GetColumnWidth(FIndex: Integer): Single; stdcall;
    function GetCell(FCol, FRow: Integer): WideString; stdcall;
    function GetCol: Integer; stdcall;
    function GetRow: Integer; stdcall;
    function CanEdit: Boolean; stdcall;
    function AddTypedColumn(FKind: Integer; const FHeader: WideString;
      FWidth: Single): Integer; stdcall;
    function AddImageFromFile(const FFileName: WideString): Integer; stdcall;
    function IsVisible: Boolean; stdcall;
    function GetTag: Integer; stdcall;
    function GetLeft: Single; stdcall;
    function GetTop: Single; stdcall;
    function GetHeight: Single; stdcall;
    function GetWidth: Single; stdcall;
    function GetObject: TFmxObject; stdcall;
    procedure OnClick(Event: TNotifyEvent); stdcall;
    procedure OnMouseDown(Event: TMouseEvent); stdcall;
    procedure OnMouseEnter(Event: TNotifyEvent); stdcall;
    procedure OnMouseLeave(Event: TNotifyEvent); stdcall;
    procedure OnMouseUp(Event: TMouseEvent); stdcall;
    procedure OnSelChanged(Event: TNotifyEvent); stdcall;
    procedure OnCellClick(Event: TGridCellEvent); stdcall;
    procedure OnCellDblClick(Event: TGridCellEvent); stdcall;
    procedure OnEditingDone(Event: TGridCellEvent); stdcall;
    procedure OnDrawColumnCell(Event: TGridDrawColumnCellEvent); stdcall;
    function Handle: TFmxObject; stdcall;
  end;

// =============================================================================
// Exports
// =============================================================================
function InitStringGridHandle: FStringGrid; stdcall;

implementation

uses
  System.SysUtils,
  FMX.Grid.Style;

const
  GRID_COLUMN_TEXT = 0;
  GRID_COLUMN_CHECK = 1;
  GRID_COLUMN_PROGRESS = 2;
  GRID_COLUMN_POPUP = 3;
  GRID_COLUMN_DATETIME = 4;
  GRID_COLUMN_DATE = 5;
  GRID_COLUMN_TIME = 6;
  GRID_COLUMN_CURRENCY = 7;
  GRID_COLUMN_FLOAT = 8;
  GRID_COLUMN_INTEGER = 9;
  GRID_COLUMN_GLYPH = 10;

destructor TFStringGrid.Destroy;
begin
  FCellColors.Free;

  inherited;
end;

// =============================================================================
// FGrid
// =============================================================================
procedure TFStringGrid.FCreate(FParent: TFmxObject);
var
  LGrid: TStringGrid;
begin
  if (ControlGrid <> nil) or (FParent = nil) then
    Exit;

  LGrid := TStringGrid.Create(nil);
  try
    LGrid.Parent := FParent;
    ControlGrid := LGrid;

    if Assigned(FOnEditingDone) then
      LGrid.OnEditingDone := GridEditingDone;

    if Assigned(FOnCellClick) then
      LGrid.OnCellClick := GridCellClick;

    if Assigned(FOnCellDblClick) then
      LGrid.OnCellDblClick := GridCellDblClick;

    if Assigned(FOnDrawColumnCell) then
      LGrid.OnDrawColumnCell := GridDrawColumnCell;
  except
    ControlGrid := nil;
    LGrid.Free;

    raise;
  end;
end;

procedure TFStringGrid.Cursor(FCursor: TCursor);
begin
  if ControlGrid <> nil then
    ControlGrid.Cursor := FCursor;
end;

procedure TFStringGrid.Left(FLeft: Single);
begin
  if ControlGrid <> nil then
    ControlGrid.Position.X := FLeft;
end;

procedure TFStringGrid.Top(FTop: Single);
begin
  if ControlGrid <> nil then
    ControlGrid.Position.Y := FTop;
end;

procedure TFStringGrid.Height(FHeight: Single);
begin
  if ControlGrid <> nil then
    ControlGrid.Height := FHeight;
end;

procedure TFStringGrid.Width(FWidth: Single);
begin
  if ControlGrid <> nil then
    ControlGrid.Width := FWidth;
end;

procedure TFStringGrid.SetBounds(FLeft, FTop, FWidth, FHeight: Single);
begin
  if ControlGrid <> nil then
    ControlGrid.SetBounds(FLeft, FTop, FWidth, FHeight);
end;

procedure TFStringGrid.Position(X, Y: Single);
begin
  if ControlGrid <> nil then
  begin
    ControlGrid.Position.X := X;
    ControlGrid.Position.Y := Y;
  end;
end;

procedure TFStringGrid.Align(Al: TAlignLayout);
begin
  if ControlGrid <> nil then
    ControlGrid.Align := Al;
end;

procedure TFStringGrid.Margins(FLeft, FTop, FRight, FBottom: Single);
begin
  if ControlGrid <> nil then
  begin
    ControlGrid.Margins.Left := FLeft;
    ControlGrid.Margins.Top := FTop;
    ControlGrid.Margins.Right := FRight;
    ControlGrid.Margins.Bottom := FBottom;
  end;
end;

procedure TFStringGrid.Padding(FLeft, FTop, FRight, FBottom: Single);
begin
  if ControlGrid <> nil then
  begin
    ControlGrid.Padding.Left := FLeft;
    ControlGrid.Padding.Top := FTop;
    ControlGrid.Padding.Right := FRight;
    ControlGrid.Padding.Bottom := FBottom;
  end;
end;

procedure TFStringGrid.SetHint(const FText: WideString);
begin
  if ControlGrid <> nil then
  begin
    ControlGrid.ShowHint := True;
    ControlGrid.Hint := string(FText);
  end;
end;

procedure TFStringGrid.SetClipChildren(FValue: Boolean);
begin
  if ControlGrid <> nil then
    ControlGrid.ClipChildren := FValue;
end;

procedure TFStringGrid.SetClipParent(FValue: Boolean);
begin
  if ControlGrid <> nil then
    ControlGrid.ClipParent := FValue;
end;

procedure TFStringGrid.BringToFront;
begin
  if ControlGrid <> nil then
    ControlGrid.BringToFront;
end;

procedure TFStringGrid.SendToBack;
begin
  if ControlGrid <> nil then
    ControlGrid.SendToBack;
end;

procedure TFStringGrid.SetTag(FTag: Integer);
begin
  if ControlGrid <> nil then
    ControlGrid.Tag := FTag;
end;

procedure TFStringGrid.CanFocus(FValue: Boolean);
begin
  if ControlGrid <> nil then
    ControlGrid.CanFocus := FValue;
end;

procedure TFStringGrid.SetFocus;
begin
  if ControlGrid <> nil then
    ControlGrid.SetFocus;
end;

procedure TFStringGrid.Opacity(FOpacity: Single);
begin
  if ControlGrid <> nil then
    ControlGrid.Opacity := FOpacity;
end;

procedure TFStringGrid.RotationAngle(FValue: Single);
begin
  if ControlGrid <> nil then
    ControlGrid.RotationAngle := FValue;
end;

procedure TFStringGrid.RotationCenter(X, Y: Single);
begin
  if ControlGrid <> nil then
  begin
    ControlGrid.RotationCenter.X := X;
    ControlGrid.RotationCenter.Y := Y;
  end;
end;

procedure TFStringGrid.Enabled(FEnabled: Boolean);
begin
  if ControlGrid <> nil then
    ControlGrid.Enabled := FEnabled;
end;

procedure TFStringGrid.Visible(FVisible: Boolean);
begin
  if ControlGrid <> nil then
    ControlGrid.Visible := FVisible;
end;

procedure TFStringGrid.HitTest(FEnabled: Boolean);
begin
  if ControlGrid <> nil then
    ControlGrid.HitTest := FEnabled;
end;

procedure TFStringGrid.StyleLookUp(FStyle: WideString);
begin
  if ControlGrid <> nil then
    ControlGrid.StyleLookUp := string(FStyle);
end;

procedure TFStringGrid.RowCount(FCount: Integer);
begin
  if (ControlGrid <> nil) and (FCount >= 0) then
    ControlGrid.RowCount := FCount;
end;

function TFStringGrid.GetRowCount: Integer;
begin
  if ControlGrid <> nil then
    Result := ControlGrid.RowCount
  else
    Result := 0;
end;

procedure TFStringGrid.RowHeight(FHeight: Single);
begin
  if (ControlGrid <> nil) and (FHeight >= 0) then
    ControlGrid.RowHeight := FHeight;
end;

function TFStringGrid.GetRowHeight: Single;
begin
  if ControlGrid <> nil then
    Result := ControlGrid.RowHeight
  else
    Result := 0;
end;

function TFStringGrid.AddColumn(const FHeader: WideString;
  FWidth: Single): Integer;
begin
  Result := AddTypedColumn(GRID_COLUMN_TEXT, FHeader, FWidth);
end;

function TFStringGrid.AddTypedColumn(FKind: Integer; const FHeader: WideString;
  FWidth: Single): Integer;
var
  LColumnClass: TColumnClass;
  LColumn: TColumn;
begin
  Result := -1;

  if (ControlGrid = nil) or (FWidth < 0) then
    Exit;

  LColumnClass := nil;
  case FKind of
    GRID_COLUMN_TEXT:
      LColumnClass := TStringColumn;
    GRID_COLUMN_CHECK:
      LColumnClass := TCheckColumn;
    GRID_COLUMN_PROGRESS:
      LColumnClass := TProgressColumn;
    GRID_COLUMN_POPUP:
      LColumnClass := TPopupColumn;
    GRID_COLUMN_DATETIME:
      LColumnClass := TDateTimeColumn;
    GRID_COLUMN_DATE:
      LColumnClass := TDateColumn;
    GRID_COLUMN_TIME:
      LColumnClass := TTimeColumn;
    GRID_COLUMN_CURRENCY:
      LColumnClass := TCurrencyColumn;
    GRID_COLUMN_FLOAT:
      LColumnClass := TFloatColumn;
    GRID_COLUMN_INTEGER:
      LColumnClass := TIntegerColumn;
    GRID_COLUMN_GLYPH:
      LColumnClass := TGlyphColumn;
  end;

  if LColumnClass = nil then
    Exit;

  LColumn := LColumnClass.Create(ControlGrid);
  try
    LColumn.Parent := ControlGrid;
    LColumn.Header := string(FHeader);

    if FWidth > 0 then
      LColumn.Width := FWidth;

    Result := ControlGrid.Model.IndexOfColumn(LColumn);
  except
    LColumn.Parent := nil;
    LColumn.Free;

    raise;
  end;
end;

procedure TFStringGrid.ClearColumns;
begin
  if ControlGrid = nil then
    Exit;

  ControlGrid.OnDrawColumnBackground := nil;

  ControlGrid.ClearColumns;

  if FCellColors <> nil then
    FCellColors.Clear;

  ControlGrid.Repaint;
end;

function TFStringGrid.GetColumnCount: Integer;
begin
  if ControlGrid <> nil then
    Result := ControlGrid.ColumnCount
  else
    Result := 0;
end;

procedure TFStringGrid.SetColumnHeader(FIndex: Integer;
  const FHeader: WideString);
begin
  if (ControlGrid <> nil) and (FIndex >= 0) and
    (FIndex < ControlGrid.ColumnCount) then
    ControlGrid.Columns[FIndex].Header := string(FHeader);
end;

function TFStringGrid.GetColumnHeader(FIndex: Integer): WideString;
begin
  Result := '';

  if (ControlGrid <> nil) and (FIndex >= 0) and
    (FIndex < ControlGrid.ColumnCount) then
    Result := ControlGrid.Columns[FIndex].Header;
end;

procedure TFStringGrid.SetColumnWidth(FIndex: Integer; FWidth: Single);
begin
  if (ControlGrid <> nil) and (FIndex >= 0) and
    (FIndex < ControlGrid.ColumnCount) and (FWidth >= 0) then
    ControlGrid.Columns[FIndex].Width := FWidth;
end;

function TFStringGrid.GetColumnWidth(FIndex: Integer): Single;
begin
  Result := 0;

  if (ControlGrid <> nil) and (FIndex >= 0) and
    (FIndex < ControlGrid.ColumnCount) then
    Result := ControlGrid.Columns[FIndex].Width;
end;

procedure TFStringGrid.SetColumnReadOnly(FIndex: Integer; FValue: Boolean);
begin
  if (ControlGrid <> nil) and (FIndex >= 0) and
    (FIndex < ControlGrid.ColumnCount) then
    ControlGrid.Columns[FIndex].ReadOnly := FValue;
end;

procedure TFStringGrid.SetProgressRange(FIndex: Integer; FMin, FMax: Single);
var
  LColumn: TColumn;
begin
  if (ControlGrid = nil) or (FIndex < 0) or (FIndex >= ControlGrid.ColumnCount)
    or (FMax <= FMin) then
    Exit;

  LColumn := ControlGrid.Columns[FIndex];

  if LColumn is TProgressColumn then
  begin
    TProgressColumn(LColumn).Min := FMin;
    TProgressColumn(LColumn).Max := FMax;
  end;
end;

procedure TFStringGrid.SetNumberFormat(FIndex, FDecimalDigits: Integer;
  FShowThousandSeparator: Boolean);
var
  LColumn: TColumn;
begin
  if (ControlGrid = nil) or (FIndex < 0) or (FIndex >= ControlGrid.ColumnCount)
    or (FDecimalDigits < 0) then
    Exit;

  LColumn := ControlGrid.Columns[FIndex];

  if LColumn is TCustomNumberColumn then
  begin
    TCustomNumberColumn(LColumn).DecimalDigits := FDecimalDigits;
    TCustomNumberColumn(LColumn).ShowThousandSeparator :=
      FShowThousandSeparator;
  end;
end;

procedure TFStringGrid.AddPopupItem(FIndex: Integer; const FText: WideString);
var
  LColumn: TColumn;
begin
  if (ControlGrid = nil) or (FIndex < 0) or (FIndex >= ControlGrid.ColumnCount)
  then
    Exit;

  LColumn := ControlGrid.Columns[FIndex];

  if LColumn is TPopupColumn then
    TPopupColumn(LColumn).Items.Add(string(FText));
end;

procedure TFStringGrid.ClearPopupItems(FIndex: Integer);
var
  LColumn: TColumn;
begin
  if (ControlGrid = nil) or (FIndex < 0) or (FIndex >= ControlGrid.ColumnCount)
  then
    Exit;

  LColumn := ControlGrid.Columns[FIndex];

  if LColumn is TPopupColumn then
    TPopupColumn(LColumn).Items.Clear;
end;

function TFStringGrid.AddImageFromFile(const FFileName: WideString): Integer;
var
  LSourceName: string;
begin
  Result := -1;

  if (ControlGrid = nil) or (FFileName = '') then
    Exit;

  if not FileExists(string(FFileName)) then
    raise Exception.CreateFmt('Grid image file not found: %s',
      [string(FFileName)]);

  if FImageList = nil then
  begin
    FImageList := TImageList.Create(ControlGrid);
    ControlGrid.Images := FImageList;
  end;

  LSourceName := 'FMXBridgeGridImage' + IntToStr(FImageCount);

  Result := FImageList.AddOrSet(LSourceName, [1.0], [string(FFileName)]);

  if Result < 0 then
    raise Exception.CreateFmt
      ('FMX TImageList did not create an image index for: %s',
      [string(FFileName)]);

  if not FImageList.BitmapExists(Result) then
    raise Exception.CreateFmt('FMX TImageList image is empty or invalid: %s',
      [string(FFileName)]);

  Inc(FImageCount);
  FImageList.UpdateImmediately;
  ControlGrid.Repaint;
end;

procedure TFStringGrid.SetGlyphCell(FCol, FRow, FImageIndex: Integer);
begin
  if (ControlGrid <> nil) and (FImageList <> nil) and (FCol >= 0) and
    (FCol < ControlGrid.ColumnCount) and (FRow >= 0) and
    (FRow < ControlGrid.RowCount) and (FImageIndex >= 0) and
    (FImageIndex < FImageList.Destination.Count) and
    (ControlGrid.Columns[FCol] is TGlyphColumn) then
    ControlGrid.Cells[FCol, FRow] := IntToStr(FImageIndex);
end;

function TFStringGrid.CellColorKey(ACol, ARow: Integer): Int64;
begin
  Result := (Int64(ARow) shl 32) or Int64(Cardinal(ACol));
end;

procedure TFStringGrid.SetCellColor(ACol, ARow: Integer; AColor: TAlphaColor);
begin
  if (ControlGrid = nil) or (ACol < 0) or (ACol >= ControlGrid.ColumnCount) or
    (ARow < 0) or (ARow >= ControlGrid.RowCount) then
    Exit;

  if FCellColors = nil then
    FCellColors := TDictionary<Int64, TAlphaColor>.Create;

  FCellColors.AddOrSetValue(CellColorKey(ACol, ARow), AColor);
  ControlGrid.OnDrawColumnBackground := GridDrawColumnBackground;
  ControlGrid.Repaint;
end;

procedure TFStringGrid.ClearCellColor(ACol, ARow: Integer);
begin
  if (ControlGrid = nil) or (FCellColors = nil) or (ACol < 0) or
    (ACol >= ControlGrid.ColumnCount) or (ARow < 0) or
    (ARow >= ControlGrid.RowCount) then
    Exit;

  if FCellColors.ContainsKey(CellColorKey(ACol, ARow)) then
  begin
    FCellColors.Remove(CellColorKey(ACol, ARow));

    if FCellColors.Count = 0 then
      ControlGrid.OnDrawColumnBackground := nil;

    ControlGrid.Repaint;
  end;
end;

procedure TFStringGrid.GridDrawColumnBackground(Sender: TObject;
  const Canvas: TCanvas; const Column: TColumn; const Bounds: TRectF;
  const Row: Integer; const Value: TValue; const State: TGridDrawStates);
var
  LCol: Integer;
  LColor: TAlphaColor;
  LCanvasState: TCanvasSaveState;
begin
  if (ControlGrid = nil) or (FCellColors = nil) or (Column = nil) then
    Exit;

  LCol := ControlGrid.Model.IndexOfColumn(Column);

  if (LCol < 0) or not FCellColors.TryGetValue(CellColorKey(LCol, Row), LColor)
  then
    Exit;

  LCanvasState := Canvas.SaveState;
  try
    Canvas.Fill.Kind := TBrushKind.Solid;
    Canvas.Fill.Color := LColor;
    Canvas.FillRect(Bounds, 0, 0, [], 1.0);
  finally
    Canvas.RestoreState(LCanvasState);
  end;
end;

procedure TFStringGrid.SetCell(FCol, FRow: Integer; const FText: WideString);
begin
  if (ControlGrid <> nil) and (FCol >= 0) and (FCol < ControlGrid.ColumnCount)
    and (FRow >= 0) and (FRow < ControlGrid.RowCount) then
    ControlGrid.Cells[FCol, FRow] := string(FText);
end;

function TFStringGrid.GetCell(FCol, FRow: Integer): WideString;
begin
  Result := '';

  if (ControlGrid <> nil) and (FCol >= 0) and (FCol < ControlGrid.ColumnCount)
    and (FRow >= 0) and (FRow < ControlGrid.RowCount) then
    Result := ControlGrid.Cells[FCol, FRow];
end;

procedure TFStringGrid.SelectCell(FCol, FRow: Integer);
begin
  if (ControlGrid <> nil) and (FCol >= 0) and (FCol < ControlGrid.ColumnCount)
    and (FRow >= 0) and (FRow < ControlGrid.RowCount) then
    ControlGrid.SelectCell(FCol, FRow);
end;

function TFStringGrid.GetCol: Integer;
begin
  if ControlGrid <> nil then
    Result := ControlGrid.Col
  else
    Result := -1;
end;

function TFStringGrid.GetRow: Integer;
begin
  if ControlGrid <> nil then
    Result := ControlGrid.Row
  else
    Result := -1;
end;

function TFStringGrid.CanEdit: Boolean;
begin
  Result := (ControlGrid <> nil) and ControlGrid.CanEdit;
end;

procedure TFStringGrid.SetGridOption(const AOption: TGridOption;
  const AValue: Boolean);
begin
  if ControlGrid = nil then
    Exit;

  if AValue then
    ControlGrid.Options := ControlGrid.Options + [AOption]
  else
    ControlGrid.Options := ControlGrid.Options - [AOption];
end;

procedure TFStringGrid.ReadOnly(FValue: Boolean);
begin
  if ControlGrid <> nil then
    ControlGrid.ReadOnly := FValue;
end;

procedure TFStringGrid.AlternatingRowBackground(FValue: Boolean);
begin
  SetGridOption(TGridOption.AlternatingRowBackground, FValue);
end;

procedure TFStringGrid.ColLines(FValue: Boolean);
begin
  SetGridOption(TGridOption.ColLines, FValue);
end;

procedure TFStringGrid.RowLines(FValue: Boolean);
begin
  SetGridOption(TGridOption.RowLines, FValue);
end;

procedure TFStringGrid.RowSelect(FValue: Boolean);
begin
  SetGridOption(TGridOption.RowSelect, FValue);
end;

procedure TFStringGrid.AlwaysShowSelection(FValue: Boolean);
begin
  SetGridOption(TGridOption.AlwaysShowSelection, FValue);
end;

procedure TFStringGrid.ShowHeader(FValue: Boolean);
begin
  SetGridOption(TGridOption.Header, FValue);
end;

procedure TFStringGrid.AllowColumnResize(FValue: Boolean);
begin
  SetGridOption(TGridOption.ColumnResize, FValue);
end;

procedure TFStringGrid.AllowColumnMove(FValue: Boolean);
begin
  SetGridOption(TGridOption.ColumnMove, FValue);
end;

procedure TFStringGrid.BeginUpdate;
begin
  if ControlGrid <> nil then
    ControlGrid.BeginUpdate;
end;

procedure TFStringGrid.EndUpdate;
begin
  if ControlGrid <> nil then
    ControlGrid.EndUpdate;
end;

function TFStringGrid.IsVisible: Boolean;
begin
  Result := (ControlGrid <> nil) and ControlGrid.Visible;
end;

function TFStringGrid.GetTag: Integer;
begin
  if ControlGrid <> nil then
    Result := ControlGrid.Tag
  else
    Result := 0;
end;

function TFStringGrid.GetLeft: Single;
begin
  if ControlGrid <> nil then
    Result := ControlGrid.Position.X
  else
    Result := 0;
end;

function TFStringGrid.GetTop: Single;
begin
  if ControlGrid <> nil then
    Result := ControlGrid.Position.Y
  else
    Result := 0;
end;

function TFStringGrid.GetHeight: Single;
begin
  if ControlGrid <> nil then
    Result := ControlGrid.Height
  else
    Result := 0;
end;

function TFStringGrid.GetWidth: Single;
begin
  if ControlGrid <> nil then
    Result := ControlGrid.Width
  else
    Result := 0;
end;

function TFStringGrid.GetObject: TFmxObject;
begin
  Result := ControlGrid;
end;

procedure TFStringGrid.OnClick(Event: TNotifyEvent);
begin
  if ControlGrid <> nil then
    ControlGrid.OnClick := Event;
end;

procedure TFStringGrid.OnMouseDown(Event: TMouseEvent);
begin
  if ControlGrid <> nil then
    ControlGrid.OnMouseDown := Event;
end;

procedure TFStringGrid.OnMouseEnter(Event: TNotifyEvent);
begin
  if ControlGrid <> nil then
    ControlGrid.OnMouseEnter := Event;
end;

procedure TFStringGrid.OnMouseLeave(Event: TNotifyEvent);
begin
  if ControlGrid <> nil then
    ControlGrid.OnMouseLeave := Event;
end;

procedure TFStringGrid.OnMouseUp(Event: TMouseEvent);
begin
  if ControlGrid <> nil then
    ControlGrid.OnMouseUp := Event;
end;

procedure TFStringGrid.OnSelChanged(Event: TNotifyEvent);
begin
  if ControlGrid <> nil then
    ControlGrid.OnSelChanged := Event;
end;

procedure TFStringGrid.OnEditingDone(Event: TGridCellEvent);
begin
  FOnEditingDone := Event;

  if ControlGrid <> nil then
  begin
    if Assigned(Event) then
      ControlGrid.OnEditingDone := GridEditingDone
    else
      ControlGrid.OnEditingDone := nil;
  end;
end;

procedure TFStringGrid.OnCellClick(Event: TGridCellEvent);
begin
  FOnCellClick := Event;

  if ControlGrid <> nil then
  begin
    if Assigned(Event) then
      ControlGrid.OnCellClick := GridCellClick
    else
      ControlGrid.OnCellClick := nil;
  end;
end;

procedure TFStringGrid.OnCellDblClick(Event: TGridCellEvent);
begin
  FOnCellDblClick := Event;

  if ControlGrid <> nil then
  begin
    if Assigned(Event) then
      ControlGrid.OnCellDblClick := GridCellDblClick
    else
      ControlGrid.OnCellDblClick := nil;
  end;
end;

procedure TFStringGrid.GridEditingDone(Sender: TObject;
  const ACol, ARow: Integer);
begin
  if Assigned(FOnEditingDone) then
    FOnEditingDone(Sender, ACol, ARow);
end;

procedure TFStringGrid.GridCellClick(const Column: TColumn; const Row: Integer);
var
  LCol: Integer;
begin
  if (ControlGrid = nil) or not Assigned(FOnCellClick) then
    Exit;

  LCol := ControlGrid.Model.IndexOfColumn(Column);

  if LCol >= 0 then
    FOnCellClick(ControlGrid, LCol, Row);
end;

procedure TFStringGrid.GridCellDblClick(const Column: TColumn;
  const Row: Integer);
var
  LCol: Integer;
begin
  if (ControlGrid = nil) or not Assigned(FOnCellDblClick) then
    Exit;

  LCol := ControlGrid.Model.IndexOfColumn(Column);

  if LCol >= 0 then
    FOnCellDblClick(ControlGrid, LCol, Row);
end;

procedure TFStringGrid.OnDrawColumnCell(Event: TGridDrawColumnCellEvent);
begin
  FOnDrawColumnCell := Event;

  if ControlGrid <> nil then
  begin
    if Assigned(Event) then
      ControlGrid.OnDrawColumnCell := GridDrawColumnCell
    else
      ControlGrid.OnDrawColumnCell := nil;
  end;
end;

procedure TFStringGrid.GridDrawColumnCell(Sender: TObject; const Canvas: TCanvas;
  const Column: TColumn; const Bounds: TRectF; const Row: Integer;
  const Value: TValue; const State: TGridDrawStates);
var
  LCol: Integer;
  LPreviousCanvas: TCanvas;
begin
  if (ControlGrid = nil) or (Column = nil) or not Assigned(FOnDrawColumnCell)
  then
    Exit;

  LCol := ControlGrid.Model.IndexOfColumn(Column);

  if LCol < 0 then
    Exit;

  LPreviousCanvas := FCurrentCanvas;

  FCurrentCanvas := Canvas;
  try
    FOnDrawColumnCell(ControlGrid, LCol, Row, WideString(Value.ToString),
      Bounds.Left, Bounds.Top, Bounds.Right, Bounds.Bottom, State);
  finally
    FCurrentCanvas := LPreviousCanvas;
  end;
end;

procedure TFStringGrid.CanvasFillRect(ALeft, ATop, ARight, ABottom: Single;
  AColor: TAlphaColor);
var
  LCanvasState: TCanvasSaveState;
begin
  if FCurrentCanvas = nil then
    Exit;

  LCanvasState := FCurrentCanvas.SaveState;
  try
    FCurrentCanvas.Fill.Kind := TBrushKind.Solid;
    FCurrentCanvas.Fill.Color := AColor;
    FCurrentCanvas.FillRect(TRectF.Create(ALeft, ATop, ARight, ABottom), 0,
      0, [], 1.0);
  finally
    FCurrentCanvas.RestoreState(LCanvasState);
  end;
end;

procedure TFStringGrid.CanvasDrawLine(X1, Y1, X2, Y2: Single;
  AColor: TAlphaColor; AWidth: Single);
var
  LCanvasState: TCanvasSaveState;
begin
  if (FCurrentCanvas = nil) or (AWidth <= 0) then
    Exit;

  LCanvasState := FCurrentCanvas.SaveState;
  try
    FCurrentCanvas.Stroke.Kind := TBrushKind.Solid;
    FCurrentCanvas.Stroke.Color := AColor;
    FCurrentCanvas.Stroke.Thickness := AWidth;
    FCurrentCanvas.DrawLine(TPointF.Create(X1, Y1),
      TPointF.Create(X2, Y2), 1.0);
  finally
    FCurrentCanvas.RestoreState(LCanvasState);
  end;
end;

procedure TFStringGrid.CanvasDrawRect(ALeft, ATop, ARight, ABottom: Single;
  AColor: TAlphaColor; AWidth: Single);
var
  LCanvasState: TCanvasSaveState;
begin
  if (FCurrentCanvas = nil) or (AWidth <= 0) then
    Exit;

  LCanvasState := FCurrentCanvas.SaveState;
  try
    FCurrentCanvas.Stroke.Kind := TBrushKind.Solid;
    FCurrentCanvas.Stroke.Color := AColor;
    FCurrentCanvas.Stroke.Thickness := AWidth;
    FCurrentCanvas.DrawRect(TRectF.Create(ALeft, ATop, ARight, ABottom), 0,
      0, [], 1.0);
  finally
    FCurrentCanvas.RestoreState(LCanvasState);
  end;
end;

procedure TFStringGrid.ColumnMove(FValue: Boolean);
begin
  AllowColumnMove(FValue);
end;

procedure TFStringGrid.ColumnResize(FValue: Boolean);
begin
  AllowColumnResize(FValue);
end;

procedure TFStringGrid.ColumnWidth(FCol: Integer; FWidth: Single);
begin
  SetColumnWidth(FCol, FWidth);
end;

procedure TFStringGrid.ColumnHeader(FCol: Integer; const FText: WideString);
begin
  SetColumnHeader(FCol, FText);
end;

procedure TFStringGrid.ColumnReadOnly(FCol: Integer; FValue: Boolean);
begin
  SetColumnReadOnly(FCol, FValue);
end;

function TFStringGrid.Handle: TFmxObject;
begin
  Result := ControlGrid;
end;

// =============================================================================
// Exports
// =============================================================================
function InitStringGridHandle: FStringGrid;
begin
  Result := TFStringGrid.Create;
end;

exports
  InitStringGridHandle;

end.
