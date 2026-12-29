
unit FMXBridge.Extract;

interface

uses
  Winapi.Windows;

// =============================================================================
// FAExtract
// =============================================================================
type
  TFAExtractProgress = packed record
    State: Integer;
    Stage: Integer;
    ArchiveIndex: Integer;
    ArchiveCount: Integer;
    TotalFiles: Int64;
    TotalBytes: Int64;
    ProcessedBytes: Int64;
    ArchiveBytes: Int64;
    ArchiveWritten: Int64;
    OverallPercent: Extended;
    ArchivePercent: Extended;
    CurrentSpeedBytesPerSec: Extended;
    AverageSpeedBytesPerSec: Extended;
    RemainingSeconds: Int64;
    ProcessedFiles: Int64;
    ArchiveFileCount: Int64;
    ArchiveProcessedFiles: Int64;
  end;

  TFAExtractArchiveInfo = packed record
    OriginalSize: Int64;
    CompressedSize: Int64;
    FileCount: Int64;
  end;

  TFAExtractProgressEvent = procedure of object;

  FFAExtract = interface(IUnknown)
    ['{3C62957E-BC3C-4B88-A87E-CF81C955B1F6}']
    function AddArchive(const ArchiveName, Password: WideString)
      : Integer; stdcall;
    function AddArchiveFolder(const ArchiveName, Password, FolderInArchive
      : WideString): Integer; stdcall;
    function ClearArchives: Integer; stdcall;
    function GetArchiveCount: Integer; stdcall;
    function ExtractAll(const OutputDirectory, WorkDirectory: WideString;
      Callback: TFAExtractProgressEvent): Integer; stdcall;
    function GetProgress(var Progress: TFAExtractProgress): Integer; stdcall;
    function GetCurrentArchive: WideString; stdcall;
    function GetCurrentFile: WideString; stdcall;
    function GetState: Integer; stdcall;
    function GetErrorCode: Integer; stdcall;
    function GetErrorMessage: WideString; stdcall;
    function GetVersion: WideString; stdcall;
    procedure Cancel; stdcall;
    procedure Shutdown; stdcall;
    procedure Pause; stdcall;
    procedure Resume; stdcall;
    function IsPaused: Boolean; stdcall;
    function GetArchiveInfo(Index: Integer; var Info: TFAExtractArchiveInfo)
      : Integer; stdcall;
    function GetCompletedFileCount: Integer; stdcall;
    function GetCompletedFile(Index: Integer): WideString; stdcall;
  end;

  TFALock = record
  private
    FSection: TRTLCriticalSection;
  public
    procedure Init;
    procedure Done;
    procedure Enter;
    procedure Leave;
  end;

  TFAExtract = class(TInterfacedObject, FFAExtract)
  private
    FLock: TFALock;
    FArchives: array of string;
    FArchivePasswords: array of string;
    FArchiveFolders: array of string;
    FArchiveInfo: array of TFAExtractArchiveInfo;
    FArchiveInfoReady: array of Boolean;
    FCurrentFileActive: Boolean;
    FCurrentFileRemaining: Int64;
    FLastUnarcWrite: Int64;
    FWorkerHandle: THandle;
    FWorkerId: TThreadID;
    FProgress: TFAExtractProgress;
    FProgressSerial: UInt64;
    FLastCallbackSerial: UInt64;
    FCurrentArchive: string;
    FCurrentFile: string;
    FCompletedFiles: array of string;
    FOutputDirectory: string;
    FWorkDirectory: string;
    FCallback: TFAExtractProgressEvent;
    FErrorCode: Integer;
    FErrorMessage: string;
    FVersion: string;
    FModule: HMODULE;
    FModuleDirectory: string;
    FUnarcRun: Pointer;
    FUnarcErrorString: Pointer;
    FUnarcVersion: Pointer;
    FUnarcCleanup: Pointer;
    FScanOriginalSize: Int64;
    FScanCompressedSize: Int64;
    FScanFileCount: Int64;
    FCompletedBytes: Int64;
    FCancelRequested: Integer;
    FPauseRequested: Integer;
    FPauseEvent: THandle;
    FSpeedStartedTick: UInt64;
    FSpeedLastSampleTick: UInt64;
    FSpeedLastSampleBytes: Int64;
    FSpeedPausedMilliseconds: UInt64;
    FSpeedPauseStartedTick: UInt64;
    FSpeedInitialized: Boolean;
    FSpeedHasSample: Boolean;
    FSpeedPauseActive: Boolean;
    FUserCancelled: Integer;
    FCallbackFailed: Integer;
    FShuttingDown: Boolean;

    function LoadUnarc: Boolean;
    function RunUnarc(const Args: array of string;
      const FolderInArchive: string = ''): Integer;
    function AddArchiveInternal(const ArchiveName, Password, FolderInArchive
      : WideString): Integer;
    function HandleUnarcEvent(const What: PAnsiChar; Param1, Param2: Int64;
      Str: PAnsiChar; StrCap: NativeUInt): Integer;
    procedure RunQueue;
    procedure SetProgressState(AState, AStage, AArchiveIndex: Integer;
      const AArchiveName: string; AArchiveSize: Int64);
    procedure SetFailure(AErrorCode: Integer; const AMessage: string);
    procedure SetCancelled;
    procedure FinishFromUnarcCode(AResultCode: Integer);
    procedure FailFromCallback(const AMessage: string);
    procedure UpdatePercentages_NoLock;
    procedure UpdateSpeed_NoLock(ANow: UInt64; ForceSample: Boolean);
    procedure MarkProgressChanged_NoLock;
    procedure NotifyProgress;
    function IsCancelRequested: Boolean;
    function WaitWhilePaused: Boolean;
    function WorkerFinished: Boolean;
    function GetUnarcErrorText(AErrorCode: Integer): string;
    function GetResultCode: Integer;
    procedure CancelInternal(AUserRequest: Boolean);
    procedure AddCompletedFile_NoLock(const FileName: string);
  public
    constructor Create;
    destructor Destroy; override;

    function AddArchive(const ArchiveName, Password: WideString)
      : Integer; stdcall;
    function AddArchiveFolder(const ArchiveName, Password, FolderInArchive
      : WideString): Integer; stdcall;
    function ClearArchives: Integer; stdcall;
    function GetArchiveCount: Integer; stdcall;
    function ExtractAll(const OutputDirectory, WorkDirectory: WideString;
      Callback: TFAExtractProgressEvent): Integer; stdcall;
    function GetProgress(var Progress: TFAExtractProgress): Integer; stdcall;
    function GetCurrentArchive: WideString; stdcall;
    function GetCurrentFile: WideString; stdcall;
    function GetState: Integer; stdcall;
    function GetErrorCode: Integer; stdcall;
    function GetErrorMessage: WideString; stdcall;
    function GetVersion: WideString; stdcall;
    procedure Cancel; stdcall;
    procedure Shutdown; stdcall;
    procedure Pause; stdcall;
    procedure Resume; stdcall;
    function IsPaused: Boolean; stdcall;
    function GetArchiveInfo(Index: Integer; var Info: TFAExtractArchiveInfo)
      : Integer; stdcall;
    function GetCompletedFileCount: Integer; stdcall;
    function GetCompletedFile(Index: Integer): WideString; stdcall;
  end;

const
  FAEXTRACT_OK = 0;

  FAEXTRACT_RESULT_SUCCESS = 0;
  FAEXTRACT_RESULT_CANCELLED = 1;
  FAEXTRACT_RESULT_FAILED = 2;

  FAEXTRACT_STATE_IDLE = 0;
  FAEXTRACT_STATE_PREPARING = 1;
  FAEXTRACT_STATE_EXTRACTING = 2;
  FAEXTRACT_STATE_COMPLETED = 3;
  FAEXTRACT_STATE_CANCELLED = 4;
  FAEXTRACT_STATE_FAILED = 5;
  FAEXTRACT_STATE_PAUSED = 6;

  FAEXTRACT_STAGE_NONE = 0;
  FAEXTRACT_STAGE_PREPARING = 1;
  FAEXTRACT_STAGE_EXTRACTING = 2;
  FAEXTRACT_STAGE_FINISHED = 3;

  FAEXTRACT_ERR_NO_ARCHIVES = -10001;
  FAEXTRACT_ERR_INVALID_STATE = -10002;
  FAEXTRACT_ERR_DLL_LOAD = -10003;
  FAEXTRACT_ERR_DLL_EXPORT = -10004;
  FAEXTRACT_ERR_OUTPUT_DIRECTORY = -10005;
  FAEXTRACT_ERR_THREAD = -10006;
  FAEXTRACT_ERR_PROGRESS_CALLBACK = -10007;
  FAEXTRACT_ERR_ARCHIVE_NOT_FOUND = -10008;
  FAEXTRACT_ERR_PAUSE_EVENT = -10009;
  FAEXTRACT_ERR_PASSWORD_TOO_LONG = -10010;
  FAEXTRACT_ERR_INVALID_ARCHIVE_INDEX = -10011;
  FAEXTRACT_ERR_INVALID_ARCHIVE_FOLDER = -10012;
  FAEXTRACT_ERR_WORK_DIRECTORY = -10013;

  FAEXTRACT_TIME_UNKNOWN = -1;

