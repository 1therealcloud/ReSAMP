unit SampPlatform;

{$mode delphi}{$H+}

interface

uses
  Classes, SysUtils;

function UserFilesPath: string;
procedure EnsureUserFilesFolder;

function CfgValueExists(const Name: string): Boolean;
function CfgReadString(const Name: string; const Default: string = ''): string;
function CfgReadBool(const Name: string; Default: Boolean): Boolean;
procedure CfgWriteString(const Name, Value: string);
procedure CfgWriteBool(const Name: string; Value: Boolean);

function DetectGTAFolder: string;

function AcquireSingleInstance: Boolean;

const
  GameExeName = {$IFDEF WINDOWS}'gta_sa.exe'{$ELSE}'gta_sa'{$ENDIF};
  RconExeName = {$IFDEF WINDOWS}'rcon.exe'{$ELSE}'rcon'{$ENDIF};

function RunProgram(const Exe: string; const Args: array of string;
  const WorkDir: string): Boolean;

function NowMs: LongWord;

function ServerStrToUTF8(const S: RawByteString): string;
function UTF8ToServerStr(const S: string): RawByteString;

implementation

uses
{$IFDEF WINDOWS}
  Windows, Registry, ShlObj, MMSystem,
{$ELSE}
  IniFiles,
{$ENDIF}
  Process, LazUTF8, LConvEncoding;

const
{$IFDEF WINDOWS}
  CfgKey = 'SOFTWARE\SAMP';
{$ELSE}
  CfgSection = 'SAMP';
  CfgFileName = 'settings.ini';
{$ENDIF}

var
  LockStream: TFileStream = nil;

function UserFilesPath: string;
{$IFDEF WINDOWS}
var
  Path: array[0..MAX_PATH] of WideChar;
begin
  FillChar(Path, SizeOf(Path), 0);
  if not SHGetSpecialFolderPathW(0, Path, CSIDL_PERSONAL, False) then
    Result := ''
  else
    Result := IncludeTrailingPathDelimiter(UTF8Encode(UnicodeString(PWideChar(@Path[0])))) +
      'GTA San Andreas User Files\SAMP\';
end;
{$ELSE}
var
  DataHome: string;
begin
  DataHome := GetEnvironmentVariable('XDG_DATA_HOME');
  if (DataHome = '') or (DataHome[1] <> '/') then
    DataHome := IncludeTrailingPathDelimiter(GetEnvironmentVariable('HOME')) + '.local/share';
  Result := IncludeTrailingPathDelimiter(DataHome) + 'GTA San Andreas User Files/SAMP/';
end;
{$ENDIF}

procedure EnsureUserFilesFolder;
begin
  ForceDirectories(UserFilesPath + 'cache');
end;

{$IFDEF WINDOWS}
function OpenCfg(Write: Boolean; out Reg: TRegistry): Boolean;
begin
  Reg := TRegistry.Create;
  Reg.RootKey := HKEY_CURRENT_USER;
  Result := Reg.OpenKey(CfgKey, Write);
  if not Result then FreeAndNil(Reg);
end;

function CfgValueExists(const Name: string): Boolean;
var Reg: TRegistry;
begin
  Result := False;
  if not OpenCfg(False, Reg) then Exit;
  try
    Result := Reg.ValueExists(Name);
  finally
    Reg.Free;
  end;
end;

function CfgReadString(const Name: string; const Default: string): string;
var Reg: TRegistry;
begin
  Result := Default;
  if not OpenCfg(False, Reg) then Exit;
  try
    if Reg.ValueExists(Name) then Result := Reg.ReadString(Name);
  finally
    Reg.Free;
  end;
end;

function CfgReadBool(const Name: string; Default: Boolean): Boolean;
var Reg: TRegistry;
begin
  Result := Default;
  if not OpenCfg(False, Reg) then Exit;
  try
    if Reg.ValueExists(Name) then
    try
      Result := Reg.ReadBool(Name);
    except
      Result := Default;
    end;
  finally
    Reg.Free;
  end;
end;

procedure CfgWriteString(const Name, Value: string);
var Reg: TRegistry;
begin
  if not OpenCfg(True, Reg) then Exit;
  try
    Reg.WriteString(Name, Value);
  finally
    Reg.Free;
  end;
end;

procedure CfgWriteBool(const Name: string; Value: Boolean);
var Reg: TRegistry;
begin
  if not OpenCfg(True, Reg) then Exit;
  try
    Reg.WriteBool(Name, Value);
  finally
    Reg.Free;
  end;
end;

function DetectGTAFolder: string;
var
  Reg: TRegistry;
  ExePath: string;
