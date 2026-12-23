
[Code]
function FAExtractManifestPath(const ADirectory: String): String;
begin
  Result := AddBackslash(ADirectory) + '.faextract-manifest-' + '{#SetupSetting("AppId")}';
end;

function FAExtractManifestIsSafePath(const Value: String): Boolean;
var
  S: String;
  Segment: String;
  I: Integer;
  SegmentStart: Integer;
  IsSeparator: Boolean;
begin
  Result := False;

  S := PathNormalizeSlashes(Value);

  if S = '' then
    Exit;

  if PathIsRooted(S) or (Pos(':', S) > 0) then
    Exit;

  if (Pos(#13, S) > 0) or (Pos(#10, S) > 0) then
    Exit;

  SegmentStart := 1;

  for I := 1 to Length(S) + 1 do
  begin
    IsSeparator := I > Length(S);

    if not IsSeparator then
      IsSeparator := S[I] = '\';

    if IsSeparator then
    begin
      Segment := Copy(S, SegmentStart, I - SegmentStart);

      if (Segment = '') or (Segment = '.') or (Segment = '..') then
        Exit;

      SegmentStart := I + 1;
    end;
  end;

  Result := True;
end;

function FAExtractManifestSave(const AExtractor: FFAExtract; const ADirectory: String): Boolean;
var
  ManifestPath: String;
  RelativePath: String;
  ExistingFiles: TArrayOfString;
  ManifestFiles: TArrayOfString;
  List: TStringList;
  Count: Integer;
  I: Integer;
begin
  Result := False;

  if AExtractor = nil then
    Exit;

  ManifestPath := FAExtractManifestPath(ADirectory);

  List := TStringList.Create;
  try
    List.CaseSensitive := False;
    List.Sorted := True;
    List.Duplicates := dupIgnore;

    if FileExists(ManifestPath) then
    begin
      if not LoadStringsFromFile(ManifestPath, ExistingFiles) then
        Exit;

      for I := 0 to GetArrayLength(ExistingFiles) - 1 do
      begin
        RelativePath := PathNormalizeSlashes(ExistingFiles[I]);

        if FAExtractManifestIsSafePath(RelativePath) then
          List.Add(RelativePath);
      end;
    end;

    Count := AExtractor.GetCompletedFileCount;

    for I := 0 to Count - 1 do
    begin
      RelativePath := PathNormalizeSlashes(AExtractor.GetCompletedFile(I));

      if FAExtractManifestIsSafePath(RelativePath) then
        List.Add(RelativePath);
    end;

    if List.Count = 0 then
    begin
      Result := True;
      Exit;
    end;

    SetArrayLength(ManifestFiles, List.Count);

    for I := 0 to List.Count - 1 do
      ManifestFiles[I] := List[I];

    Result := SaveStringsToUTF8FileWithoutBOM(ManifestPath, ManifestFiles, False);
  finally
    List.Free;
  end;
end;

procedure FAExtractManifestUninstallCompleted(const AExtractor: FFAExtract; const ADirectory: String);
var
  AppDir: String;
  AppDirPrefix: String;
  RelativePath: String;
  FullPath: String;
  ParentDir: String;
  Count: Integer;
  I: Integer;
begin
  if AExtractor = nil then
    Exit;

  AppDir := ExpandFileName(ADirectory);
  AppDirPrefix := AddBackslash(AppDir);
  Count := AExtractor.GetCompletedFileCount;

  if Count <= 0 then
    Exit;

  for I := 0 to Count - 1 do
  begin
    RelativePath := PathNormalizeSlashes(AExtractor.GetCompletedFile(I));

    if not FAExtractManifestIsSafePath(RelativePath) then
      Continue;

    FullPath := ExpandFileName(PathCombine(AppDir, RelativePath));

    if not PathStartsWith(FullPath, AppDirPrefix, True) then
      Continue;

    if FileExists(FullPath) then
      DeleteFile(FullPath);

    ParentDir := ExtractFileDir(FullPath);

    while (ParentDir <> '') and not PathSame(ParentDir, AppDir) do
    begin
      if not RemoveDir(ParentDir) then
        Break;

      ParentDir := ExtractFileDir(ParentDir);
    end;
  end;
end;

procedure FAExtractManifestUninstall(const ADirectory: String);
var
  ManifestPath: String;
  AppDir: String;
  AppDirPrefix: String;
  RelativePath: String;
  FullPath: String;
  ParentDir: String;
  ManifestFiles: TArrayOfString;
  I: Integer;
begin
  ManifestPath := FAExtractManifestPath(ADirectory);
  AppDir := ExpandFileName(ADirectory);
  AppDirPrefix := AddBackslash(AppDir);

  if not LoadStringsFromFile(ManifestPath, ManifestFiles) then
    Exit;

  for I := 0 to GetArrayLength(ManifestFiles) - 1 do
  begin
    RelativePath := PathNormalizeSlashes(ManifestFiles[I]);

    if not FAExtractManifestIsSafePath(RelativePath) then
      Continue;

    FullPath := ExpandFileName(PathCombine(AppDir, RelativePath));

    if not PathStartsWith(FullPath, AppDirPrefix, True) then
      Continue;

    if FileExists(FullPath) then
      DeleteFile(FullPath);

    ParentDir := ExtractFileDir(FullPath);

    while (ParentDir <> '') and not PathSame(ParentDir, AppDir) do
    begin
      if not RemoveDir(ParentDir) then
        Break;

      ParentDir := ExtractFileDir(ParentDir);
    end;
  end;

  DeleteFile(ManifestPath);
end;