// =============================================================================
// Exports
// =============================================================================
function InitFAExtract: FFAExtract; stdcall;

implementation

type
  TUnarcCallback = function(const What: PAnsiChar; Param1, Param2: Int64;
    Str: PAnsiChar; StrCap: NativeUInt; UserData: Pointer): Integer; stdcall;

  TUnarcRun = function(ArgC: Integer; ArgV: Pointer; Callback: TUnarcCallback;
    UserData: Pointer): Integer; stdcall;

  TUnarcErrorString = function(ErrorCode: Integer): PAnsiChar; cdecl;
  TUnarcVersion = function: PAnsiChar; cdecl;
  TUnarcCleanup = procedure; stdcall;

  TFAError = class(TObject)
  public
    Msg: string;
    constructor Create(const AMsg: string);
  end;

const
  UNARC_OK = 0;
  UNARC_ERR_TERMINATED = -10;
  FAEXTRACT_POLL_INTERVAL = 16;
  FAEXTRACT_SPEED_UPDATE_INTERVAL = 500;
  FAEXTRACT_SPEED_SMOOTHING_MS = 2000;

  FA_WM_QUIT = $0012;
  FA_FORMAT_MESSAGE_IGNORE_INSERTS = $00000200;
  FA_FORMAT_MESSAGE_FROM_SYSTEM = $00001000;
  FA_FILE_ATTRIBUTE_DIRECTORY = $00000010;
  FA_INVALID_FILE_ATTRIBUTES = DWORD($FFFFFFFF);

function FAGetEnvironmentVariableW(Name, Buffer: PWideChar; Size: DWORD): DWORD;
  stdcall; external 'kernel32.dll' name 'GetEnvironmentVariableW';

function FASetEnvironmentVariableW(Name, Value: PWideChar): BOOL; stdcall;
  external 'kernel32.dll' name 'SetEnvironmentVariableW';

function FAGetFileAttributesW(lpFileName: PWideChar): DWORD; stdcall;
  external 'kernel32.dll' name 'GetFileAttributesW';

function FACreateDirectoryW(lpPathName: PWideChar;
  lpSecurityAttributes: Pointer): BOOL; stdcall;
  external 'kernel32.dll' name 'CreateDirectoryW';

function FAGetFullPathNameW(lpFileName: PWideChar; nBufferLength: DWORD;
  lpBuffer: PWideChar; lpFilePart: Pointer): DWORD; stdcall;
  external 'kernel32.dll' name 'GetFullPathNameW';

function FAFormatMessageW(dwFlags: DWORD; lpSource: Pointer;
  dwMessageId, dwLanguageId: DWORD; lpBuffer: PWideChar; nSize: DWORD;
  Arguments: Pointer): DWORD; stdcall;
  external 'kernel32.dll' name 'FormatMessageW';

constructor TFAError.Create(const AMsg: string);
begin
  inherited Create;
  Msg := AMsg;
end;

procedure TFALock.Init;
begin
  InitializeCriticalSection(FSection);
end;

procedure TFALock.Done;
begin
  DeleteCriticalSection(FSection);
end;

procedure TFALock.Enter;
begin
  EnterCriticalSection(FSection);
end;

procedure TFALock.Leave;
begin
  LeaveCriticalSection(FSection);
end;

function FAIntToStr(Value: Int64): string;
var
  S: ShortString;
begin
  Str(Value, S);
  Result := string(S);
end;

function FASysErrorMessage(ErrorCode: DWORD): string;
var
  Buffer: array [0 .. 511] of WideChar;
  Len: DWORD;
begin
  Len := FAFormatMessageW(FA_FORMAT_MESSAGE_FROM_SYSTEM or
    FA_FORMAT_MESSAGE_IGNORE_INSERTS, nil, ErrorCode, 0, @Buffer[0],
    Length(Buffer), nil);
  while (Len > 0) and ((Buffer[Len - 1] <= ' ') or (Buffer[Len - 1] = '.')) do
    Dec(Len);

  if Len = 0 then
    Result := 'System error code ' + FAIntToStr(ErrorCode)
  else
    SetString(Result, PWideChar(@Buffer[0]), Len);
end;

function FASameText(const A, B: string): Boolean;
var
  I: Integer;
  CA, CB: Char;
begin
  if Length(A) <> Length(B) then
    Exit(False);

  for I := 1 to Length(A) do
  begin
    CA := A[I];
    CB := B[I];
    if CA <> CB then
    begin
      if (CA >= 'A') and (CA <= 'Z') then
        CA := Char(Ord(CA) + 32);
      if (CB >= 'A') and (CB <= 'Z') then
        CB := Char(Ord(CB) + 32);
      if CA <> CB then
        Exit(False);
    end;
  end;

  Result := True;
end;

function FAIsBlank(const S: string): Boolean;
var
  I: Integer;
begin
  for I := 1 to Length(S) do
    if S[I] > ' ' then
      Exit(False);
  Result := True;
end;

