unit QueryNet;

{$mode delphi}{$H+}

interface

uses
  SysUtils, Classes;

function QueryOpen: Boolean;
procedure QueryClose;

function QuerySend(const DottedIP: string; Port: Word; const Data; Len: Integer): Boolean;

function QueryRecv(var Buf; BufSize: Integer; out FromIP: string; out FromPort: Word): Integer;

function ResolveHost(const Host: string): string;
procedure ResolveCacheClear;

implementation

uses
  Sockets, Resolve
{$IFDEF WINDOWS}
  , WinSock2
{$ELSE}
  , BaseUnix
{$ENDIF}
  ;

var
  Sock: TSocket = TSocket(-1);
  ResolveCache: TStringList = nil;

function QueryOpen: Boolean;
var
  Addr: TInetSockAddr;
{$IFDEF WINDOWS}
  NonBlock: u_long;
{$ELSE}
  Flags: cint;
{$ENDIF}
begin
  Result := False;
  Sock := fpSocket(AF_INET, SOCK_DGRAM, 0);
  if Sock = TSocket(-1) then Exit;

  FillChar(Addr, SizeOf(Addr), 0);
  Addr.sin_family := AF_INET;
  Addr.sin_port := 0;
  Addr.sin_addr.s_addr := INADDR_ANY;
  if fpBind(Sock, @Addr, SizeOf(Addr)) <> 0 then
  begin
    QueryClose;
    Exit;
  end;

{$IFDEF WINDOWS}
  NonBlock := 1;
  ioctlsocket(Sock, LongInt(FIONBIO), @NonBlock);
{$ELSE}
  Flags := FpFcntl(Sock, F_GETFL);
  FpFcntl(Sock, F_SETFL, Flags or O_NONBLOCK);
{$ENDIF}
  Result := True;
end;

procedure QueryClose;
begin
  if Sock <> TSocket(-1) then
  begin
    CloseSocket(Sock);
    Sock := TSocket(-1);
  end;
end;

function QuerySend(const DottedIP: string; Port: Word; const Data; Len: Integer): Boolean;
var
  Addr: TInetSockAddr;
begin
  Result := False;
  if Sock = TSocket(-1) then Exit;
  FillChar(Addr, SizeOf(Addr), 0);
  Addr.sin_family := AF_INET;
  Addr.sin_port := htons(Port);
  Addr.sin_addr := StrToNetAddr(DottedIP);
  Result := fpSendTo(Sock, @Data, Len, 0, @Addr, SizeOf(Addr)) = Len;
end;

function QueryRecv(var Buf; BufSize: Integer; out FromIP: string; out FromPort: Word): Integer;
var
  Addr: TInetSockAddr;
  AddrLen: TSockLen;
  Err: Integer;
begin
  FromIP := '';
  FromPort := 0;
  if Sock = TSocket(-1) then Exit(-1);
  FillChar(Addr, SizeOf(Addr), 0);
  AddrLen := SizeOf(Addr);
  Result := fpRecvFrom(Sock, @Buf, BufSize, 0, @Addr, @AddrLen);
  if Result >= 0 then
  begin
    FromIP := NetAddrToStr(Addr.sin_addr);
    FromPort := ntohs(Addr.sin_port);
    Exit;
  end;
  Err := SocketError;
  if Err = EsockEWOULDBLOCK then
    Result := -1
  else
    Result := -2;
end;

function IsDottedIPv4(const S: string): Boolean;
var
  Parts: TStringArray;
  P: string;
  N: Integer;
begin
  Result := False;
  Parts := S.Split(['.']);
  if Length(Parts) <> 4 then Exit;
  for P in Parts do
  begin
    if (P = '') or (Length(P) > 3) then Exit;
    if not TryStrToInt(P, N) then Exit;
    if (N < 0) or (N > 255) then Exit;
    if P[1] in ['+', '-', '$'] then Exit;
  end;
  Result := True;
end;

function ResolveHost(const Host: string): string;
var
  Idx: Integer;
  R: THostResolver;
begin
  if IsDottedIPv4(Host) then Exit(Host);
  if Host = '' then Exit('');

  if ResolveCache = nil then
  begin
    ResolveCache := TStringList.Create;
    ResolveCache.CaseSensitive := False;
  end;
  Idx := ResolveCache.IndexOfName(Host);
  if Idx >= 0 then
    Exit(ResolveCache.ValueFromIndex[Idx]);

  Result := '';
  R := THostResolver.Create(nil);
  try
    if R.NameLookup(Host) then
      Result := R.AddressAsString;
  finally
    R.Free;
  end;
  if not IsDottedIPv4(Result) then Result := '';
  ResolveCache.Add(Host + '=' + Result);
end;

procedure ResolveCacheClear;
begin
  if ResolveCache <> nil then ResolveCache.Clear;
end;

finalization
  QueryClose;
  FreeAndNil(ResolveCache);
end.
