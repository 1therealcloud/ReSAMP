unit HttpFetch;

{$mode delphi}{$H+}

interface

uses
  SysUtils, Classes;

function HttpGet(const URL: string; TimeoutMs: Integer = 20000): string;

implementation

{$IFDEF WINDOWS}
uses
  Windows, WinInet;

function HttpGet(const URL: string; TimeoutMs: Integer): string;
const
  Agent = 'SA-MP Launcher';
var
  hNet, hUrl: HINTERNET;
  Buf: array[0..16383] of Byte;
  Got: DWORD;
  Status, StatusLen, Index: DWORD;
  Body: TMemoryStream;
  Timeout: DWORD;
begin
  hNet := InternetOpenW(PWideChar(UnicodeString(Agent)), INTERNET_OPEN_TYPE_PRECONFIG, nil, nil, 0);
  if hNet = nil then
    raise Exception.CreateFmt('InternetOpen failed (%d)', [GetLastError]);
  try
    Timeout := TimeoutMs;
    InternetSetOptionW(hNet, INTERNET_OPTION_CONNECT_TIMEOUT, @Timeout, SizeOf(Timeout));
    InternetSetOptionW(hNet, INTERNET_OPTION_RECEIVE_TIMEOUT, @Timeout, SizeOf(Timeout));
    InternetSetOptionW(hNet, INTERNET_OPTION_SEND_TIMEOUT, @Timeout, SizeOf(Timeout));

    hUrl := InternetOpenUrlW(hNet, PWideChar(UnicodeString(URL)), nil, 0,
      INTERNET_FLAG_RELOAD or INTERNET_FLAG_NO_CACHE_WRITE or INTERNET_FLAG_NO_UI, 0);
    if hUrl = nil then
      raise Exception.CreateFmt('Cannot open %s (error %d)', [URL, GetLastError]);
    try
      Status := 0;
      StatusLen := SizeOf(Status);
      Index := 0;
      if HttpQueryInfoW(hUrl, HTTP_QUERY_STATUS_CODE or HTTP_QUERY_FLAG_NUMBER,
        @Status, StatusLen, Index) and (Status <> 200) then
        raise Exception.CreateFmt('HTTP status %d from %s', [Status, URL]);

      Body := TMemoryStream.Create;
      try
        repeat
          Got := 0;
          if not InternetReadFile(hUrl, @Buf[0], SizeOf(Buf), Got) then
            raise Exception.CreateFmt('Read error %d', [GetLastError]);
          if Got > 0 then Body.WriteBuffer(Buf[0], Got);
        until Got = 0;
        Result := '';
        SetLength(Result, Body.Size);
        if Body.Size > 0 then
          Move(Body.Memory^, Result[1], Body.Size);
      finally
        Body.Free;
      end;
    finally
      InternetCloseHandle(hUrl);
    end;
  finally
    InternetCloseHandle(hNet);
  end;
end;

{$ELSE}
uses
  fphttpclient, opensslsockets, Process;

function HttpGetCurl(const URL: string; TimeoutMs: Integer): string;
var
  Output: string;
begin
  if not RunCommand('curl', ['-fsSL', '--max-time', IntToStr((TimeoutMs + 999) div 1000), URL], Output,
    [poNoConsole]) then
    raise Exception.Create('curl failed for ' + URL);
  Result := Output;
end;

function HttpGet(const URL: string; TimeoutMs: Integer): string;
var
  Client: TFPHTTPClient;
begin
  try
    Client := TFPHTTPClient.Create(nil);
    try
      Client.ConnectTimeout := TimeoutMs;
      Client.IOTimeout := TimeoutMs;
      Client.AllowRedirect := True;
      Client.AddHeader('User-Agent', 'SA-MP Launcher');
      Result := Client.Get(URL);
    finally
      Client.Free;
    end;
  except
    Result := HttpGetCurl(URL, TimeoutMs);
  end;
end;
{$ENDIF}
end.