function FAIncludeBackslash(const S: string): string;
begin
  Result := S;
  if (Result = '') or (Result[Length(Result)] <> '\') then
    Result := Result + '\';
end;

function FAExcludeBackslash(const S: string): string;
begin
  Result := S;
  if (Result <> '') and (Result[Length(Result)] = '\') then
    SetLength(Result, Length(Result) - 1);
end;

function FAExtractFilePath(const S: string): string;
var
  I: Integer;
begin
  I := Length(S);
  while (I > 0) and (S[I] <> '\') and (S[I] <> ':') do
    Dec(I);
  Result := Copy(S, 1, I);
end;

function FAExpandFileName(const FileName: string): string;
var
  Size, Len: DWORD;
begin
  Size := FAGetFullPathNameW(PWideChar(FileName), 0, nil, nil);
  if Size = 0 then
    Exit(FileName);

  SetLength(Result, Size);
  Len := FAGetFullPathNameW(PWideChar(FileName), Size, PWideChar(Result), nil);
  if (Len = 0) or (Len >= Size) then
    Exit(FileName);

  SetLength(Result, Len);
end;

function FAFileExists(const FileName: string): Boolean;
var
  Attr: DWORD;
begin
  Attr := FAGetFileAttributesW(PWideChar(FileName));
  Result := (Attr <> FA_INVALID_FILE_ATTRIBUTES) and
    ((Attr and FA_FILE_ATTRIBUTE_DIRECTORY) = 0);
end;

function FADirectoryExists(const Dir: string): Boolean;
var
  Attr: DWORD;
begin
  Attr := FAGetFileAttributesW(PWideChar(Dir));
  Result := (Attr <> FA_INVALID_FILE_ATTRIBUTES) and
    ((Attr and FA_FILE_ATTRIBUTE_DIRECTORY) <> 0);
end;

function FAForceDirectories(const Dir: string): Boolean;
var
  Path: string;
  I: Integer;
  Err: DWORD;
begin
  Path := Dir;
  while (Length(Path) > 0) and (Path[Length(Path)] = '\') do
    SetLength(Path, Length(Path) - 1);
  if Path = '' then
    Exit(False);

  if FADirectoryExists(Path) then
    Exit(True);

  if FACreateDirectoryW(PWideChar(Path), nil) then
    Exit(True);

  Err := GetLastError;
  if Err = ERROR_ALREADY_EXISTS then
    Exit(FADirectoryExists(Path));
  if Err <> ERROR_PATH_NOT_FOUND then
    Exit(False);

  I := Length(Path);
  while (I > 0) and (Path[I] <> '\') do
    Dec(I);
  if I <= 1 then
    Exit(False);

  if not FAForceDirectories(Copy(Path, 1, I - 1)) then
    Exit(False);

  if FACreateDirectoryW(PWideChar(Path), nil) then
    Exit(True);

  Result := FADirectoryExists(Path);
end;

function Utf8PointerToString(Value: PAnsiChar): string;
var
  S: UTF8String;
  Len: Integer;
begin
  if Value = nil then
    Exit('');

  Len := 0;
  while Value[Len] <> #0 do
    Inc(Len);

  SetString(S, Value, Len);
  Result := string(S);
end;

function CalcPercent(AValue, ATotal: Int64): Double;
begin
  if ATotal <= 0 then
    Exit(0.0);

  if AValue <= 0 then
    Exit(0.0);

  if AValue >= ATotal then
    Exit(100.0);

  Result := (Double(AValue) * 100.0) / Double(ATotal);
end;

function NormalizeArchiveFolder(const Value: string;
  out Normalized: string): Boolean;
var
  I, J: Integer;
  SegmentStart: Integer;
  Segment: string;
  IsSeparator: Boolean;
begin
  Result := False;
  Normalized := Value;

  for I := 1 to Length(Normalized) do
    if Normalized[I] = '/' then
      Normalized[I] := '\';

  if (Normalized = '') or (Pos(#0, Normalized) > 0) or
    (Pos(':', Normalized) > 0) or (Pos('*', Normalized) > 0) or
    (Pos('?', Normalized) > 0) then
    Exit;

  J := 0;
  for I := 1 to Length(Normalized) do
    if (Normalized[I] <> '\') or (J = 0) or (Normalized[J] <> '\') then
    begin
      Inc(J);
      Normalized[J] := Normalized[I];
    end;
  SetLength(Normalized, J);

  if Normalized[1] = '\' then
    Exit;

  while (Length(Normalized) > 0) and (Normalized[Length(Normalized)] = '\') do
    Delete(Normalized, Length(Normalized), 1);

  if Normalized = '' then
    Exit;

  SegmentStart := 1;
  for I := 1 to Length(Normalized) + 1 do
  begin
    IsSeparator := I > Length(Normalized);
    if not IsSeparator then
      IsSeparator := Normalized[I] = '\';

    if IsSeparator then
    begin
      Segment := Copy(Normalized, SegmentStart, I - SegmentStart);
      if (Segment = '') or (Segment = '.') or (Segment = '..') then
        Exit;
      SegmentStart := I + 1;
    end;
  end;

  Result := True;
end;

function UnarcProgressCallback(const What: PAnsiChar; Param1, Param2: Int64;
  Str: PAnsiChar; StrCap: NativeUInt; UserData: Pointer): Integer; stdcall;
var
  Owner: TFAExtract;
begin
  Result := 0;

  if UserData = nil then
    Exit;

  Owner := TFAExtract(UserData);
  try
    Result := Owner.HandleUnarcEvent(What, Param1, Param2, Str, StrCap);
  except
    on E: TFAError do
    begin
      Owner.FailFromCallback(E.Msg);
      Result := FAEXTRACT_ERR_PROGRESS_CALLBACK;
    end
    else
    begin
      Owner.FailFromCallback('Unhandled exception in unarc progress callback');
      Result := FAEXTRACT_ERR_PROGRESS_CALLBACK;
    end;
  end;
end;

function FAExtractWorkerProc(Parameter: Pointer): Integer;
var
  Owner: TFAExtract;
begin
  Result := 0;
  Owner := TFAExtract(Parameter);
  try
    Owner.RunQueue;
  except
    on E: TFAError do
      Owner.SetFailure(FAEXTRACT_ERR_THREAD, E.Msg);
    else
      Owner.SetFailure(FAEXTRACT_ERR_THREAD,
        'Unhandled exception in extraction worker');
  end;
end;

// =============================================================================
// FAExtract
// =============================================================================
constructor TFAExtract.Create;
begin
  inherited Create;

  FLock.Init;
  FModule := 0;
  FModuleDirectory := '';
  FWorkDirectory := '';
  FUnarcRun := nil;
  FUnarcErrorString := nil;
  FUnarcVersion := nil;
  FUnarcCleanup := nil;
  FWorkerHandle := 0;
  FCurrentFileActive := False;
  FCurrentFileRemaining := 0;
  FLastUnarcWrite := 0;
  FPauseRequested := 0;
  FPauseEvent := CreateEvent(nil, True, True, nil);
  FErrorCode := 0;
  FErrorMessage := '';
  FVersion := '';
  FProgress.State := FAEXTRACT_STATE_IDLE;
  FProgress.Stage := FAEXTRACT_STAGE_NONE;

  if FPauseEvent = 0 then
    SetFailure(FAEXTRACT_ERR_PAUSE_EVENT,
      'Unable to create the extraction pause event. ' +
      FASysErrorMessage(GetLastError))
  else
    LoadUnarc;
end;

function TFAExtract.LoadUnarc: Boolean;
var
  ModuleName: array [0 .. 32767] of WideChar;
  ModulePath: string;
  UnarcPath: string;
  RunAddress: Pointer;
  ErrorAddress: Pointer;
  VersionAddress: Pointer;
  CleanupAddress: Pointer;
  VersionProc: TUnarcVersion;
  VersionText: PAnsiChar;
begin
  Result := False;

  if (FModule <> 0) and (FUnarcRun <> nil) then
    Exit(True);

  ModuleName[0] := #0;
  if GetModuleFileName(HInstance, @ModuleName[0], Length(ModuleName)) = 0 then
  begin
    SetFailure(FAEXTRACT_ERR_DLL_LOAD,
      'Unable to determine the FMXBridge module path. ' +
      FASysErrorMessage(GetLastError));
    Exit;
  end;

  ModulePath := FAExtractFilePath(string(PWideChar(@ModuleName[0])));
  if ModulePath = '' then
  begin
    SetFailure(FAEXTRACT_ERR_DLL_LOAD,
      'Unable to determine the FMXBridge module directory.');
    Exit;
  end;

  FModuleDirectory := FAIncludeBackslash(ModulePath);
  UnarcPath := FModuleDirectory + 'unarc.dll';

  FModule := LoadLibraryEx(PWideChar(UnarcPath), 0,
    LOAD_WITH_ALTERED_SEARCH_PATH);
  if FModule = 0 then
  begin
    SetFailure(FAEXTRACT_ERR_DLL_LOAD, 'Unable to load unarc.dll from: ' +
      UnarcPath + '. ' + FASysErrorMessage(GetLastError));
    Exit;
  end;

  RunAddress := GetProcAddress(FModule, 'unarc_run');
  ErrorAddress := GetProcAddress(FModule, 'unarc_error_string');
  VersionAddress := GetProcAddress(FModule, 'unarc_version');
  CleanupAddress := GetProcAddress(FModule, 'unarc_cleanup');

  if RunAddress = nil then
  begin
    FreeLibrary(FModule);
    FModule := 0;
    SetFailure(FAEXTRACT_ERR_DLL_EXPORT,
      'The loaded unarc.dll does not export unarc_run.');
    Exit;
  end;

  FUnarcRun := RunAddress;
  FUnarcErrorString := ErrorAddress;
  FUnarcVersion := VersionAddress;
  FUnarcCleanup := CleanupAddress;

  if FUnarcVersion <> nil then
  begin
    VersionProc := TUnarcVersion(FUnarcVersion);
    VersionText := VersionProc();
    FVersion := Utf8PointerToString(VersionText);
  end;

  Result := True;
end;

function TFAExtract.AddArchive(const ArchiveName, Password: WideString)
  : Integer;
begin
  Result := AddArchiveInternal(ArchiveName, Password, '');
end;

function TFAExtract.AddArchiveFolder(const ArchiveName, Password,
  FolderInArchive: WideString): Integer;
var
  NormalizedFolder: string;
begin
  if GetState in [FAEXTRACT_STATE_PREPARING, FAEXTRACT_STATE_EXTRACTING,
    FAEXTRACT_STATE_PAUSED] then
    Exit(FAEXTRACT_ERR_INVALID_STATE);

  if not NormalizeArchiveFolder(string(FolderInArchive), NormalizedFolder) then
  begin
    SetFailure(FAEXTRACT_ERR_INVALID_ARCHIVE_FOLDER,
      'Invalid folder path inside the archive: ' + string(FolderInArchive));
    Exit(FAEXTRACT_ERR_INVALID_ARCHIVE_FOLDER);
  end;

  Result := AddArchiveInternal(ArchiveName, Password, NormalizedFolder);
end;

function TFAExtract.AddArchiveInternal(const ArchiveName, Password,
  FolderInArchive: WideString): Integer;
var
  FileName: string;
  N: Integer;
begin
  Result := FAEXTRACT_OK;

  if GetState in [FAEXTRACT_STATE_PREPARING, FAEXTRACT_STATE_EXTRACTING,
    FAEXTRACT_STATE_PAUSED] then
    Exit(FAEXTRACT_ERR_INVALID_STATE);

  if Pos(#0, string(Password)) > 0 then
  begin
    SetFailure(FAEXTRACT_ERR_PASSWORD_TOO_LONG,
      'Archive password contains an unsupported null character.');
    Exit(FAEXTRACT_ERR_PASSWORD_TOO_LONG);
  end;

  FileName := FAExpandFileName(string(ArchiveName));
  if not FAFileExists(FileName) then
  begin
    SetFailure(FAEXTRACT_ERR_ARCHIVE_NOT_FOUND, 'Archive file not found: ' +
      FileName);
    Exit(FAEXTRACT_ERR_ARCHIVE_NOT_FOUND);
  end;

  FLock.Enter;
  try
    if FProgress.State in [FAEXTRACT_STATE_PREPARING,
      FAEXTRACT_STATE_EXTRACTING, FAEXTRACT_STATE_PAUSED] then
      Exit(FAEXTRACT_ERR_INVALID_STATE);

    N := Length(FArchives);
    SetLength(FArchives, N + 1);
    SetLength(FArchivePasswords, N + 1);
    SetLength(FArchiveFolders, N + 1);
    FArchives[N] := FileName;
    FArchivePasswords[N] := string(Password);
    FArchiveFolders[N] := string(FolderInArchive);
    SetLength(FArchiveInfo, 0);
    SetLength(FArchiveInfoReady, 0);
    FErrorCode := 0;
    FErrorMessage := '';
    FProgress.State := FAEXTRACT_STATE_IDLE;
    FProgress.Stage := FAEXTRACT_STAGE_NONE;
    FProgress.ArchiveCount := Length(FArchives);
    FProgress.CurrentSpeedBytesPerSec := 0;
    FProgress.AverageSpeedBytesPerSec := 0;
    FProgress.RemainingSeconds := FAEXTRACT_TIME_UNKNOWN;
    MarkProgressChanged_NoLock;
  finally
    FLock.Leave;
  end;
end;

function TFAExtract.ClearArchives: Integer;
begin
  Result := FAEXTRACT_OK;

  FLock.Enter;
  try
    if FProgress.State in [FAEXTRACT_STATE_PREPARING,
      FAEXTRACT_STATE_EXTRACTING, FAEXTRACT_STATE_PAUSED] then
      Exit(FAEXTRACT_ERR_INVALID_STATE);

    SetLength(FArchives, 0);
    SetLength(FArchivePasswords, 0);
    SetLength(FArchiveFolders, 0);
    SetLength(FArchiveInfo, 0);
    SetLength(FArchiveInfoReady, 0);
    FCurrentFileActive := False;
    FCurrentFileRemaining := 0;
    FLastUnarcWrite := 0;
    FProgress := Default (TFAExtractProgress);
    FProgress.State := FAEXTRACT_STATE_IDLE;
    FProgress.Stage := FAEXTRACT_STAGE_NONE;
    FProgress.RemainingSeconds := FAEXTRACT_TIME_UNKNOWN;
    FProgressSerial := 0;
    FLastCallbackSerial := 0;
    FCurrentArchive := '';
    FCurrentFile := '';
    FErrorCode := 0;
    FErrorMessage := '';
  finally
    FLock.Leave;
  end;
end;

function TFAExtract.GetArchiveCount: Integer;
begin
  FLock.Enter;
  try
    Result := Length(FArchives);
  finally
    FLock.Leave;
  end;
end;

function TFAExtract.RunUnarc(const Args: array of string;
  const FolderInArchive: string): Integer;
var
  EffectiveArgs: array of string;
  Utf8Args: array of UTF8String;
  ArgV: array of PAnsiChar;
  InsertIndex: Integer;
  WriteIndex: Integer;
  ExtraArgs: Integer;
  I: Integer;
  RunProc: TUnarcRun;
  OldPath: string;
  NewPath: string;
  ToolDirectory: string;
  PathSize: DWORD;
  PathLength: DWORD;
  HadPath: Boolean;
  RestoreOK: Boolean;
begin
  Result := FAEXTRACT_ERR_DLL_EXPORT;

  if (FUnarcRun = nil) or (FModuleDirectory = '') then
    Exit;

  RunProc := TUnarcRun(FUnarcRun);

  InsertIndex := Length(Args);
  for I := 0 to High(Args) do
    if Args[I] = '--' then
    begin
      InsertIndex := I;
      Break;
    end;

  ExtraArgs := 1;
  if FolderInArchive <> '' then
    Inc(ExtraArgs, 2);

  SetLength(EffectiveArgs, Length(Args) + ExtraArgs);
  for I := 0 to InsertIndex - 1 do
    EffectiveArgs[I] := Args[I];

  WriteIndex := InsertIndex;
  EffectiveArgs[WriteIndex] := '-w' + FWorkDirectory;
  Inc(WriteIndex);

  if FolderInArchive <> '' then
  begin
    EffectiveArgs[WriteIndex] := '-i' + FolderInArchive;
    Inc(WriteIndex);
    EffectiveArgs[WriteIndex] := '-i' + FolderInArchive + '\*';
    Inc(WriteIndex);
  end;

  for I := InsertIndex to High(Args) do
  begin
    EffectiveArgs[WriteIndex] := Args[I];
    Inc(WriteIndex);
  end;

  SetLength(Utf8Args, Length(EffectiveArgs));
  SetLength(ArgV, Length(EffectiveArgs));

  for I := 0 to High(EffectiveArgs) do
  begin
    Utf8Args[I] := UTF8String(EffectiveArgs[I]);
    ArgV[I] := PAnsiChar(Utf8Args[I]);
  end;

  FLock.Enter;
  try
    FErrorCode := 0;
    FErrorMessage := '';
  finally
    FLock.Leave;
  end;

  if Length(ArgV) = 0 then
    Exit;

  SetLastError(ERROR_SUCCESS);
  PathSize := FAGetEnvironmentVariableW('PATH', nil, 0);
  HadPath := (PathSize <> 0) or (GetLastError <> ERROR_ENVVAR_NOT_FOUND);

  OldPath := '';
  if PathSize > 1 then
  begin
    SetLength(OldPath, PathSize - 1);
    PathLength := FAGetEnvironmentVariableW('PATH', PWideChar(OldPath),
      PathSize);
    if PathLength >= PathSize then
    begin
      SetFailure(FAEXTRACT_ERR_DLL_EXPORT,
        'Unable to read the process PATH environment variable.');
      Exit(FAEXTRACT_ERR_DLL_EXPORT);
    end;
    SetLength(OldPath, PathLength);
  end;

  ToolDirectory := FAExcludeBackslash(FModuleDirectory);
  if OldPath <> '' then
    NewPath := OldPath + ';' + ToolDirectory
  else
    NewPath := ToolDirectory;

  if not FASetEnvironmentVariableW('PATH', PWideChar(NewPath)) then
  begin
    SetFailure(FAEXTRACT_ERR_DLL_EXPORT,
      'Unable to add the FMXBridge temporary directory to PATH. ' +
      FASysErrorMessage(GetLastError));
    Exit(FAEXTRACT_ERR_DLL_EXPORT);
  end;

  try
    Result := RunProc(Length(ArgV), @ArgV[0], @UnarcProgressCallback, Self);
  finally
    if HadPath then
      RestoreOK := FASetEnvironmentVariableW('PATH', PWideChar(OldPath))
    else
      RestoreOK := FASetEnvironmentVariableW('PATH', nil);

    if not RestoreOK then
    begin
      SetFailure(FAEXTRACT_ERR_DLL_EXPORT,
        'Unable to restore the process PATH environment variable. ' +
        FASysErrorMessage(GetLastError));
      Result := FAEXTRACT_ERR_DLL_EXPORT;
    end;
  end;
end;

function TFAExtract.HandleUnarcEvent(const What: PAnsiChar;
  Param1, Param2: Int64; Str: PAnsiChar; StrCap: NativeUInt): Integer;
var
  EventName: string;
  EventText: string;
  WriteDelta: Int64;
  CountedBytes: Int64;
begin
  Result := 0;

  if not WaitWhilePaused then
    Exit(UNARC_ERR_TERMINATED);

  if IsCancelRequested then
    Exit(UNARC_ERR_TERMINATED);

  EventName := Utf8PointerToString(What);

  if FASameText(EventName, 'password?') then
  begin
    Result := Ord('n');
    Exit;
  end;

  if FASameText(EventName, 'overwrite?') then
  begin
    Result := Ord('y');
    Exit;
  end;

  FLock.Enter;
  try
    if IsCancelRequested then
      Exit(UNARC_ERR_TERMINATED);

    if FASameText(EventName, 'origsize') then
    begin
      FScanOriginalSize := Param1;
      if FProgress.Stage = FAEXTRACT_STAGE_PREPARING then
        FProgress.ArchiveBytes := Param1;
      MarkProgressChanged_NoLock;
    end
    else if FASameText(EventName, 'compsize') then
    begin
      FScanCompressedSize := Param1;
    end
    else if FASameText(EventName, 'list_item') then
    begin
      if (Param2 and Int64($100000000)) = 0 then
        Inc(FScanFileCount);
    end
    else if FASameText(EventName, 'filename') then
    begin
      if FCurrentFileActive then
      begin
        Inc(FProgress.ProcessedFiles);
        Inc(FProgress.ArchiveProcessedFiles);
        AddCompletedFile_NoLock(FCurrentFile);
      end;
      EventText := Utf8PointerToString(Str);
      FCurrentFile := EventText;
      FCurrentFileActive := Param2 = 0;
      if FCurrentFileActive then
        FCurrentFileRemaining := Param1
      else
        FCurrentFileRemaining := 0;
      MarkProgressChanged_NoLock;
    end
    else if FASameText(EventName, 'write') then
    begin
      if Param1 >= FLastUnarcWrite then
        WriteDelta := Param1 - FLastUnarcWrite
      else
        WriteDelta := Param1;
      FLastUnarcWrite := Param1;

      if FCurrentFileActive and (FCurrentFileRemaining > 0) and (WriteDelta > 0)
      then
      begin
        CountedBytes := WriteDelta;
        if CountedBytes > FCurrentFileRemaining then
          CountedBytes := FCurrentFileRemaining;
        Dec(FCurrentFileRemaining, CountedBytes);
        Inc(FProgress.ArchiveWritten, CountedBytes);
      end;

      FProgress.ProcessedBytes := FCompletedBytes + FProgress.ArchiveWritten;
      UpdatePercentages_NoLock;
      MarkProgressChanged_NoLock;
    end
    else if FASameText(EventName, 'error') then
    begin
      if FErrorCode = 0 then
      begin
        FErrorCode := Integer(Param1);
        FErrorMessage := Utf8PointerToString(Str);
      end;
      MarkProgressChanged_NoLock;
    end;
  finally
    FLock.Leave;
  end;
end;

procedure TFAExtract.SetProgressState(AState, AStage, AArchiveIndex: Integer;
  const AArchiveName: string; AArchiveSize: Int64);
begin
  FLock.Enter;
  try
    if (AState = FAEXTRACT_STATE_EXTRACTING) and
      (InterlockedCompareExchange(FPauseRequested, 0, 0) <> 0) then
      FProgress.State := FAEXTRACT_STATE_PAUSED
    else
      FProgress.State := AState;
    FProgress.Stage := AStage;
    FProgress.ArchiveIndex := AArchiveIndex;
    FProgress.ArchiveCount := Length(FArchives);
    FProgress.ArchiveBytes := AArchiveSize;
    FProgress.ArchiveWritten := 0;
    FProgress.ArchivePercent := 0;
    FProgress.ArchiveFileCount := 0;
    FProgress.ArchiveProcessedFiles := 0;
    if (AStage = FAEXTRACT_STAGE_EXTRACTING) and (AArchiveIndex >= 1) and
      (AArchiveIndex <= Length(FArchiveInfo)) then
      FProgress.ArchiveFileCount := FArchiveInfo[AArchiveIndex - 1].FileCount;
    FCurrentArchive := AArchiveName;
    FCurrentFile := '';
    FCurrentFileActive := False;
    FCurrentFileRemaining := 0;
    FLastUnarcWrite := 0;
    UpdatePercentages_NoLock;
    MarkProgressChanged_NoLock;
  finally
    FLock.Leave;
  end;
end;

procedure TFAExtract.UpdatePercentages_NoLock;
begin
  if FProgress.ArchiveBytes > 0 then
    FProgress.ArchivePercent := CalcPercent(FProgress.ArchiveWritten,
      FProgress.ArchiveBytes)
  else
    FProgress.ArchivePercent := 0;

  if FProgress.TotalBytes > 0 then
    FProgress.OverallPercent := CalcPercent(FProgress.ProcessedBytes,
      FProgress.TotalBytes)
  else
    FProgress.OverallPercent := 0;
end;

procedure TFAExtract.UpdateSpeed_NoLock(ANow: UInt64; ForceSample: Boolean);
var
  SampleElapsed: UInt64;
  ActiveElapsed: UInt64;
  DeltaBytes: Int64;
  RemainingBytes: Int64;
  InstantSpeed: Extended;
  Alpha: Extended;
  RemainingValue: Extended;
begin
  if not FSpeedInitialized then
    Exit;

  if FSpeedPauseActive then
    Exit;

  SampleElapsed := ANow - FSpeedLastSampleTick;
  if SampleElapsed > 0 then
  begin
    if not ForceSample and (SampleElapsed < FAEXTRACT_SPEED_UPDATE_INTERVAL)
    then
      Exit;

    DeltaBytes := FProgress.ProcessedBytes - FSpeedLastSampleBytes;
    if DeltaBytes < 0 then
      DeltaBytes := 0;

    InstantSpeed := (Extended(DeltaBytes) * 1000.0) / Extended(SampleElapsed);
    if FSpeedHasSample then
    begin
      Alpha := Extended(SampleElapsed) /
        (FAEXTRACT_SPEED_SMOOTHING_MS + Extended(SampleElapsed));
      FProgress.CurrentSpeedBytesPerSec := FProgress.CurrentSpeedBytesPerSec +
        Alpha * (InstantSpeed - FProgress.CurrentSpeedBytesPerSec);
    end
    else
    begin
      FProgress.CurrentSpeedBytesPerSec := InstantSpeed;
      FSpeedHasSample := True;
    end;

    FSpeedLastSampleTick := ANow;
    FSpeedLastSampleBytes := FProgress.ProcessedBytes;
  end
  else if not ForceSample then
    Exit;

  ActiveElapsed := ANow - FSpeedStartedTick;
  if FSpeedPausedMilliseconds > 0 then
  begin
    if ActiveElapsed > FSpeedPausedMilliseconds then
      ActiveElapsed := ActiveElapsed - FSpeedPausedMilliseconds
    else
      ActiveElapsed := 0;
  end;

  if ActiveElapsed > 0 then
    FProgress.AverageSpeedBytesPerSec :=
      (Extended(FProgress.ProcessedBytes) * 1000.0) / Extended(ActiveElapsed)
  else
    FProgress.AverageSpeedBytesPerSec := 0;

  if FProgress.TotalBytes <= 0 then
    FProgress.RemainingSeconds := FAEXTRACT_TIME_UNKNOWN
  else if FProgress.ProcessedBytes >= FProgress.TotalBytes then
    FProgress.RemainingSeconds := 0
  else if FProgress.AverageSpeedBytesPerSec > 0 then
  begin
    RemainingBytes := FProgress.TotalBytes - FProgress.ProcessedBytes;
    RemainingValue := Extended(RemainingBytes) /
      FProgress.AverageSpeedBytesPerSec;
    FProgress.RemainingSeconds := Trunc(RemainingValue);
    if Frac(RemainingValue) > 0 then
      Inc(FProgress.RemainingSeconds);
  end
  else
    FProgress.RemainingSeconds := FAEXTRACT_TIME_UNKNOWN;

  MarkProgressChanged_NoLock;
end;

procedure TFAExtract.MarkProgressChanged_NoLock;
begin
  Inc(FProgressSerial);
end;

procedure TFAExtract.SetFailure(AErrorCode: Integer; const AMessage: string);
begin
  InterlockedExchange(FCancelRequested, 1);
  InterlockedExchange(FPauseRequested, 0);
  if FPauseEvent <> 0 then
    SetEvent(FPauseEvent);

  FLock.Enter;
  try
    UpdateSpeed_NoLock(GetTickCount64, True);
    FProgress.CurrentSpeedBytesPerSec := 0;
    FProgress.RemainingSeconds := FAEXTRACT_TIME_UNKNOWN;
    FErrorCode := AErrorCode;
    FErrorMessage := AMessage;
    FProgress.State := FAEXTRACT_STATE_FAILED;
    FProgress.Stage := FAEXTRACT_STAGE_FINISHED;
    MarkProgressChanged_NoLock;
  finally
    FLock.Leave;
  end;
end;

procedure TFAExtract.SetCancelled;
begin
  InterlockedExchange(FPauseRequested, 0);
  if FPauseEvent <> 0 then
    SetEvent(FPauseEvent);

  FLock.Enter;
  try
    UpdateSpeed_NoLock(GetTickCount64, True);
    FProgress.CurrentSpeedBytesPerSec := 0;
    FProgress.RemainingSeconds := FAEXTRACT_TIME_UNKNOWN;
    FErrorCode := UNARC_ERR_TERMINATED;
    FErrorMessage := 'Operation terminated by user.';
    FProgress.State := FAEXTRACT_STATE_CANCELLED;
    FProgress.Stage := FAEXTRACT_STAGE_FINISHED;
    MarkProgressChanged_NoLock;
  finally
    FLock.Leave;
  end;
end;

procedure TFAExtract.FailFromCallback(const AMessage: string);
begin
  InterlockedExchange(FCallbackFailed, 1);
  CancelInternal(False);
  SetFailure(FAEXTRACT_ERR_PROGRESS_CALLBACK, AMessage);
end;

function TFAExtract.GetUnarcErrorText(AErrorCode: Integer): string;
var
  P: PAnsiChar;
  ErrorStringProc: TUnarcErrorString;
begin
  Result := '';

  if FUnarcErrorString <> nil then
  begin
    ErrorStringProc := TUnarcErrorString(FUnarcErrorString);
    P := ErrorStringProc(AErrorCode);
    Result := Utf8PointerToString(P);
  end;

  if Result = '' then
    Result := 'unarc.dll error ' + FAIntToStr(AErrorCode);
end;

procedure TFAExtract.FinishFromUnarcCode(AResultCode: Integer);
var
  ErrorCode: Integer;
  ErrorText: string;
  CallbackFailed: Boolean;
  UserCancelled: Boolean;
begin
  FLock.Enter;
  try
    ErrorCode := FErrorCode;
    ErrorText := FErrorMessage;
    CallbackFailed := InterlockedCompareExchange(FCallbackFailed, 0, 0) <> 0;
    UserCancelled := FUserCancelled <> 0;
  finally
    FLock.Leave;
  end;

  if CallbackFailed then
  begin
    if ErrorCode = 0 then
      ErrorCode := FAEXTRACT_ERR_PROGRESS_CALLBACK;
    if ErrorText = '' then
      ErrorText := 'Progress callback failed.';
    SetFailure(ErrorCode, ErrorText);
  end
  else if (AResultCode = UNARC_ERR_TERMINATED) and UserCancelled then
    SetCancelled
  else
  begin
    if ErrorCode = 0 then
      ErrorCode := AResultCode;
    if ErrorText = '' then
      ErrorText := GetUnarcErrorText(ErrorCode);
    SetFailure(ErrorCode, ErrorText);
  end;
end;

procedure TFAExtract.RunQueue;
var
  I: Integer;
  ArchiveName: string;
  ArchiveFolder: string;
  RC: Integer;
  TotalBytes: Int64;
  TotalFiles: Int64;
  CompletedBytes: Int64;
  ScanBytes: Int64;
  ScanCompressed: Int64;
  ScanFiles: Int64;
begin
  TotalBytes := 0;
  TotalFiles := 0;
  CompletedBytes := 0;

  FLock.Enter;
  try
    SetLength(FArchiveInfo, Length(FArchives));
    SetLength(FArchiveInfoReady, Length(FArchives));
    if Length(FArchiveInfoReady) > 0 then
      FillChar(FArchiveInfoReady[0], Length(FArchiveInfoReady) *
        SizeOf(Boolean), 0);
  finally
    FLock.Leave;
  end;
  SetProgressState(FAEXTRACT_STATE_PREPARING, FAEXTRACT_STAGE_PREPARING,
    0, '', 0);

  for I := 0 to Length(FArchives) - 1 do
  begin
    if IsCancelRequested then
    begin
      SetCancelled;
      Exit;
    end;

    ArchiveName := FArchives[I];
    ArchiveFolder := FArchiveFolders[I];
    SetProgressState(FAEXTRACT_STATE_PREPARING, FAEXTRACT_STAGE_PREPARING,
      I + 1, ArchiveName, 0);

    FLock.Enter;
    try
      FScanOriginalSize := 0;
      FScanCompressedSize := 0;
      FScanFileCount := 0;
    finally
      FLock.Leave;
    end;

    if FArchivePasswords[I] <> '' then
      RC := RunUnarc(['l', '-s', '-p' + FArchivePasswords[I], '--',
        ArchiveName], ArchiveFolder)
    else
      RC := RunUnarc(['l', '-s', '--', ArchiveName], ArchiveFolder);
    if RC <> UNARC_OK then
    begin
      FinishFromUnarcCode(RC);
      Exit;
    end;

    FLock.Enter;
    try
      ScanBytes := FScanOriginalSize;
      ScanCompressed := FScanCompressedSize;
      ScanFiles := FScanFileCount;
    finally
      FLock.Leave;
    end;

    FLock.Enter;
    try
      FArchiveInfo[I].OriginalSize := ScanBytes;
      FArchiveInfo[I].CompressedSize := ScanCompressed;
      FArchiveInfo[I].FileCount := ScanFiles;
      FArchiveInfoReady[I] := True;
    finally
      FLock.Leave;
    end;

    Inc(TotalBytes, ScanBytes);
    Inc(TotalFiles, ScanFiles);

    FLock.Enter;
    try
      FProgress.TotalBytes := TotalBytes;
      FProgress.TotalFiles := TotalFiles;
      MarkProgressChanged_NoLock;
    finally
      FLock.Leave;
    end;
  end;

  if IsCancelRequested then
  begin
    SetCancelled;
    Exit;
  end;

  FLock.Enter;
  try
    FProgress.TotalBytes := TotalBytes;
    FProgress.TotalFiles := TotalFiles;
    FProgress.ProcessedFiles := 0;
    FProgress.ArchiveFileCount := 0;
    FProgress.ArchiveProcessedFiles := 0;
    FCurrentFileActive := False;
    FCurrentFileRemaining := 0;
    FLastUnarcWrite := 0;
    FProgress.ProcessedBytes := 0;
    FProgress.OverallPercent := 0;
    FProgress.CurrentSpeedBytesPerSec := 0;
    FProgress.AverageSpeedBytesPerSec := 0;
    FProgress.RemainingSeconds := FAEXTRACT_TIME_UNKNOWN;
    FCompletedBytes := 0;

    FSpeedStartedTick := GetTickCount64;
    FSpeedLastSampleTick := FSpeedStartedTick;
    FSpeedLastSampleBytes := 0;
    FSpeedPausedMilliseconds := 0;
    FSpeedPauseStartedTick := 0;
    FSpeedInitialized := True;
    FSpeedHasSample := False;
    FSpeedPauseActive := False;

    MarkProgressChanged_NoLock;
  finally
    FLock.Leave;
  end;

  for I := 0 to Length(FArchives) - 1 do
  begin
    if not WaitWhilePaused then
    begin
      if IsCancelRequested then
        SetCancelled;
      Exit;
    end;

    ArchiveName := FArchives[I];
    ArchiveFolder := FArchiveFolders[I];
    SetProgressState(FAEXTRACT_STATE_EXTRACTING, FAEXTRACT_STAGE_EXTRACTING,
      I + 1, ArchiveName, FArchiveInfo[I].OriginalSize);

    FLock.Enter;
    try
      FCompletedBytes := CompletedBytes;
      FProgress.ProcessedBytes := CompletedBytes;
      UpdatePercentages_NoLock;
      MarkProgressChanged_NoLock;
    finally
      FLock.Leave;
    end;

    if not WaitWhilePaused then
    begin
      if IsCancelRequested then
        SetCancelled;
      Exit;
    end;

    if FArchivePasswords[I] <> '' then
      RC := RunUnarc(['x', '-s', '-o+', '-dp', FOutputDirectory,
        '-p' + FArchivePasswords[I], '--', ArchiveName], ArchiveFolder)
    else
      RC := RunUnarc(['x', '-s', '-o+', '-dp', FOutputDirectory, '--',
        ArchiveName], ArchiveFolder);
    if RC <> UNARC_OK then
    begin
      FinishFromUnarcCode(RC);
      Exit;
    end;

    FLock.Enter;
    try
      if FCurrentFileActive then
      begin
        Inc(FProgress.ProcessedFiles);
        Inc(FProgress.ArchiveProcessedFiles);
        AddCompletedFile_NoLock(FCurrentFile);

        FCurrentFileActive := False;
        FCurrentFileRemaining := 0;
        MarkProgressChanged_NoLock;
      end;
    finally
      FLock.Leave;
    end;

    Inc(CompletedBytes, FArchiveInfo[I].OriginalSize);

    FLock.Enter;
    try
      FCompletedBytes := CompletedBytes;
      FProgress.ArchiveWritten := FArchiveInfo[I].OriginalSize;
      FProgress.ProcessedBytes := CompletedBytes;
      FProgress.ArchivePercent := 100.0;
      UpdatePercentages_NoLock;
      MarkProgressChanged_NoLock;
    finally
      FLock.Leave;
    end;
  end;

  InterlockedExchange(FPauseRequested, 0);
  if FPauseEvent <> 0 then
    SetEvent(FPauseEvent);

  FLock.Enter;
  try
    UpdateSpeed_NoLock(GetTickCount64, True);
    FProgress.ProcessedBytes := FProgress.TotalBytes;
    FProgress.ProcessedFiles := FProgress.TotalFiles;
    FProgress.ArchiveProcessedFiles := FProgress.ArchiveFileCount;
    FProgress.ArchiveWritten := FProgress.ArchiveBytes;
    FProgress.ArchivePercent := 100.0;
    FProgress.OverallPercent := 100.0;
    FProgress.CurrentSpeedBytesPerSec := 0;
    FProgress.RemainingSeconds := 0;
    FProgress.State := FAEXTRACT_STATE_COMPLETED;
    FProgress.Stage := FAEXTRACT_STAGE_FINISHED;
    FErrorCode := 0;
    FErrorMessage := '';
    MarkProgressChanged_NoLock;
  finally
    FLock.Leave;
  end;
end;

function TFAExtract.IsCancelRequested: Boolean;
begin
  Result := InterlockedCompareExchange(FCancelRequested, 0, 0) <> 0;
end;

function TFAExtract.WaitWhilePaused: Boolean;
var
  WaitResult: DWORD;
begin
  Result := False;

  while True do
  begin
    if IsCancelRequested then
      Exit;

    if InterlockedCompareExchange(FPauseRequested, 0, 0) = 0 then
    begin
      Result := True;
      Exit;
    end;

    if FPauseEvent = 0 then
      raise TFAError.Create('The extraction pause event is unavailable.');

    WaitResult := WaitForSingleObject(FPauseEvent, 100);
    case WaitResult of
      WAIT_OBJECT_0, WAIT_TIMEOUT:
        ;
      WAIT_FAILED:
        raise TFAError.Create(FASysErrorMessage(GetLastError));
    else
      raise TFAError.Create('Unexpected pause wait result: ' +
        FAIntToStr(WaitResult));
    end;
  end;
end;

function TFAExtract.WorkerFinished: Boolean;
begin
  Result := (FWorkerHandle = 0) or
    (WaitForSingleObject(FWorkerHandle, 0) <> WAIT_TIMEOUT);
end;

procedure TFAExtract.NotifyProgress;
var
  Callback: TFAExtractProgressEvent;
  Serial: UInt64;
begin
  Callback := nil;

  FLock.Enter;
  try
    UpdateSpeed_NoLock(GetTickCount64, False);
    Serial := FProgressSerial;
    if Serial <> FLastCallbackSerial then
    begin
      FLastCallbackSerial := Serial;
      Callback := FCallback;
    end;
  finally
    FLock.Leave;
  end;

  if not Assigned(Callback) then
    Exit;

  try
    Callback;
  except
    on E: TFAError do
    begin
      FailFromCallback(E.Msg);
      FCallback := nil;
    end
    else
    begin
      FailFromCallback('Unhandled exception in progress callback');
      FCallback := nil;
    end;
  end;
end;

function PumpHostMessages(ATimeout: Cardinal; out AQuitCode: Integer): Boolean;
var
  Msg: TMsg;
  WaitResult: DWORD;
  WaitHandles: THandle;
begin
  Result := False;
  AQuitCode := 0;
  WaitHandles := 0;

  WaitResult := MsgWaitForMultipleObjects(0, WaitHandles, False, ATimeout,
    QS_ALLINPUT);
  if WaitResult = WAIT_FAILED then
    raise TFAError.Create(FASysErrorMessage(GetLastError));

  while PeekMessage(Msg, 0, 0, 0, PM_REMOVE) do
  begin
    if Msg.Message = FA_WM_QUIT then
    begin
      Result := True;
      AQuitCode := Integer(Msg.WParam);
      Break;
    end;

    TranslateMessage(Msg);
    DispatchMessage(Msg);
  end;
end;

function TFAExtract.ExtractAll(const OutputDirectory, WorkDirectory: WideString;
  Callback: TFAExtractProgressEvent): Integer;
var
  QuitSeen: Boolean;
  QuitCode: Integer;
  NewQuitCode: Integer;
  OutDir: string;
  WorkDir: string;
  StartError: DWORD;
begin
  Result := FAEXTRACT_RESULT_FAILED;

  if FPauseEvent = 0 then
    Exit;

  if FShuttingDown then
  begin
    SetFailure(FAEXTRACT_ERR_INVALID_STATE, 'FAExtract is shutting down.');
    Exit;
  end;

  if not LoadUnarc then
    Exit;

  if GetArchiveCount = 0 then
  begin
    SetFailure(FAEXTRACT_ERR_NO_ARCHIVES,
      'No archives have been added to the queue.');
    Exit;
  end;

  if GetState in [FAEXTRACT_STATE_PREPARING, FAEXTRACT_STATE_EXTRACTING,
    FAEXTRACT_STATE_PAUSED] then
    Exit;

  if FAIsBlank(string(OutputDirectory)) then
  begin
    SetFailure(FAEXTRACT_ERR_OUTPUT_DIRECTORY,
      'Output directory cannot be empty.');
    Exit;
  end;

  if FAIsBlank(string(WorkDirectory)) then
  begin
    SetFailure(FAEXTRACT_ERR_WORK_DIRECTORY,
      'Work directory cannot be empty.');
    Exit;
  end;

  OutDir := FAExpandFileName(string(OutputDirectory));
  if not FAForceDirectories(OutDir) then
  begin
    SetFailure(FAEXTRACT_ERR_OUTPUT_DIRECTORY,
      'Unable to create output directory: ' + OutDir);
    Exit;
  end;

  WorkDir := FAExpandFileName(string(WorkDirectory));
  if not FAForceDirectories(WorkDir) then
  begin
    SetFailure(FAEXTRACT_ERR_WORK_DIRECTORY,
      'Unable to create work directory: ' + WorkDir);
    Exit;
  end;

  FOutputDirectory := FAIncludeBackslash(OutDir);
  FWorkDirectory := FAIncludeBackslash(WorkDir);
  FCallback := Callback;
  InterlockedExchange(FPauseRequested, 0);
  SetEvent(FPauseEvent);
  InterlockedExchange(FCancelRequested, 0);
  InterlockedExchange(FUserCancelled, 0);
  InterlockedExchange(FCallbackFailed, 0);

  FLock.Enter;
  try
    FErrorCode := 0;
    FErrorMessage := '';
    SetLength(FCompletedFiles, 0);
    FProgress := Default (TFAExtractProgress);
    FProgress.State := FAEXTRACT_STATE_PREPARING;
    FProgress.Stage := FAEXTRACT_STAGE_PREPARING;
    FProgress.ArchiveCount := Length(FArchives);
    FProgress.RemainingSeconds := FAEXTRACT_TIME_UNKNOWN;
    FCurrentArchive := '';
    FCurrentFile := '';
    FCompletedBytes := 0;
    FSpeedInitialized := False;
    FSpeedHasSample := False;
    FSpeedPauseActive := False;
    FSpeedPausedMilliseconds := 0;
    FProgressSerial := 0;
    FLastCallbackSerial := High(UInt64);
    MarkProgressChanged_NoLock;
  finally
    FLock.Leave;
  end;

  QuitSeen := False;
  QuitCode := 0;

  FWorkerHandle := BeginThread(nil, 0, FAExtractWorkerProc, Self, 0, FWorkerId);
  if FWorkerHandle = 0 then
  begin
    StartError := GetLastError;
    SetFailure(FAEXTRACT_ERR_THREAD, 'Unable to start extraction worker: ' +
      FASysErrorMessage(StartError));
    FCallback := nil;
    Exit;
  end;

  try
    try
      while not WorkerFinished do
      begin
        if PumpHostMessages(FAEXTRACT_POLL_INTERVAL, NewQuitCode) then
        begin
          if not QuitSeen then
            QuitCode := NewQuitCode;
          QuitSeen := True;
          CancelInternal(True);
        end;

        NotifyProgress;
      end;

      WaitForSingleObject(FWorkerHandle, INFINITE);
      NotifyProgress;
    except
      on E: TFAError do
      begin
        CancelInternal(False);
        SetFailure(FAEXTRACT_ERR_THREAD, 'Host message pump failed: ' + E.Msg);
      end
      else
      begin
        CancelInternal(False);
        SetFailure(FAEXTRACT_ERR_THREAD,
          'Host message pump failed: unhandled exception');
      end;
    end;
  finally
    if FWorkerHandle <> 0 then
    begin
      if not WorkerFinished then
      begin
        CancelInternal(False);
        WaitForSingleObject(FWorkerHandle, INFINITE);
      end;
      CloseHandle(FWorkerHandle);
      FWorkerHandle := 0;
    end;
    FCallback := nil;
  end;

  if QuitSeen then
    PostQuitMessage(QuitCode);

  Result := GetResultCode;
end;

function TFAExtract.GetResultCode: Integer;
var
  State: Integer;
begin
  State := GetState;
  case State of
    FAEXTRACT_STATE_COMPLETED:
      Result := FAEXTRACT_RESULT_SUCCESS;
    FAEXTRACT_STATE_CANCELLED:
      Result := FAEXTRACT_RESULT_CANCELLED;
  else
    Result := FAEXTRACT_RESULT_FAILED;
  end;
end;

function TFAExtract.GetProgress(var Progress: TFAExtractProgress): Integer;
begin
  FLock.Enter;
  try
    Progress := FProgress;
    Result := FAEXTRACT_OK;
  finally
    FLock.Leave;
  end;
end;

function TFAExtract.GetCurrentArchive: WideString;
begin
  FLock.Enter;
  try
    Result := WideString(FCurrentArchive);
  finally
    FLock.Leave;
  end;
end;

function TFAExtract.GetCurrentFile: WideString;
begin
  FLock.Enter;
  try
    Result := WideString(FCurrentFile);
  finally
    FLock.Leave;
  end;
end;

procedure TFAExtract.AddCompletedFile_NoLock(const FileName: string);
var
  Index: Integer;
begin
  if FileName = '' then
    Exit;

  Index := Length(FCompletedFiles);
  SetLength(FCompletedFiles, Index + 1);
  FCompletedFiles[Index] := FileName;
end;

function TFAExtract.GetCompletedFileCount: Integer;
begin
  FLock.Enter;
  try
    Result := Length(FCompletedFiles);
  finally
    FLock.Leave;
  end;
end;

function TFAExtract.GetCompletedFile(Index: Integer): WideString;
begin
  Result := '';

  FLock.Enter;
  try
    if (Index >= 0) and (Index < Length(FCompletedFiles)) then
      Result := WideString(FCompletedFiles[Index]);
  finally
    FLock.Leave;
  end;
end;

function TFAExtract.GetState: Integer;
begin
  FLock.Enter;
  try
    Result := FProgress.State;
  finally
    FLock.Leave;
  end;
end;

function TFAExtract.GetErrorCode: Integer;
begin
  FLock.Enter;
  try
    Result := FErrorCode;
  finally
    FLock.Leave;
  end;
end;

function TFAExtract.GetErrorMessage: WideString;
begin
  FLock.Enter;
  try
    Result := WideString(FErrorMessage);
  finally
    FLock.Leave;
  end;
end;

function TFAExtract.GetVersion: WideString;
begin
  Result := WideString(FVersion);
end;

procedure TFAExtract.Pause;
var
  PauseError: DWORD;
begin
  PauseError := ERROR_SUCCESS;

  FLock.Enter;
  try
    if FProgress.State = FAEXTRACT_STATE_EXTRACTING then
    begin
      FSpeedPauseStartedTick := GetTickCount64;
      UpdateSpeed_NoLock(FSpeedPauseStartedTick, True);
      InterlockedExchange(FPauseRequested, 1);
      if not ResetEvent(FPauseEvent) then
      begin
        PauseError := GetLastError;
        InterlockedExchange(FPauseRequested, 0);
      end
      else
      begin
        if FSpeedInitialized then
        begin
          FSpeedPauseActive := True;
          FProgress.CurrentSpeedBytesPerSec := 0;
        end;
        FProgress.State := FAEXTRACT_STATE_PAUSED;
        MarkProgressChanged_NoLock;
      end;
    end;
  finally
    FLock.Leave;
  end;

  if PauseError <> ERROR_SUCCESS then
  begin
    InterlockedExchange(FCancelRequested, 1);
    if FPauseEvent <> 0 then
      SetEvent(FPauseEvent);
    SetFailure(FAEXTRACT_ERR_PAUSE_EVENT,
      'Unable to reset the extraction pause event. ' +
      FASysErrorMessage(PauseError));
  end;
end;

procedure TFAExtract.Resume;
var
  ResumeError: DWORD;
  ResumeTick: UInt64;
begin
  ResumeError := ERROR_SUCCESS;

  FLock.Enter;
  try
    if InterlockedCompareExchange(FPauseRequested, 0, 0) = 0 then
      Exit;

    ResumeTick := GetTickCount64;
    InterlockedExchange(FPauseRequested, 0);
    if not SetEvent(FPauseEvent) then
      ResumeError := GetLastError
    else
    begin
      if FSpeedPauseActive then
      begin
        FSpeedPausedMilliseconds := FSpeedPausedMilliseconds +
          (ResumeTick - FSpeedPauseStartedTick);
        FSpeedPauseActive := False;
        FSpeedLastSampleTick := ResumeTick;
        FSpeedLastSampleBytes := FProgress.ProcessedBytes;
        FSpeedHasSample := False;
        FProgress.CurrentSpeedBytesPerSec := 0;
        UpdateSpeed_NoLock(ResumeTick, True);
      end;

      if FProgress.State = FAEXTRACT_STATE_PAUSED then
        FProgress.State := FAEXTRACT_STATE_EXTRACTING;
      MarkProgressChanged_NoLock;
    end;
  finally
    FLock.Leave;
  end;

  if ResumeError <> ERROR_SUCCESS then
  begin
    InterlockedExchange(FCancelRequested, 1);
    SetFailure(FAEXTRACT_ERR_PAUSE_EVENT,
      'Unable to signal the extraction pause event. ' +
      FASysErrorMessage(ResumeError));
  end;
end;

function TFAExtract.IsPaused: Boolean;
begin
  Result := InterlockedCompareExchange(FPauseRequested, 0, 0) <> 0;
end;

function TFAExtract.GetArchiveInfo(Index: Integer;
  var Info: TFAExtractArchiveInfo): Integer;
begin
  Info.OriginalSize := 0;
  Info.CompressedSize := 0;
  Info.FileCount := 0;

  FLock.Enter;
  try
    if (Index < 0) or (Index >= Length(FArchives)) then
      Exit(FAEXTRACT_ERR_INVALID_ARCHIVE_INDEX);

    if (Index >= Length(FArchiveInfo)) or (Index >= Length(FArchiveInfoReady))
      or not FArchiveInfoReady[Index] then
      Exit(FAEXTRACT_ERR_INVALID_STATE);

    Info := FArchiveInfo[Index];
    Result := FAEXTRACT_OK;
  finally
    FLock.Leave;
  end;
end;

procedure TFAExtract.CancelInternal(AUserRequest: Boolean);
begin
  if GetState in [FAEXTRACT_STATE_PREPARING, FAEXTRACT_STATE_EXTRACTING,
    FAEXTRACT_STATE_PAUSED] then
  begin
    if AUserRequest then
      InterlockedExchange(FUserCancelled, 1);
    InterlockedExchange(FCancelRequested, 1);
    InterlockedExchange(FPauseRequested, 0);
    if FPauseEvent <> 0 then
      SetEvent(FPauseEvent);
  end;
end;

procedure TFAExtract.Cancel;
begin
  CancelInternal(True);
end;

procedure TFAExtract.Shutdown;
begin
  if FShuttingDown then
    Exit;

  FShuttingDown := True;
  CancelInternal(False);

  if FWorkerHandle <> 0 then
    WaitForSingleObject(FWorkerHandle, INFINITE);
end;

destructor TFAExtract.Destroy;
begin
  Shutdown;

  if FModule <> 0 then
  begin
    if FUnarcCleanup <> nil then
      TUnarcCleanup(FUnarcCleanup)();
    FreeLibrary(FModule);
    FModule := 0;
  end;

  if FWorkerHandle <> 0 then
  begin
    CloseHandle(FWorkerHandle);
    FWorkerHandle := 0;
  end;

  if FPauseEvent <> 0 then
  begin
    CloseHandle(FPauseEvent);
    FPauseEvent := 0;
  end;

  FLock.Done;

  inherited;
end;

// =============================================================================
// Exports
// =============================================================================
function InitFAExtract: FFAExtract;
begin
  Result := TFAExtract.Create;
end;

exports
  InitFAExtract;

end.