begin
  ExePath := '';
  Reg := TRegistry.Create(KEY_READ);
  try
    Reg.RootKey := HKEY_CURRENT_USER;
    if Reg.OpenKeyReadOnly('SOFTWARE\Rockstar Games\GTA San Andreas\Installation') and
       Reg.ValueExists('ExePath') then
      ExePath := Reg.ReadString('ExePath');
    Reg.CloseKey;
    if ExePath = '' then
    begin
      Reg.RootKey := HKEY_LOCAL_MACHINE;
      if Reg.OpenKeyReadOnly('SOFTWARE\Rockstar Games\GTA San Andreas\Installation') and
         Reg.ValueExists('ExePath') then
        ExePath := Reg.ReadString('ExePath');
      Reg.CloseKey;
    end;
  finally
    Reg.Free;
  end;
  ExePath := Trim(StringReplace(ExePath, '"', '', [rfReplaceAll]));
  Result := ExtractFilePath(ExePath);
end;
{$ELSE}
function OpenCfg: TIniFile;
begin
  EnsureUserFilesFolder;
  Result := TIniFile.Create(UserFilesPath + CfgFileName);
end;

function CfgValueExists(const Name: string): Boolean;
var Ini: TIniFile;
begin
  Ini := OpenCfg;
  try
    Result := Ini.ValueExists(CfgSection, Name);
  finally
    Ini.Free;
  end;
end;

function CfgReadString(const Name: string; const Default: string): string;
var Ini: TIniFile;
begin
  Ini := OpenCfg;
  try
    Result := Ini.ReadString(CfgSection, Name, Default);
  finally
    Ini.Free;
  end;
end;

function CfgReadBool(const Name: string; Default: Boolean): Boolean;
var Ini: TIniFile;
begin
  Ini := OpenCfg;
  try
    Result := Ini.ReadBool(CfgSection, Name, Default);
  finally
    Ini.Free;
  end;
end;

procedure CfgWriteString(const Name, Value: string);
var Ini: TIniFile;
begin
  Ini := OpenCfg;
  try
    Ini.WriteString(CfgSection, Name, Value);
    Ini.UpdateFile;
  finally
    Ini.Free;
  end;
end;

procedure CfgWriteBool(const Name: string; Value: Boolean);
var Ini: TIniFile;
begin
  Ini := OpenCfg;
  try
    Ini.WriteBool(CfgSection, Name, Value);
    Ini.UpdateFile;
  finally
    Ini.Free;
  end;
end;

function DetectGTAFolder: string;
begin
  Result := GetCurrentDir;
end;
{$ENDIF}

function AcquireSingleInstance: Boolean;
var LockName: string;
begin
  Result := LockStream <> nil;
  if Result then Exit;
  EnsureUserFilesFolder;
  LockName := UserFilesPath + 'launcher.lock';
  try
    if not FileExists(LockName) then
      TFileStream.Create(LockName, fmCreate).Free;
    LockStream := TFileStream.Create(LockName, fmOpenReadWrite or fmShareExclusive);
    Result := True;
  except
    LockStream := nil;
    Result := False;
  end;
end;

function RunProgram(const Exe: string; const Args: array of string;
  const WorkDir: string): Boolean;
var
  P: TProcess;
  I: Integer;
begin
  Result := False;
  P := TProcess.Create(nil);
  try
    P.Executable := Exe;
    for I := 0 to High(Args) do
      P.Parameters.Add(Args[I]);
    P.CurrentDirectory := WorkDir;
    P.Options := [];
    try
      P.Execute;
      Result := True;
    except
      Result := False;
    end;
  finally
    P.Free;
  end;
end;

function NowMs: LongWord;
begin
{$IFDEF WINDOWS}
  Result := timeGetTime;
{$ELSE}
  Result := LongWord(GetTickCount64);
{$ENDIF}
end;

function ServerCodePage: string;
begin
{$IFDEF WINDOWS}
  Result := CfgReadString('codepage', 'cp' + IntToStr(GetACP));
{$ELSE}
  Result := CfgReadString('codepage', 'cp1251');
{$ENDIF}
end;

var
  CachedCodePage: string = '';

function CodePage: string;
begin
  if CachedCodePage = '' then CachedCodePage := ServerCodePage;
  Result := CachedCodePage;
end;

function ServerStrToUTF8(const S: RawByteString): string;
var Raw: string;
begin
  Raw := S;
  SetCodePage(RawByteString(Raw), CP_UTF8, False);
  if (Raw = '') or (FindInvalidUTF8Codepoint(PChar(Raw), Length(Raw)) < 0) then
    Result := Raw
  else
    Result := ConvertEncoding(Raw, CodePage, EncodingUTF8);
end;

function UTF8ToServerStr(const S: string): RawByteString;
begin
  Result := ConvertEncoding(S, EncodingUTF8, CodePage);
end;

initialization
{$IFDEF WINDOWS}
  timeBeginPeriod(1);
{$ENDIF}

finalization
{$IFDEF WINDOWS}
  timeEndPeriod(1);
{$ENDIF}
  FreeAndNil(LockStream);
end.
