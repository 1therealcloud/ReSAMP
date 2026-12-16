unit Main;

{$mode delphi}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ExtCtrls, ComCtrls,
  StdCtrls, Menus, LCLType, Types, Themes, TabStrip;

type

  TSplitter = class(ExtCtrls.TSplitter)
  protected
    procedure Paint; override;
  end;

  THeaderControl = class(ComCtrls.THeaderControl)
  public
    procedure PaintSection(Index: Integer); override;
  end;

  TToolBar = class(ComCtrls.TToolBar)
  protected
    procedure Paint; override;
  public
    SepUnder: array of TControl;
    LogoSlotAfter: TControl;
  end;

  TfmMain = class(TForm)
    sbMain: TStatusBar;
    mmMain: TMainMenu;
    miFile: TMenuItem;
    miExportFavoritesList: TMenuItem;
    N1: TMenuItem;
    miExit: TMenuItem;
    miServers: TMenuItem;
    miAddServer: TMenuItem;
    miHelp: TMenuItem;
    miAbout: TMenuItem;
    tbMain: TToolBar;
    pmServers: TPopupMenu;
    miTools: TMenuItem;
    ilMain: TImageList;
    tbSettings: TToolButton;
    tbCopyServerInfo: TToolButton;
    tbMasterServerUpdate: TToolButton;
    tbAbout: TToolButton;
    tbHelp: TToolButton;
    tbConnect: TToolButton;
    tbRefreshServer: TToolButton;
    tbAddServer: TToolButton;
    tbDeleteServer: TToolButton;
    tbServerProperties: TToolButton;
    pnBreakable: TPanel;
    gbFilter: TGroupBox;
    shFilterMode: TShape;
    shFilterMap: TShape;
    edFilterMode: TLabeledEdit;
    edFilterMap: TLabeledEdit;
    cbFilterEmpty: TCheckBox;
    cbFilterPassworded: TCheckBox;
    cbFilterFull: TCheckBox;
    gbInfo: TGroupBox;
    tbSpacer1: TToolButton;
    tbSpacer2: TToolButton;
    tbSpacer4: TToolButton;
    tbSpacer5: TToolButton;
    tbSpacer3: TToolButton;
    miConnect: TMenuItem;
    N2: TMenuItem;
    miDeleteServer: TMenuItem;
    miRefreshServer: TMenuItem;
    N3: TMenuItem;
    miMasterServerUpdate: TMenuItem;
    N4: TMenuItem;
    miCopyServerInfo: TMenuItem;
    miServerProperties: TMenuItem;
    miSettings: TMenuItem;
    miHelpTopics: TMenuItem;
    N6: TMenuItem;
    miImportFavoritesList: TMenuItem;
    piConnect: TMenuItem;
    N7: TMenuItem;
    piDeleteServer: TMenuItem;
    piRefreshServer: TMenuItem;
    N9: TMenuItem;
    piCopyServerInfo: TMenuItem;
    piServerProperties: TMenuItem;
    pnLine: TPanel;
    lbSIAddressLab: TLabel;
    lbSIModeLab: TLabel;
    lbSIMapLab: TLabel;
    lbSIPlayersLab: TLabel;
    lbSIPingLab: TLabel;
    lbSIPing: TLabel;
    lbSIPlayers: TLabel;
    lbSIMap: TLabel;
    lbSIMode: TLabel;
    edSIAddress: TEdit;
    pnSIDivider: TPanel;
    chSIPingChart: TPaintBox;
    tmSIPingUpdate: TTimer;
    miView: TMenuItem;
    miFilterServerInfo: TMenuItem;
    N10: TMenuItem;
    miStatusBar: TMenuItem;
    pmCopy: TPopupMenu;
    piCopy: TMenuItem;
    pnRight: TPanel;
    pnPlayers: TPanel;
    lbPlayers: TListBox;
    hcPlayers: THeaderControl;
    pnRules: TPanel;
    lbRules: TListBox;
    hcRules: THeaderControl;
    pnMain: TPanel;
    hcServers: THeaderControl;
    lbServers: TListBox;
    spRight: TSplitter;
    Splitter1: TSplitter;
    lblPlayerName: TLabel;
    N11: TMenuItem;
    miSamp: TMenuItem;
    tmrQueryQueueProcess: TTimer;
    edName: TEdit;
    label_url: TLabel;
    AddtoFavorites1: TMenuItem;
    imLogo: TImage;
    imPadlock: TImage;
    imPadlocked: TImage;
    tmrServerListUpdate: TTimer;
    ToolButton1: TToolButton;

    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormResize(Sender: TObject);

    procedure lbServersDrawItem(Control: TWinControl; Index: Integer;
      ARect: TRect; State: TOwnerDrawState);
    procedure lbPlayersDrawItem(Control: TWinControl; Index: Integer;
      ARect: TRect; State: TOwnerDrawState);
    procedure lbRulesDrawItem(Control: TWinControl; Index: Integer;
      ARect: TRect; State: TOwnerDrawState);
    procedure hcServersSectionResize(HeaderControl: TCustomHeaderControl;
      Section: THeaderSection);
    procedure hcServersSectionClick(HeaderControl: TCustomHeaderControl;
      Section: THeaderSection);
    procedure hcPlayersSectionResize(HeaderControl: TCustomHeaderControl;
      Section: THeaderSection);
    procedure hcRulesSectionResize(HeaderControl: TCustomHeaderControl;
      Section: THeaderSection);
    procedure pnBreakableResize(Sender: TObject);
    procedure chSIPingChartPaint(Sender: TObject);
    procedure tmSIPingUpdateTimer(Sender: TObject);
    procedure lbServersClick(Sender: TObject);
    procedure FilterChange(Sender: TObject);
    procedure lbServersContextPopup(Sender: TObject; MousePos: TPoint;
      var Handled: Boolean);
    procedure sbMainDrawPanel(StatusBar: TStatusBar; Panel: TStatusPanel;
      const Rect: TRect);
    procedure lbPlayersExit(Sender: TObject);
    procedure lbRulesExit(Sender: TObject);
    procedure piCopyClick(Sender: TObject);
    procedure pmCopyPopup(Sender: TObject);
    procedure tsServerListsChange(Sender: TObject);
    procedure tmrQueryQueueProcessTimer(Sender: TObject);
    procedure tmServerListUpdate(Sender: TObject);
    procedure label_urlClick(Sender: TObject);
    procedure imLogoClick(Sender: TObject);
    procedure miSampClick(Sender: TObject);

    procedure ImportFavoritesClick(Sender: TObject);
    procedure ExportFavoritesClick(Sender: TObject);
    procedure ExitClick(Sender: TObject);
    procedure miViewClick(Sender: TObject);
    procedure ToggleFilterServerInfo(Sender: TObject);
    procedure ToggleStatusBar(Sender: TObject);
    procedure ConnectClick(Sender: TObject);
    procedure AddServerClick(Sender: TObject);
    procedure DeleteServerClick(Sender: TObject);
    procedure RefreshServerClick(Sender: TObject);
    procedure MasterServerUpdateClick(Sender: TObject);
    procedure CopyServerInfoClick(Sender: TObject);
    procedure ServerPropertiesClick(Sender: TObject);
    procedure SettingsClick(Sender: TObject);
    procedure RemoteConsoleClick(Sender: TObject);
    procedure HelpTopicsClick(Sender: TObject);
    procedure AboutClick(Sender: TObject);
  private
    tsServerLists: TTabStrip;
    FRecvTimer: TTimer;
    FInRecv: Boolean;
    FSwitchingTab: Boolean;
    FNoSave: Boolean;
    FHeaderTexts: array of string;
    FPingHistory: array of Integer;
    FChartMax: Double;
    procedure ScaleHeaderPadlock;
    procedure RecvTimerTick(Sender: TObject);
    procedure SwitchServerList(NewTab: Integer);
    procedure SelectServerList(NewTab: Integer);
    procedure UpdateSortIndicator;
    function SelectedServer: Integer;
    procedure AddPingSample(Ping: Integer);
    procedure DrawRowBackground(LB: TListBox; Index: Integer; var ARect: TRect;
      State: TOwnerDrawState);
    procedure DrawCell(LB: TListBox; Section: THeaderSection; const ARect: TRect;
      const Text: string);
  public
    function GetClipBoardStr: String;
    procedure SetClipBoardStr(Str: String);
    procedure GetGTAExe;
    procedure GetModelCacheFolder;
    procedure UpdateServers;
    procedure AddServer(Server: String);
    procedure ImportFavorites(FileName: String; AddToFavs: Boolean);
    procedure ExportFavorites(FileName: String; ExportPasswords: Boolean);
    procedure QueryServerInfoParse(const SrcIP: String; SrcPort: Word; Buf: PByte; DataLen: Integer);
    procedure QueryServerInfo(Server: String; bPing: Boolean; bInfo: Boolean; bPlayers: Boolean; bRules: Boolean);
    procedure ServerConnect(Server: String; Port: String; Password: String);
  end;

  TPlayerInfo = record
    Name: String;
    Score: Integer;
  end;

  TRuleInfo = record
    Rule: String;
    Value: String;
  end;

  TServerInfo = record
    Address: String;
    DottedAddress: String;
    HasAddress: Boolean;
    Port: Integer;
    Tag: Word;

    HostName: String;
    Passworded: Boolean;
    Players: Integer;
    MaxPlayers: Integer;
    Ping: Integer;
    Mode: String;
    Map: String;

    ServerPassword: String;
    RconPassword: String;

    aPlayers: Array of TPlayerInfo;
    aRules: Array of TRuleInfo;
  end;

  TSortMode = (smHostName, smPlayers, smPing, smMode, smMap);

  TSortDir = (sdUp, sdDown);

const
  FavoritesFileVersion = 1;
  ServerListURL = 'https://api.open.mp/servers';
  QueriesPerTick = 10;

var
  fmMain: TfmMain;
  Servers: Array of TServerInfo;
  Filtered: Boolean = true;
  SortMode: TSortMode = smHostName;
  OldSortMode: TSortMode = smHostName;
  SortDir: TSortDir = sdUp;
  OldSortDir: TSortDir = sdUp;
  FileTag: Array[0..3] of AnsiChar = ('S','A','M','P');
  SelServer: Integer = -1;
  PingCounter: Integer = 0;
  MasterFile: Integer = 1;
  gta_sa_exe: String;
  model_cache: String;
  artwork_proxy: String;
  QueryQueue: TStringList;
  FavoritesChanged: Boolean;

implementation

uses
  Math, Clipbrd, LCLIntf, LazUTF8, fpjson, jsonparser, IntfGraphics, FPImage, GraphType, ImgList,
  FindSort, SampPlatform, QueryNet, HttpFetch,
  ImportFavorites, ExportFavorites, ServerProperties,
  RconConfig, Settings, About, unit_webrunform, MasterUpdate;

{$R *.lfm}

const
  PingHistoryLen = 61;

function FavoritesFile: string;
begin
  Result:= UserFilesPath + 'USERDATA.DAT';
end;

function CompareHostName(a, b: Pointer): Integer;
begin
  Result:= UTF8CompareText(TServerInfo(a^).HostName, TServerInfo(b^).HostName);
end;

function ComparePlayers(a, b: Pointer): Integer;
begin
  if TServerInfo(a^).Players > TServerInfo(b^).Players then
    Result:= 1
  else if TServerInfo(a^).Players = TServerInfo(b^).Players then
    Result:= 0
  else
    Result:= -1;
end;

function ComparePing(a, b: Pointer): Integer;
begin
  if TServerInfo(a^).Ping > TServerInfo(b^).Ping then
    Result:= 1
  else if TServerInfo(a^).Ping = TServerInfo(b^).Ping then
    Result:= 0
  else
    Result:= -1;
end;

function CompareMode(a, b: Pointer): Integer;
begin
  Result:= UTF8CompareText(TServerInfo(a^).Mode, TServerInfo(b^).Mode);
end;

function CompareMap(a, b: Pointer): Integer;
begin
  Result:= UTF8CompareText(TServerInfo(a^).Map, TServerInfo(b^).Map);
end;

function DarkenColor(Color: TColor): TColor;
var
  C: TColor;
begin
  Result:= Color;
  C:= ColorToRGB(Color);
  if (Red(C) > 26) and (Green(C) > 26) and (Blue(C) > 26) then
    Result:= RGBToColor(Red(C) - 26, Green(C) - 26, Blue(C) - 26);
end;

procedure SplitHostPort(const S: string; out Host: string; out Port: Integer);
var
  P: Integer;
begin
  P:= Pos(':', S);
  if P <> 0 then begin
    Host:= Copy(S, 1, P-1);
    Port:= StrToIntDef(Copy(S, P+1, 5), 7777);
  end else begin
    Host:= S;
    Port:= 7777;
  end;
end;

function ReadInt(Stream: TStream; out Value: Integer): Boolean;
begin
  Result:= Stream.Read(Value, 4) = 4;
end;

function ReadStr(Stream: TStream; out Value: RawByteString): Boolean;
var
  Len: Integer;
begin
  Value:= '';
  Result:= ReadInt(Stream, Len);
  if not Result then Exit;
  if (Len < 0) or (Len > Stream.Size - Stream.Position) then Exit(False);
  SetLength(Value, Len);
  if Len > 0 then
    Result:= Stream.Read(Value[1], Len) = Len;
end;

procedure WriteInt(Stream: TStream; Value: Integer);
begin
  Stream.WriteBuffer(Value, 4);
end;

procedure WriteStr(Stream: TStream; const Value: RawByteString);
begin
  WriteInt(Stream, Length(Value));
  if Value <> '' then
    Stream.WriteBuffer(Value[1], Length(Value));
end;

procedure TSplitter.Paint;
var
  W, H: Integer;
begin
  W:= ClientWidth;
  H:= ClientHeight;
  Canvas.Brush.Color:= clBtnFace;
  Canvas.FillRect(0, 0, W, H);
  if ResizeAnchor in [akLeft, akRight] then begin
    Canvas.Pen.Color:= clBtnShadow;    Canvas.Line(0, 0, 0, H);
    Canvas.Pen.Color:= clBtnHighlight; Canvas.Line(1, 0, 1, H);
    Canvas.Pen.Color:= clBtnShadow;    Canvas.Line(W-2, 0, W-2, H);
    Canvas.Pen.Color:= clBtnHighlight; Canvas.Line(W-1, 0, W-1, H);
  end else begin
    Canvas.Pen.Color:= clBtnShadow;    Canvas.Line(0, 0, W, 0);
    Canvas.Pen.Color:= clBtnHighlight; Canvas.Line(0, 1, W, 1);
    Canvas.Pen.Color:= clBtnShadow;    Canvas.Line(0, H-2, W, H-2);
    Canvas.Pen.Color:= clBtnHighlight; Canvas.Line(0, H-1, W, H-1);
  end;
end;

function EtchBitmap(Src: TCustomBitmap): TBitmap;
var
  SI, DI: TLazIntfImage;
  x, y: Integer;
  C, Hi, Sh: TFPColor;
  Shape: array of array of Boolean;
begin
  Hi:= TColorToFPColor(ColorToRGB(clBtnHighlight));
  Sh:= TColorToFPColor(ColorToRGB(clBtnShadow));
  SI:= Src.CreateIntfImage;
  DI:= TLazIntfImage.Create(0, 0, [riqfRGB, riqfAlpha]);
  try
    DI.DataDescription:= GetDescriptionFromDevice(0, SI.Width, SI.Height);
    DI.DataDescription.Init_BPP32_B8G8R8A8_BIO_TTB(SI.Width, SI.Height);
    DI.CreateData;
    DI.FillPixels(colTransparent);
    SetLength(Shape, SI.Width, SI.Height);
    for y:= 0 to SI.Height - 1 do
      for x:= 0 to SI.Width - 1 do begin
        C:= SI.Colors[x, y];
        Shape[x, y]:= (C.Alpha >= $8000) and
          not ((C.Red >= $F000) and (C.Green >= $F000) and (C.Blue >= $F000));
      end;
    for y:= 0 to SI.Height - 2 do
      for x:= 0 to SI.Width - 2 do
        if Shape[x, y] then DI.Colors[x + 1, y + 1]:= Hi;
    for y:= 0 to SI.Height - 1 do
      for x:= 0 to SI.Width - 1 do
        if Shape[x, y] then DI.Colors[x, y]:= Sh;
    Result:= TBitmap.Create;
    Result.LoadFromIntfImage(DI);
  finally
    DI.Free;
    SI.Free;
  end;
end;

function MakeEtchedImages(Src: TCustomImageList; AOwner: TComponent): TImageList;
var
  i, r: Integer;
  B: TBitmap;
  Bmps: array of TCustomBitmap;
begin
  Result:= TImageList.Create(AOwner);
  Result.Width:= Src.Width;
  Result.Height:= Src.Height;
  Result.Scaled:= Src.Scaled;
  SetLength(Bmps, Src.ResolutionCount);
  for i:= 0 to Src.Count - 1 do begin
    for r:= 0 to Src.ResolutionCount - 1 do begin
      B:= TBitmap.Create;
      try
        Src.ResolutionByIndex[r].GetBitmap(i, B);
        Bmps[r]:= EtchBitmap(B);
      finally
        B.Free;
      end;
    end;
    try
      Result.AddMultipleResolutions(Bmps);
    finally
      for r:= 0 to High(Bmps) do FreeAndNil(Bmps[r]);
    end;
  end;
end;

procedure TToolBar.Paint;

  procedure SepLine(X: Integer);
  begin
    ThemeServices.DrawElement(Canvas.Handle,
      ThemeServices.GetElementDetails(ttbSeparatorNormal),
      Rect(X, 0, X + Scale96ToForm(8), ButtonHeight));
  end;

var
  i: Integer;
begin
  inherited Paint;
  if not (Flat and ThemeServices.ThemesEnabled) then Exit;
  for i:= 0 to High(SepUnder) do
    if SepUnder[i].Visible then SepLine(SepUnder[i].Left);
  if LogoSlotAfter <> nil then SepLine(LogoSlotAfter.Left + LogoSlotAfter.Width);
end;

procedure THeaderControl.PaintSection(Index: Integer);
var
  Sec: THeaderSection;
  R: TRect;
  Details: TThemedElementDetails;
  X, Edge: Integer;
  Sz: TSize;
  TS: TTextStyle;
begin
  Sec:= Sections[Index];
  if not Sec.Visible then Exit;
  R:= Rect(Sec.Left, 0, Sec.Right, Height);
  if R.Right <= R.Left then Exit;

  if (Sec.State = hsPressed) and (Tag <> 1) then
    Details:= ThemeServices.GetElementDetails(thHeaderItemPressed)
  else
    Details:= ThemeServices.GetElementDetails(thHeaderItemNormal);
  ThemeServices.DrawElement(Canvas.Handle, Details, R);

  Edge:= Scale96ToForm(6);
  X:= R.Left + Edge;
  if (Images <> nil) and (Sec.ImageIndex >= 0) then begin
    Sz:= Images.SizeForPPI[ImagesWidth, Font.PixelsPerInch];
    Images.DrawForControl(Canvas, X, (R.Height - Sz.cy) div 2, Sec.ImageIndex, ImagesWidth, Self);
    Inc(X, Sz.cx + Edge);
  end;

  if Sec.Text <> '' then begin
    Canvas.Font:= Font;
    TS:= Canvas.TextStyle;
    TS.Alignment:= Sec.Alignment;
    TS.Layout:= tlCenter;
    TS.SingleLine:= true;
    TS.Clipping:= true;
    TS.EndEllipsis:= true;
    TS.Opaque:= false;
    Canvas.Brush.Style:= bsClear;
    Canvas.TextRect(Rect(X, R.Top, R.Right - Edge, R.Bottom), X, R.Top, Sec.Text, TS);
    Canvas.Brush.Style:= bsSolid;
  end;
end;

function TfmMain.GetClipBoardStr: String;
begin
  Result:= Clipboard.AsText;
end;

procedure TfmMain.SetClipBoardStr(Str: String);
begin
  Clipboard.AsText:= Str;
end;

function TfmMain.SelectedServer: Integer;
begin
  Result:= -1;
  if lbServers.ItemIndex = -1 then Exit;
  Result:= StrToIntDef(lbServers.Items.Strings[lbServers.ItemIndex], -1);
  if Result >= Length(Servers) then Result:= -1;
end;

procedure TfmMain.GetGTAExe;
var
  StartDir, Dir: String;
begin
  StartDir:= DetectGTAFolder;

  if SelectDirectory('Please locate your GTA: San Andreas installation...', StartDir, Dir) then begin
    gta_sa_exe:= IncludeTrailingPathDelimiter(Dir) + GameExeName;
    CfgWriteString('gta_sa_exe', gta_sa_exe);
  end;
end;

procedure TfmMain.GetModelCacheFolder;
var
  Dir: String;
begin
  if SelectDirectory('Please locate your model cache...', UserFilesPath + 'cache', Dir) then begin
    model_cache:= Dir;
    CfgWriteString('model_cache', model_cache);
  end;
end;

procedure TfmMain.FormCreate(Sender: TObject);
var
  i: Integer;
begin
  FavoritesChanged:= false;
  FChartMax:= 50;
  QueryQueue:= TStringList.Create;

  SetLength(FHeaderTexts, hcServers.Sections.Count);
  for i:= 0 to hcServers.Sections.Count - 1 do
    FHeaderTexts[i]:= hcServers.Sections[i].Text;

  tsServerLists:= TTabStrip.Create(Self);
  tsServerLists.Top:= pnBreakable.Top + pnBreakable.Height;
  tsServerLists.Align:= alBottom;
  tsServerLists.Height:= Scale96ToForm(21);
  tsServerLists.Font.PixelsPerInch:= PixelsPerInch;
  tsServerLists.Font.Name:= 'Arial';
  tsServerLists.Font.Height:= Scale96ToForm(-12);
  tsServerLists.Font.Style:= [fsBold];
  tsServerLists.Font.Color:= clBtnText;
  tsServerLists.StartMargin:= 0;
  tsServerLists.SoftTop:= true;
  tsServerLists.UnselectedColor:= clBtnShadow;
  tsServerLists.Tabs.Add('    Favorites   ');
  tsServerLists.Tabs.Add('    Internet    ');
  tsServerLists.Tabs.Add('     Hosted    ');
  tsServerLists.TabIndex:= 0;
  tsServerLists.OnChange:= tsServerListsChange;
  tsServerLists.Parent:= Self;

  SetLength(tbMain.SepUnder, 1);
  tbMain.SepUnder[0]:= lblPlayerName;
  tbMain.LogoSlotAfter:= ToolButton1;
  imLogo.Align:= alCustom;
  ToolButton1.Width:= Scale96ToForm(824 - 57) - ToolButton1.Left;
  FormResize(Self);
  tbMain.DisabledImages:= MakeEtchedImages(ilMain, Self);

  edFilterMode.EditLabel.AnchorParallel(akLeft, 0, shFilterMode);
  edFilterMap.EditLabel.AnchorParallel(akLeft, 0, shFilterMap);

  EnsureUserFilesFolder;

  if CfgValueExists('gta_sa_exe') then
    gta_sa_exe:= CfgReadString('gta_sa_exe')
  else
    GetGTAExe;

  model_cache:= CfgReadString('model_cache', '');
  artwork_proxy:= CfgReadString('artwork_proxy', '');
  edName.Text:= CfgReadString('PlayerName', '');

  Randomize;

  if not QueryOpen then
    MessageDlg('Unable to open the query socket.'#13#10'Servers will not respond.', mtError, [mbOk], 0);

  FRecvTimer:= TTimer.Create(Self);
  FRecvTimer.Interval:= 15;
  FRecvTimer.OnTimer:= RecvTimerTick;
  FRecvTimer.Enabled:= true;

  tmrQueryQueueProcess.Enabled:= true;
  tmrServerListUpdate.Enabled:= true;

  SwitchServerList(0);
  lbServersClick(Self);
  UpdateServers;
  UpdateSortIndicator;
end;

procedure TfmMain.FormDestroy(Sender: TObject);
begin
  if Assigned(FRecvTimer) then FRecvTimer.Enabled:= false;
  QueryClose;

  if not FNoSave then begin
    CfgWriteString('PlayerName', edName.Text);
    if (MasterFile = 0) and FavoritesChanged then begin
      ExportFavorites(FavoritesFile, True);
      FavoritesChanged:= False;
    end;
  end;

  FreeAndNil(QueryQueue);
end;

procedure TfmMain.ScaleHeaderPadlock;
begin
  with hcServers.Sections[0] do begin
    MaxWidth:= Scale96ToForm(28);
    MinWidth:= Scale96ToForm(28);
    Width:= Scale96ToForm(28);
  end;
end;

procedure TfmMain.FormShow(Sender: TObject);
var
  ServFull, ServAddr, ServPort, ServPass: String;
  NewServer: String;
  Port: Integer;
begin
  ScaleHeaderPadlock;
  lbServers.DoubleBuffered:= true;
  lbPlayers.DoubleBuffered:= true;
  lbRules.DoubleBuffered:= true;
  if lbServers.CanFocus then lbServers.SetFocus;

  if ParamCount > 0 then begin
    ServFull:= ParamStrUTF8(1);
    if ParamCount > 1 then
      ServPass:= ParamStrUTF8(2);
    if Copy(ServFull, 1, 7) = 'samp://' then begin
      ServFull:= StringReplace(ServFull, 'samp://', '', [rfReplaceAll, rfIgnoreCase]);
      ServFull:= StringReplace(ServFull, '/', '', [rfReplaceAll, rfIgnoreCase]);
      SplitHostPort(ServFull, ServAddr, Port);
      ServPort:= IntToStr(Port);
      wnd_webrunform.Label1.Caption:= 'Do you want to add ' + ServAddr + ':' + ServPort + ' to your favorites ' + LineEnding + 'or play on this server now?';
      case wnd_webrunform.ShowModal of
        mrOk: begin
          ServerConnect(ServAddr, ServPort, ServPass);
          Application.Terminate;
          Exit;
        end;
        mrYes: begin
          if not AcquireSingleInstance then begin
            Application.MessageBox('SA:MP is already running.'#10#10'You can only run one instance at a time.', 'SA:MP Error', MB_ICONERROR);
            FNoSave:= true;
            Application.Terminate;
            Exit;
          end;
          NewServer:= ServAddr + ':' + ServPort;
          if InputQuery('Add Server', 'Enter new server HOST:PORT...', NewServer) then
            if NewServer <> '' then
              AddServer(NewServer);
        end;
      end;
    end else begin
      SplitHostPort(ServFull, ServAddr, Port);
      ServerConnect(ServAddr, IntToStr(Port), ServPass);
      Application.Terminate;
      Exit;
    end;
  end;

  if not AcquireSingleInstance then begin
    Application.MessageBox('SA:MP is already running.'#10#10'You can only run one instance at a time.', 'SA:MP Error', MB_ICONERROR);
    FNoSave:= true;
    Application.Terminate;
  end;
end;

procedure TfmMain.FormResize(Sender: TObject);
var
  W: Integer;
begin
  W:= Scale96ToForm(57);
  imLogo.SetBounds(ClientWidth - W, ToolButton1.Top + Scale96ToForm(2), W, Scale96ToForm(26));
end;

procedure TfmMain.DrawRowBackground(LB: TListBox; Index: Integer; var ARect: TRect;
  State: TOwnerDrawState);
begin
  with LB.Canvas do begin
    if odSelected in State then begin
      Font.Color:= clHighlightText;
      Brush.Color:= clHighlight;
    end else begin
      Font.Color:= clWindowText;
      if (Index mod 2) = 1 then
        Brush.Color:= clWindow
      else
        Brush.Color:= DarkenColor(clWindow);
    end;
    Brush.Style:= bsSolid;
    FillRect(ARect);
    Pen.Color:= clBtnHighlight;
    Pen.Style:= psSolid;
    MoveTo(ARect.Right, ARect.Bottom-1);
    LineTo(ARect.Left, ARect.Bottom-1);
  end;
end;

procedure TfmMain.DrawCell(LB: TListBox; Section: THeaderSection; const ARect: TRect;
  const Text: string);
var
  R: TRect;
  TS: TTextStyle;
begin
  R:= Rect(Section.Left + 2, ARect.Top + 2, Section.Right - 2, ARect.Bottom - 2);
  TS:= LB.Canvas.TextStyle;
  TS.Opaque:= false;
  TS.Clipping:= true;
  TS.SingleLine:= true;
  TS.Wordbreak:= false;
  TS.Layout:= tlTop;
  TS.ShowPrefix:= true;
  LB.Canvas.Brush.Style:= bsClear;
  LB.Canvas.TextRect(R, R.Left, R.Top, Text, TS);
  LB.Canvas.Brush.Style:= bsSolid;
end;

procedure TfmMain.lbServersDrawItem(Control: TWinControl; Index: Integer;
  ARect: TRect; State: TOwnerDrawState);
var
  i, Idx: Integer;
  LB: TListBox;
  Sec: THeaderSections;
  R: TRect;
begin
  LB:= Control as TListBox;
  Idx:= StrToIntDef(LB.Items.Strings[Index], 0);
  if Idx >= Length(Servers) then Exit;
  Sec:= hcServers.Sections;

  DrawRowBackground(LB, Index, ARect, State);
  for i:= 0 to Sec.Count - 1 do begin
    LB.Canvas.MoveTo(Sec[i].Right-1, ARect.Top);
    LB.Canvas.LineTo(Sec[i].Right-1, ARect.Bottom);
  end;

  R:= Bounds(Scale96ToForm(7), ARect.Top + Scale96ToForm(1), Scale96ToForm(13), Scale96ToForm(14));
  if Servers[Idx].Passworded then
    LB.Canvas.StretchDraw(R, imPadlocked.Picture.Graphic)
  else
    LB.Canvas.StretchDraw(R, imPadlock.Picture.Graphic);

  DrawCell(LB, Sec[1], ARect, Servers[Idx].HostName);
  DrawCell(LB, Sec[2], ARect, IntToStr(Servers[Idx].Players) + ' / ' + IntToStr(Servers[Idx].MaxPlayers));
  if Servers[Idx].Ping = 9999 then
    DrawCell(LB, Sec[3], ARect, '-')
  else
    DrawCell(LB, Sec[3], ARect, IntToStr(Servers[Idx].Ping));
  DrawCell(LB, Sec[4], ARect, Servers[Idx].Mode);
  DrawCell(LB, Sec[5], ARect, Servers[Idx].Map);
end;

procedure TfmMain.lbPlayersDrawItem(Control: TWinControl; Index: Integer;
  ARect: TRect; State: TOwnerDrawState);
var
  Idx: Integer;
  LB: TListBox;
begin
  Idx:= SelectedServer;
  if Idx = -1 then Exit;
  if Index >= Length(Servers[Idx].aPlayers) then Exit;
  LB:= Control as TListBox;

  DrawRowBackground(LB, Index, ARect, State);
  LB.Canvas.MoveTo(hcPlayers.Sections[0].Right-2, ARect.Top);
  LB.Canvas.LineTo(hcPlayers.Sections[0].Right-2, ARect.Bottom);
  LB.Canvas.MoveTo(hcPlayers.Sections[1].Right-2, ARect.Top);
  LB.Canvas.LineTo(hcPlayers.Sections[1].Right-2, ARect.Bottom);

  DrawCell(LB, hcPlayers.Sections[0], ARect, Servers[Idx].aPlayers[Index].Name);
  DrawCell(LB, hcPlayers.Sections[1], ARect, IntToStr(Servers[Idx].aPlayers[Index].Score));
end;

procedure TfmMain.lbRulesDrawItem(Control: TWinControl; Index: Integer;
  ARect: TRect; State: TOwnerDrawState);
var
  Idx: Integer;
  LB: TListBox;
begin
  Idx:= SelectedServer;
  if Idx = -1 then Exit;
  if Index >= Length(Servers[Idx].aRules) then Exit;
  LB:= Control as TListBox;

  DrawRowBackground(LB, Index, ARect, State);
  LB.Canvas.MoveTo(hcRules.Sections[0].Right-2, ARect.Top);
  LB.Canvas.LineTo(hcRules.Sections[0].Right-2, ARect.Bottom);
  LB.Canvas.MoveTo(hcRules.Sections[1].Right-2, ARect.Top);
  LB.Canvas.LineTo(hcRules.Sections[1].Right-2, ARect.Bottom);

  DrawCell(LB, hcRules.Sections[0], ARect, Servers[Idx].aRules[Index].Rule);
  DrawCell(LB, hcRules.Sections[1], ARect, Servers[Idx].aRules[Index].Value);
end;

procedure TfmMain.hcServersSectionResize(HeaderControl: TCustomHeaderControl;
  Section: THeaderSection);
begin
  lbServers.Invalidate;
end;

procedure TfmMain.hcPlayersSectionResize(HeaderControl: TCustomHeaderControl;
  Section: THeaderSection);
begin
  lbPlayers.Invalidate;
end;

procedure TfmMain.hcRulesSectionResize(HeaderControl: TCustomHeaderControl;
  Section: THeaderSection);
begin
  lbRules.Invalidate;
end;

procedure TfmMain.UpdateSortIndicator;
var
  i: Integer;
begin
  for i:= 0 to High(FHeaderTexts) do
    hcServers.Sections[i].Text:= FHeaderTexts[i];
end;

procedure TfmMain.hcServersSectionClick(HeaderControl: TCustomHeaderControl;
  Section: THeaderSection);
const
  Modes: array[1..5] of TSortMode = (smHostName, smPlayers, smPing, smMode, smMap);
begin
  if (Section.Index < 1) or (Section.Index > 5) then Exit;

  if SortMode = Modes[Section.Index] then begin
    if SortDir = sdUp then
      SortDir:= sdDown
    else
      SortDir:= sdUp;
  end else begin
    SortMode:= Modes[Section.Index];
    if SortMode = smPlayers then
      SortDir:= sdDown
    else
      SortDir:= sdUp;
  end;

  UpdateSortIndicator;
  UpdateServers;
end;

procedure TfmMain.pnBreakableResize(Sender: TObject);
begin
  gbInfo.Width:= pnBreakable.Width - gbFilter.Width + 1;
  chSIPingChart.Width:= gbInfo.Width - Scale96ToForm(272);
  chSIPingChart.Visible:= chSIPingChart.Width > 50;
end;

procedure TfmMain.AddPingSample(Ping: Integer);
var
  n, i, MaxY: Integer;
begin
  if Ping < 1 then Ping:= 1;
  n:= Length(FPingHistory);
  if n >= PingHistoryLen then begin
    Move(FPingHistory[1], FPingHistory[0], (n-1) * SizeOf(Integer));
    FPingHistory[n-1]:= Ping;
  end else begin
    SetLength(FPingHistory, n+1);
    FPingHistory[n]:= Ping;
  end;
  MaxY:= 0;
  for i:= 0 to High(FPingHistory) do
    if FPingHistory[i] > MaxY then MaxY:= FPingHistory[i];
  FChartMax:= MaxY / 2 * 3;
  chSIPingChart.Invalidate;
end;

procedure TfmMain.chSIPingChartPaint(Sender: TObject);
const
  TickLen = 6;
  MinorTickLen = 3;
var
  C: TCanvas;
  W, H, i, X, Y, TitleX, TitleH, LabelW, LabelH, AxisX, AxisTop, AxisBottom: Integer;
  ChartL, ChartT, ChartR, ChartB: Integer;
  MaxV, Inc_, V, Steps: Double;
  MaxLabels: Integer;
  Pts: array of TPoint;
  S: string;

  function ValueToY(Value: Double): Integer;
  begin
    Result:= AxisBottom - Round(Value * (AxisBottom - AxisTop) / MaxV);
  end;

  procedure SmallDotsH(X0, X1, Y0: Integer; Color: TColor);
  var
    k: Integer;
  begin
    k:= X0;
    while k < X1 do begin
      C.Pixels[k, Y0]:= Color;
      Inc(k, 2);
    end;
  end;

begin
  C:= chSIPingChart.Canvas;
  W:= chSIPingChart.Width;
  H:= chSIPingChart.Height;
  C.Brush.Style:= bsSolid;
  C.Brush.Color:= clBtnFace;
  C.FillRect(0, 0, W, H);

  MaxV:= FChartMax;
  if MaxV <= 0 then MaxV:= 50;

  ChartL:= Round(W * 3 / 100);
  ChartR:= W - Round(W * 3 / 100);
  ChartT:= Round(H * 4 / 100);
  ChartB:= H - Round(H * 4 / 100);

  C.Font.Name:= 'Arial';
  C.Font.Height:= Scale96ToForm(-11);
  C.Font.Style:= [];
  C.Font.Color:= clBtnText;
  TitleH:= C.TextHeight('Ping');

  C.Font.Name:= 'Tahoma';
  LabelH:= C.TextHeight('0');

  AxisTop:= ChartT + 1;
  AxisBottom:= AxisTop + Round((ChartB - ChartT - 1) * 97 / 100);
  MaxLabels:= (AxisBottom - AxisTop) div Max(1, LabelH + LabelH * 10 div 100);
  if MaxLabels < 1 then MaxLabels:= 1;
  Inc_:= MaxV / MaxLabels;
  Steps:= 1;
  while Steps * 10 <= Inc_ do Steps:= Steps * 10;
  while Steps < 1 do Steps:= Steps * 10;
  if Inc_ <= Steps then Inc_:= Steps
  else if Inc_ <= Steps * 2 then Inc_:= Steps * 2
  else if Inc_ <= Steps * 5 then Inc_:= Steps * 5
  else Inc_:= Steps * 10;

  LabelW:= 0;
  V:= 0;
  while V <= MaxV + 1e-9 do begin
    LabelW:= Max(LabelW, C.TextWidth(FloatToStr(V)));
    V:= V + Inc_;
  end;

  TitleX:= ChartL - Scale96ToForm(5);
  AxisX:= TitleX + TitleH + Scale96ToForm(3) + LabelW + Scale96ToForm(TickLen);
  ChartL:= AxisX + Round((ChartR - AxisX) * 2 / 100);
  if ChartR - ChartL < 10 then Exit;

  C.Brush.Color:= clBlack;
  C.FillRect(ChartL, ChartT, ChartR + 1, ChartB + 1);

  C.Brush.Style:= bsClear;
  C.Font.Name:= 'Arial';
  C.Font.Orientation:= 900;
  C.TextOut(TitleX, (AxisTop + AxisBottom + C.TextWidth('Ping')) div 2, 'Ping');
  C.Font.Orientation:= 0;
  C.Font.Name:= 'Tahoma';

  C.Pen.Color:= clGray;
  C.Pen.Width:= 1;
  V:= 0;
  while V <= MaxV + 1e-9 do begin
    Y:= ValueToY(V);
    S:= FloatToStr(V);
    C.TextOut(AxisX - Scale96ToForm(TickLen) - C.TextWidth(S), Y - LabelH div 2, S);
    C.Line(AxisX - Scale96ToForm(TickLen), Y, AxisX, Y);
    if V + Inc_ / 2 <= MaxV then begin
      Y:= ValueToY(V + Inc_ / 2);
      SmallDotsH(AxisX - Scale96ToForm(MinorTickLen), AxisX, Y, clGray);
      SmallDotsH(ChartL + 1, ChartR, Y, $006F6F6F);
    end;
    V:= V + Inc_;
  end;
  C.Brush.Style:= bsSolid;

  if Length(FPingHistory) = 0 then Exit;
  SetLength(Pts, Length(FPingHistory));
  for i:= 0 to High(FPingHistory) do begin
    X:= ChartL + 1 + Round(i * (ChartR - ChartL - 1) / (PingHistoryLen - 1));
    Pts[i]:= Point(X, ValueToY(Min(FPingHistory[i], MaxV)));
  end;
  C.Pen.Color:= $000080FF;
  C.Pen.Width:= Scale96ToForm(2);
  C.ClipRect:= Rect(ChartL + 1, ChartT + 1, ChartR, ChartB);
  C.Clipping:= true;
  if Length(Pts) = 1 then
    C.Line(Pts[0].X, Pts[0].Y, Pts[0].X + 1, Pts[0].Y)
  else
    C.Polyline(Pts);
  C.Clipping:= false;
  C.Pen.Width:= 1;
end;

procedure TfmMain.tmServerListUpdate(Sender: TObject);
begin
  if QueryQueue.Count > 0 then
    UpdateServers;
  lbPlayers.Invalidate;
  lbRules.Invalidate;
end;

procedure TfmMain.tmSIPingUpdateTimer(Sender: TObject);
var
  Idx: Integer;
  PingOnly: Boolean;
begin
  Idx:= SelectedServer;
  if Idx = -1 then Exit;
  if not Active then Exit;

  if PingCounter = 5 then begin
    PingCounter:= 0;
    PingOnly:= false;
  end else begin
    Inc(PingCounter);
    PingOnly:= true;
  end;

  if PingOnly then
    QueryServerInfo(Servers[Idx].Address + ':' + IntToStr(Servers[Idx].Port) + '#' + IntToStr(Servers[Idx].Tag), true, false, false, false)
  else
    QueryServerInfo(Servers[Idx].Address + ':' + IntToStr(Servers[Idx].Port) + '#' + IntToStr(Servers[Idx].Tag), true, true, true, true);
end;

procedure TfmMain.tmrQueryQueueProcessTimer(Sender: TObject);
var
  n: Integer;
begin
  n:= 0;
  while (QueryQueue.Count > 0) and (n < QueriesPerTick) do begin
    QueryServerInfo(QueryQueue.Strings[0], false, true, false, false);
    QueryQueue.Delete(0);
    Inc(n);
  end;
end;

procedure TfmMain.RecvTimerTick(Sender: TObject);
var
  Buf: array[0..4095] of Byte;
  Len, Count: Integer;
  FromIP: string;
  FromPort: Word;
begin
  if FInRecv then Exit;
  FInRecv:= true;
  try
    Count:= 0;
    repeat
      FillChar(Buf, SizeOf(Buf), 0);
      Len:= QueryRecv(Buf, SizeOf(Buf) - 1, FromIP, FromPort);
      if Len > 0 then
        QueryServerInfoParse(FromIP, FromPort, @Buf[0], Len);
      Inc(Count);
    until (Len = -1) or (Count > 2000);
  finally
    FInRecv:= false;
  end;
end;

procedure TfmMain.lbServersClick(Sender: TObject);
var
  Enabled: Boolean;
begin
  if SelServer <> lbServers.ItemIndex then begin
    SelServer:= lbServers.ItemIndex;
    SetLength(FPingHistory, 0);
    chSIPingChart.Invalidate;
  end;
  lbPlayers.Clear;
  lbRules.Clear;

  Enabled:= lbServers.ItemIndex <> -1;

  tbDeleteServer.Enabled:= MasterFile = 0;
  miDeleteServer.Enabled:= tbDeleteServer.Enabled;

  tbConnect.Enabled:= Enabled;
  miConnect.Enabled:= Enabled;
  tbRefreshServer.Enabled:= Enabled;
  miRefreshServer.Enabled:= Enabled;
  tbCopyServerInfo.Enabled:= Enabled;
  miCopyServerInfo.Enabled:= Enabled;
  tbServerProperties.Enabled:= Enabled;
  miServerProperties.Enabled:= Enabled;

  if lbServers.ItemIndex = -1 then begin
    edSIAddress.Text:= '- - -';
    lbSIPlayers.Caption:= '- - -';
    lbSIPing.Caption:= '- - -';
    lbSIMode.Caption:= '- - -';
    lbSIMap.Caption:= '- - -';
    gbInfo.Caption:= ' Server Info ';
    Exit;
  end;

  RefreshServerClick(Self);
end;

procedure TfmMain.FilterChange(Sender: TObject);
begin
  UpdateServers;
end;

procedure TfmMain.UpdateServers;
var
  ActualIdx, Idx, i: Integer;
  OldServ: String;
  FilterList: TStringList;
  ItemFiltered: Boolean;
  TotServers, TotSlots, TotPlayers: Integer;
  NewServs: TStringList;
  TopIndexes: Array[1..3] of Integer;
  FilterMode, FilterMap: String;
  TopIndexSaved: Integer;
begin
  if QueryQueue = nil then Exit;
  TopIndexSaved:= lbServers.TopIndex;

  NewServs:= TStringList.Create;
  lbServers.Items.BeginUpdate;
  try
    TopIndexes[1]:= lbServers.TopIndex;
    TopIndexes[2]:= lbPlayers.TopIndex;
    TopIndexes[3]:= lbRules.TopIndex;

    Idx:= -1;
    OldServ:= '';
    ActualIdx:= lbServers.ItemIndex;
    if ActualIdx <> -1 then begin
      Idx:= StrToIntDef(lbServers.Items.Strings[ActualIdx], -1);
      if (Idx >= 0) and (Idx < Length(Servers)) then
        OldServ:= Servers[Idx].Address + ':' + IntToStr(Servers[Idx].Port)
      else
        Idx:= -1;
    end;

    if (OldSortMode <> SortMode) or (OldSortDir <> SortDir) then begin
      OldSortMode:= SortMode;
      OldSortDir:= SortDir;
      if Length(Servers) > 1 then
        case SortMode of
          smHostName: SortArray(Servers[0], 0, SizeOf(TServerInfo), 0, Length(Servers)-1, CompareHostName);
          smPlayers : SortArray(Servers[0], 0, SizeOf(TServerInfo), 0, Length(Servers)-1, ComparePlayers);
          smPing    : SortArray(Servers[0], 0, SizeOf(TServerInfo), 0, Length(Servers)-1, ComparePing);
          smMode    : SortArray(Servers[0], 0, SizeOf(TServerInfo), 0, Length(Servers)-1, CompareMode);
          smMap     : SortArray(Servers[0], 0, SizeOf(TServerInfo), 0, Length(Servers)-1, CompareMap);
        end;
      if Idx <> -1 then
        for i:= 0 to Length(Servers) -1 do
          if Servers[i].Address + ':' + IntToStr(Servers[i].Port) = OldServ then begin
            Idx:= i;
            break;
          end;
    end;

    if Filtered then begin
      FilterMode:= UTF8LowerCase(edFilterMode.Text);
      FilterMap:= UTF8LowerCase(edFilterMap.Text);
      FilterList:= TStringList.Create;
      for i:= 0 to Length(Servers) -1 do begin
        ItemFiltered:= false;
        if FilterMode <> '' then
          if Pos(FilterMode, UTF8LowerCase(Servers[i].Mode)) = 0 then
            ItemFiltered:= true;
        if FilterMap <> '' then
          if Pos(FilterMap, UTF8LowerCase(Servers[i].Map)) = 0 then
            ItemFiltered:= true;
        if cbFilterFull.Checked then
          if Servers[i].Players = Servers[i].MaxPlayers then
            ItemFiltered:= true;
        if cbFilterEmpty.Checked then
          if Servers[i].Players = 0 then
            ItemFiltered:= true;
        if cbFilterPassworded.Checked then
          if Servers[i].Passworded then
            ItemFiltered:= true;
        if (Servers[i].MaxPlayers < 1) and (MasterFile <> 0) then
          ItemFiltered:= true;
        if not ItemFiltered then
          FilterList.Add(IntToStr(i));
      end;

      if SortDir = sdDown then begin
        for i:= FilterList.Count -1 downto 0 do
          NewServs.Add(FilterList.Strings[i]);
      end else
        NewServs.Assign(FilterList);
      FilterList.Free;
    end else begin
      if SortDir = sdDown then begin
        for i:= Length(Servers) -1 downto 0 do
          if (Servers[i].MaxPlayers > 0) or (MasterFile = 0) then
            NewServs.Add(IntToStr(i));
      end else begin
        for i:= 0 to Length(Servers) -1 do
          if (Servers[i].MaxPlayers > 0) or (MasterFile = 0) then
            NewServs.Add(IntToStr(i));
      end;
    end;

    if lbServers.Items.Text <> NewServs.Text then begin
      lbServers.Items.Assign(NewServs);
      if TopIndexes[1] < lbServers.Items.Count then
        lbServers.TopIndex:= TopIndexes[1];
    end;

    if (Idx <> -1) and (Idx < Length(Servers)) then begin
      NewServs.Clear;
      for i:= 0 to Length(Servers[Idx].aPlayers)-1 do
        NewServs.Add(IntToStr(i));
      if lbPlayers.Items.Text <> NewServs.Text then begin
        lbPlayers.Items.Assign(NewServs);
        if TopIndexes[2] < lbPlayers.Items.Count then
          lbPlayers.TopIndex:= TopIndexes[2];
      end;

      NewServs.Clear;
      label_url.Caption:= '';
      for i:= 0 to Length(Servers[Idx].aRules)-1 do begin
        NewServs.Add(IntToStr(i));
        if Servers[Idx].aRules[i].Rule = 'weburl' then
          label_url.Caption:= Trim(Servers[Idx].aRules[i].Value);
      end;
      if lbRules.Items.Text <> NewServs.Text then begin
        lbRules.Items.Assign(NewServs);
        if TopIndexes[3] < lbRules.Items.Count then
          lbRules.TopIndex:= TopIndexes[3];
      end;
    end;
  finally
    NewServs.Free;
    lbServers.Items.EndUpdate;
  end;

  if OldServ <> '' then begin
    for i:= 0 to lbServers.Count -1 do begin
      Idx:= StrToInt(lbServers.Items.Strings[i]);
      if Servers[Idx].Address + ':' + IntToStr(Servers[Idx].Port) = OldServ then begin
        if lbServers.ItemIndex <> i then lbServers.ItemIndex:= i;
        break;
      end;
    end;
  end else if (ActualIdx <> -1) and (ActualIdx < lbServers.Items.Count) then
    lbServers.ItemIndex:= ActualIdx;

  if Filtered then begin
    Idx:= SelectedServer;
    if Idx <> -1 then begin
      edSIAddress.Text:= Servers[Idx].Address + ':' + IntToStr(Servers[Idx].Port);
      lbSIPlayers.Caption:= IntToStr(Servers[Idx].Players) + ' / ' + IntToStr(Servers[Idx].MaxPlayers);
      lbSIPing.Caption:= IntToStr(Servers[Idx].Ping);
      lbSIMode.Caption:= Servers[Idx].Mode;
      lbSIMap.Caption:= Servers[Idx].Map;
      gbInfo.Caption:= ' Server Info: ' + Servers[Idx].HostName + ' ';
    end;
  end;

  TotServers:= lbServers.Items.Count;
  TotSlots:= 0;
  TotPlayers:= 0;
  for i:= 0 to Length(Servers) -1 do begin
    Inc(TotSlots, Servers[i].MaxPlayers);
    Inc(TotPlayers, Servers[i].Players);
  end;
  sbMain.SimpleText:= 'Servers: '+IntToStr(TotPlayers)+' players, playing on '+IntToStr(TotServers)+' servers. ('+IntToStr(TotSlots)+' player slots available)';

  if (lbServers.ItemIndex = -1) and (lbServers.Items.Count > 0) then
    lbServers.ItemIndex:= 0;
  if (lbServers.Items.Count >= TopIndexSaved) and (TopIndexSaved < lbServers.Items.Count) then
    lbServers.TopIndex:= TopIndexSaved;
end;

procedure TfmMain.lbServersContextPopup(Sender: TObject; MousePos: TPoint;
  var Handled: Boolean);
begin
  Handled:= lbServers.ItemIndex = -1;
end;

procedure TfmMain.ImportFavoritesClick(Sender: TObject);
var
  OD: TOpenDialog;
  fmImportFavorites: TfmImportFavorites;
  AddToFavs: Boolean;
begin
  SelectServerList(0);

  OD:= TOpenDialog.Create(Self);
  try
    OD.DefaultExt:= 'fav';
    OD.Filter:= 'SA-MP Favorites List (*.fav)|*.fav';
    OD.Options:= [ofEnableSizing, ofFileMustExist];
    OD.Title:= 'Import Favorites';
    if not OD.Execute then Exit;

    fmImportFavorites:= TfmImportFavorites.Create(Application);
    fmImportFavorites.ShowModal;
    AddToFavs:= fmImportFavorites.rbAddToCurrent.Checked;
    fmImportFavorites.Free;

    ImportFavorites(OD.FileName, AddToFavs);
  finally
    OD.Free;
  end;

  ExportFavorites(FavoritesFile, true);
end;

procedure TfmMain.ImportFavorites(FileName: String; AddToFavs: Boolean);
var
  F: TFileStream;
  Version, Count, i, j, x, Port: Integer;
  Dubble: Boolean;
  ThisTag: Array[0..3] of AnsiChar;
  Address, HostName, SrvPass, RconPass: RawByteString;
begin
  try
    F:= TFileStream.Create(FileName, fmOpenRead or fmShareDenyWrite);
  except
    on E: Exception do begin
      MessageDlg('Cannot open ' + FileName + LineEnding + E.Message, mtError, [mbOk], 0);
      Exit;
    end;
  end;
  try
    if (F.Read(ThisTag[0], 4) <> 4) or not CompareMem(@ThisTag[0], @FileTag[0], 4) then begin
      MessageDlg('Invalid SA-MP file.', mtError, [mbOk], 0);
      Exit;
    end;
    if not ReadInt(F, Version) or (Version <> FavoritesFileVersion) then begin
      MessageDlg('Bad SA-MP favorites file version.'#13#10#13#10'Your client may need updating.', mtError, [mbOk], 0);
      Exit;
    end;
    if not ReadInt(F, Count) then Exit;

    if not AddToFavs then
      SetLength(Servers, 0);

    for j:= 1 to Count do begin
      if not ReadStr(F, Address) then Break;
      if not ReadInt(F, Port) then Break;
      if not ReadStr(F, HostName) then Break;
      if not ReadStr(F, SrvPass) then Break;
      if not ReadStr(F, RconPass) then Break;

      Dubble:= false;
      for x:= 0 to Length(Servers)-1 do
        if (Servers[x].Address = Address) and (Servers[x].Port = Port) then begin
          Dubble:= true;
          Break;
        end;
      if Dubble then Continue;

      i:= Length(Servers);
      SetLength(Servers, i+1);
      Servers[i].Address:= ServerStrToUTF8(Address);
      Servers[i].Port:= Port;
      Servers[i].HostName:= ServerStrToUTF8(HostName);
      Servers[i].ServerPassword:= ServerStrToUTF8(SrvPass);
      Servers[i].RconPassword:= ServerStrToUTF8(RconPass);
      Servers[i].Ping:= 9999;
      Servers[i].Tag:= Word(Servers[i].Port);

      QueryQueue.Add(Servers[i].Address + ':' + IntToStr(Servers[i].Port) + '#' + IntToStr(Servers[i].Tag));
    end;
  finally
    F.Free;
  end;

  UpdateServers;
end;

procedure TfmMain.ExportFavoritesClick(Sender: TObject);
var
  SD: TSaveDialog;
  fmExportFavorites: TfmExportFavorites;
  ExportPasswords: Boolean;
begin
  SelectServerList(0);

  SD:= TSaveDialog.Create(Self);
  try
    SD.DefaultExt:= 'fav';
    SD.Filter:= 'SA-MP Favorites List (*.fav)|*.fav';
    SD.Options:= [ofHideReadOnly, ofEnableSizing];
    SD.Title:= 'Export Favorites';
    if not SD.Execute then Exit;
    if FileExists(SD.FileName) then
      if MessageDlg('File '''+SD.FileName+''' already exists. Overwrite?', mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
        Exit;

    fmExportFavorites:= TfmExportFavorites.Create(Application);
    fmExportFavorites.ShowModal;
    ExportPasswords:= fmExportFavorites.cbIncludeSavedPasswords.Checked;
    fmExportFavorites.Free;

    ExportFavorites(SD.FileName, ExportPasswords);
  finally
    SD.Free;
  end;
end;

procedure TfmMain.ExportFavorites(FileName: String; ExportPasswords: Boolean);
var
  F: TFileStream;
  i: Integer;
begin
  try
    F:= TFileStream.Create(FileName, fmCreate);
    try
      F.WriteBuffer(FileTag[0], 4);
      WriteInt(F, FavoritesFileVersion);
      WriteInt(F, Length(Servers));
      for i:= 0 to Length(Servers)-1 do begin
        WriteStr(F, Servers[i].Address);
        WriteInt(F, Servers[i].Port);
        WriteStr(F, UTF8ToServerStr(Servers[i].HostName));
        if ExportPasswords then begin
          WriteStr(F, UTF8ToServerStr(Servers[i].ServerPassword));
          WriteStr(F, UTF8ToServerStr(Servers[i].RconPassword));
        end else begin
          WriteInt(F, 0);
          WriteInt(F, 0);
        end;
      end;
    finally
      F.Free;
    end;
  except
    on E: Exception do
      MessageDlg('Cannot write ' + FileName + LineEnding + E.Message, mtError, [mbOk], 0);
  end;
end;

procedure TfmMain.ExitClick(Sender: TObject);
begin
  Close;
end;

procedure TfmMain.miViewClick(Sender: TObject);
begin
  miFilterServerInfo.Checked:= Filtered;
  miStatusBar.Checked:= sbMain.Visible;
end;

procedure TfmMain.ToggleFilterServerInfo(Sender: TObject);
var
  Idx: Integer;
begin
  if Filtered then begin
    Filtered:= false;
    pnBreakable.Height:= 16;
    gbInfo.Caption:= ' Server Info ';
  end else begin
    Filtered:= true;
    pnBreakable.Height:= 100;
    pnBreakable.Top:= 0;
    Idx:= SelectedServer;
    if Idx <> -1 then
      gbInfo.Caption:= ' Server Info: ' + Servers[Idx].HostName + ' ';
  end;
  UpdateServers;
end;

procedure TfmMain.ToggleStatusBar(Sender: TObject);
begin
  sbMain.Visible:= not sbMain.Visible;
  sbMain.Top:= 10000;
end;

procedure TfmMain.ConnectClick(Sender: TObject);
var
  Idx: Integer;
  SrvPwd: String;
  NickName: String;
begin
  Idx:= SelectedServer;
  if Idx = -1 then Exit;

  SrvPwd:= Servers[Idx].ServerPassword;
  if Servers[Idx].Passworded then
    if not InputQuery('Server Password', 'This server requires a password...', SrvPwd) then
      Exit;
  if edName.Text = '' then begin
    NickName:= '';
    if not InputQuery('Who are you?', 'Enter your nickname/handle...', NickName) then
      Exit;
    if NickName = '' then
      Exit;
    edName.Text:= NickName;
  end;

  ServerConnect(Servers[Idx].Address, IntToStr(Servers[Idx].Port), SrvPwd);
end;

procedure TfmMain.AddServerClick(Sender: TObject);
var
  Server: String;
  Idx: Integer;
begin
  Server:= GetClipBoardStr;
  if MasterFile <> 0 then begin
    Idx:= SelectedServer;
    if Idx <> -1 then
      Server:= Servers[Idx].Address + ':' + IntToStr(Servers[Idx].Port);
    SelectServerList(0);
  end;
  if InputQuery('Add Server', 'Enter new server HOST:PORT...', Server) then
    if Server <> '' then
      AddServer(Server);
end;

procedure TfmMain.AddServer(Server: String);
var
  i, j: Integer;
begin
  Server:= Trim(Server);
  i:= Length(Servers);
  SetLength(Servers, i + 1);
  SplitHostPort(Server, Servers[i].Address, Servers[i].Port);
  Servers[i].HostName:= '(Retrieving info...) ' + Servers[i].Address + ':' + IntToStr(Servers[i].Port);
  for j:= 0 to i-1 do
    if (Servers[j].Address = Servers[i].Address) and (Servers[j].Port = Servers[i].Port) then begin
      SetLength(Servers, i);
      MessageDlg('This server is already on your list.', mtError, [mbOk], 0);
      UpdateServers;
      Exit;
    end;

  QueryQueue.Add(Server);
  ExportFavorites(FavoritesFile, true);
  FavoritesChanged:= true;
  UpdateServers;
end;

procedure TfmMain.DeleteServerClick(Sender: TObject);
var
  Idx, i: Integer;
begin
  if MasterFile <> 0 then Exit;
  Idx:= SelectedServer;
  if Idx = -1 then Exit;

  lbServers.Items.Delete(lbServers.ItemIndex);
  for i:= Idx to Length(Servers)-2 do
    Servers[i]:= Servers[i+1];
  SetLength(Servers, Length(Servers)-1);
  UpdateServers;

  ExportFavorites(FavoritesFile, true);
  FavoritesChanged:= true;
end;

procedure TfmMain.RefreshServerClick(Sender: TObject);
var
  Idx: Integer;
begin
  Idx:= SelectedServer;
  if Idx = -1 then Exit;
  QueryServerInfo(Servers[Idx].Address + ':' + IntToStr(Servers[Idx].Port) + '#' + IntToStr(Servers[Idx].Tag), true, true, true, true);
end;

procedure TfmMain.MasterServerUpdateClick(Sender: TObject);
var
  SL: TStringList;
  i, Port: Integer;
  Body, Entry, Host: string;
  Data: TJSONData;
  Item: TJSONData;
begin
  if MasterFile = 0 then Exit;

  fmMasterUpdate.Show;
  fmMasterUpdate.Update;
  Enabled:= false;
  Application.ProcessMessages;

  SL:= TStringList.Create;
  try
    try
      Body:= HttpGet(ServerListURL, 20000);
      Data:= GetJSON(Body);
      try
        if not (Data is TJSONArray) then
          raise Exception.Create('Unexpected reply from ' + ServerListURL);
        for i:= 0 to TJSONArray(Data).Count - 1 do begin
          Item:= TJSONArray(Data).Items[i];
          if not (Item is TJSONObject) then Continue;
          if (MasterFile = 2) and not TJSONObject(Item).Get('pr', false) then Continue;
          Entry:= Trim(TJSONObject(Item).Get('ip', ''));
          if Entry = '' then Continue;
          SplitHostPort(Entry, Host, Port);
          if (Host = '') or (Port <= 0) or (Port > 65535) then Continue;
          SL.Add(Host + ':' + IntToStr(Port));
        end;
      finally
        Data.Free;
      end;
    except
    end;

    QueryQueue.Clear;
    lbServers.Clear;
    lbPlayers.Clear;
    lbRules.Clear;
    SetLength(Servers, 0);
    ResolveCacheClear;

    SetLength(Servers, SL.Count);
    for i:= 0 to SL.Count -1 do begin
      Servers[i].HostName:= '(Retrieving info...) ' + SL.Strings[i];
      SplitHostPort(SL.Strings[i], Servers[i].Address, Servers[i].Port);
      Servers[i].Ping:= 9999;
      Servers[i].Tag:= Word(Servers[i].Port);
      QueryQueue.Add(SL.Strings[i] + '#' + IntToStr(Servers[i].Tag));
    end;
  finally
    SL.Free;
    Enabled:= true;
    fmMasterUpdate.Hide;
  end;
end;

procedure TfmMain.CopyServerInfoClick(Sender: TObject);
var
  Idx: Integer;
begin
  Idx:= SelectedServer;
  if Idx = -1 then Exit;

  SetClipBoardStr(
    'HostName: ' + Servers[Idx].HostName + LineEnding +
    'Address:  ' + Servers[Idx].Address + ':' + IntToStr(Servers[Idx].Port) + LineEnding +
    'Players:  ' + IntToStr(Servers[Idx].Players) + ' / ' + IntToStr(Servers[Idx].MaxPlayers) + LineEnding +
    'Ping:     ' + IntToStr(Servers[Idx].Ping) + LineEnding +
    'Mode:     ' + Servers[Idx].Mode + LineEnding +
    'Language: ' + Servers[Idx].Map);
end;

procedure TfmMain.ServerPropertiesClick(Sender: TObject);
var
  fmServerProperties: TfmServerProperties;
  Idx: Integer;
begin
  Idx:= SelectedServer;
  if Idx = -1 then Exit;

  fmServerProperties:= TfmServerProperties.Create(Application);
  with fmServerProperties do begin
    lbHostName.Caption:= Servers[Idx].HostName;
    edAddress.Text:= Servers[Idx].Address + ':' + IntToStr(Servers[Idx].Port);
    lbPlayers.Caption:= IntToStr(Servers[Idx].Players) + ' / ' + IntToStr(Servers[Idx].MaxPlayers);
    lbPing.Caption:= IntToStr(Servers[Idx].Ping);
    lbMode.Caption:= Servers[Idx].Mode;
    lbMap.Caption:= Servers[Idx].Map;
    edServerPassword.Text:= Servers[Idx].ServerPassword;
    edRconPassword.Text:= Servers[Idx].RconPassword;
    edServerPassword.Enabled:= Servers[Idx].Passworded;
    if not Servers[Idx].Passworded then
      edServerPassword.Color:= clBtnFace;
    ShowModal;
    Free;
  end;
end;

procedure TfmMain.RemoteConsoleClick(Sender: TObject);
var
  fmRconConfig: TfmRconConfig;
  Idx: Integer;
begin
  fmRconConfig:= TfmRconConfig.Create(Application);
  Idx:= SelectedServer;
  if Idx <> -1 then begin
    fmRconConfig.edHost.Text:= Servers[Idx].Address + ':' + IntToStr(Servers[Idx].Port);
    fmRconConfig.edPassword.Text:= Servers[Idx].RconPassword;
  end;
  fmRconConfig.ShowModal;
  fmRconConfig.Free;
end;

procedure TfmMain.SettingsClick(Sender: TObject);
var
  fmSettings: TfmSettings;
begin
  fmSettings:= TfmSettings.Create(Application);
  fmSettings.ShowModal;
  fmSettings.Free;
end;

procedure TfmMain.HelpTopicsClick(Sender: TObject);
begin
  OpenURL('https://www.open.mp/docs');
end;

procedure TfmMain.AboutClick(Sender: TObject);
begin
  fmAbout.ShowModal;
end;

procedure TfmMain.miSampClick(Sender: TObject);
begin
  OpenURL('https://www.open.mp/');
end;

procedure TfmMain.imLogoClick(Sender: TObject);
begin
  fmAbout.ShowModal;
end;

procedure TfmMain.label_urlClick(Sender: TObject);
var
  URL: string;
begin
  URL:= Trim((Sender as TLabel).Caption);
  if URL = '' then Exit;
  if Pos('://', URL) = 0 then
    URL:= 'http://' + URL;
  if (LowerCase(Copy(URL, 1, 7)) = 'http://') or (LowerCase(Copy(URL, 1, 8)) = 'https://') then
    OpenURL(URL);
end;

procedure TfmMain.piCopyClick(Sender: TObject);
begin
  SetClipBoardStr(edSIAddress.Text);
end;

procedure TfmMain.pmCopyPopup(Sender: TObject);
begin
  piCopy.Enabled:= edSIAddress.Text <> '- - -';
end;

procedure TfmMain.sbMainDrawPanel(StatusBar: TStatusBar;
  Panel: TStatusPanel; const Rect: TRect);
var
  Pcnt: Integer;
begin
  StatusBar.Canvas.Brush.Color:= clBtnFace;
  StatusBar.Canvas.Rectangle(Rect);
  StatusBar.Canvas.Brush.Color:= $00804000;
  Pcnt:= Round(((Rect.Right-Rect.Left) / 100.0) * 75.0);
  StatusBar.Canvas.Rectangle(Rect.Left, Rect.Top, Rect.Left+Pcnt, Rect.Bottom);
end;

procedure TfmMain.lbPlayersExit(Sender: TObject);
begin
  lbPlayers.ItemIndex:= -1;
end;

procedure TfmMain.lbRulesExit(Sender: TObject);
begin
  lbRules.ItemIndex:= -1;
end;

procedure TfmMain.tsServerListsChange(Sender: TObject);
begin
  if FSwitchingTab then Exit;
  SwitchServerList(tsServerLists.TabIndex);
end;

procedure TfmMain.SelectServerList(NewTab: Integer);
begin
  if (tsServerLists.TabIndex = NewTab) and (MasterFile = NewTab) then Exit;
  FSwitchingTab:= true;
  try
    tsServerLists.TabIndex:= NewTab;
  finally
    FSwitchingTab:= false;
  end;
  SwitchServerList(NewTab);
end;

procedure TfmMain.SwitchServerList(NewTab: Integer);
begin
  if (MasterFile = 0) and FavoritesChanged then begin
    ExportFavorites(FavoritesFile, true);
    FavoritesChanged:= False;
  end;

  QueryQueue.Clear;
  lbServers.Clear;
  lbPlayers.Clear;
  lbRules.Clear;
  SetLength(Servers, 0);

  if NewTab = 0 then
    if FileExists(FavoritesFile) then
      ImportFavorites(FavoritesFile, false);

  UpdateServers;

  tbMasterServerUpdate.Enabled:= NewTab <> 0;
  miMasterServerUpdate.Enabled:= NewTab <> 0;
  miAddServer.Enabled:= NewTab = 0;
  tbDeleteServer.Enabled:= NewTab = 0;
  miDeleteServer.Enabled:= NewTab = 0;
  piDeleteServer.Visible:= NewTab = 0;

  if lbServers.Count > 0 then
    lbServers.ItemIndex:= 0;
  MasterFile:= NewTab;
  lbServersClick(Self);
  if NewTab <> 0 then
    MasterServerUpdateClick(Self);
  ResolveCacheClear;
end;

procedure TfmMain.QueryServerInfoParse(const SrcIP: String; SrcPort: Word; Buf: PByte; DataLen: Integer);
var
  StrIP: String;
  i, Idx: Integer;
  Ping: LongWord;
  TempWord: Word;
  TempCard: LongWord;
  TempByte: Byte;
  TempInt: Integer;
  BufPos: Integer;
  Port: Word;
  Raw: RawByteString;
  RepaintServerList, RepaintPlayerList, RepaintRulesList: Boolean;

  function Avail(N: Integer): Boolean;
  begin
    Result:= BufPos + N <= DataLen;
  end;

  function ReadByteStr(Len: Integer): string;
  begin
    if not Avail(Len) then Len:= DataLen - BufPos;
    if Len < 0 then Len:= 0;
    SetLength(Raw, Len);
    if Len > 0 then Move(Buf[BufPos], Raw[1], Len);
    Inc(BufPos, Len);
    Result:= ServerStrToUTF8(Raw);
  end;

begin
  if DataLen < 11 then Exit;
  if not CompareMem(Buf, @FileTag[0], 4) then Exit;

  StrIP:= IntToStr(Buf[4])+'.'+IntToStr(Buf[5])+'.'+IntToStr(Buf[6])+'.'+IntToStr(Buf[7]);
  Move(Buf[8], Port, 2);
  Port:= LEtoN(Port);

  if SrcIP <> StrIP then Exit;

  Idx:= -1;
  for i:= 0 to Length(Servers)-1 do begin
    if Servers[i].Port <> SrcPort then Continue;
    if not Servers[i].HasAddress then begin
      Servers[i].DottedAddress:= ResolveHost(Servers[i].Address);
      Servers[i].HasAddress:= true;
    end;
    if (Servers[i].Address = SrcIP) or (Servers[i].DottedAddress = SrcIP) then begin
      Idx:= i;
      break;
    end;
  end;
  if Idx = -1 then Exit;

  if (Servers[Idx].Tag <> 0) and (Servers[Idx].Tag <> Port) then Exit;

  RepaintServerList:= false;
  RepaintPlayerList:= false;
  RepaintRulesList:= false;

  case Chr(Buf[10]) of
    'p':
    begin
      if DataLen = 15 then begin
        Move(Buf[11], Ping, 4);
        Ping:= LEtoN(Ping);
        Ping:= NowMs - Ping;
        Servers[Idx].Ping:= Ping;
        if SelectedServer = Idx then
          AddPingSample(Servers[Idx].Ping);
        RepaintServerList:= true;
      end;
    end;

    'i':
    begin
      BufPos:= 11;
      if not Avail(5) then Exit;

      TempByte:= Buf[BufPos];
      Inc(BufPos, 1);
      Servers[Idx].Passworded:= TempByte <> 0;

      Move(Buf[BufPos], TempWord, 2);
      TempWord:= LEtoN(TempWord);
      if TempWord > 1000 then TempWord:= 1000;
      Inc(BufPos, 2);
      Servers[Idx].Players:= TempWord;

      Move(Buf[BufPos], TempWord, 2);
      TempWord:= LEtoN(TempWord);
      if TempWord > 1000 then TempWord:= 1000;
      Inc(BufPos, 2);
      Servers[Idx].MaxPlayers:= TempWord;

      if Servers[Idx].Players > Servers[Idx].MaxPlayers then
        Servers[Idx].Players:= Servers[Idx].MaxPlayers;

      Servers[Idx].HostName:= '-';
      Servers[Idx].Mode:= '-';
      Servers[Idx].Map:= '-';

      if Avail(4) then begin
        Move(Buf[BufPos], TempCard, 4);
        TempCard:= LEtoN(TempCard);
        if (TempCard > 0) and (TempCard < 64) then begin
          Inc(BufPos, 4);
          Servers[Idx].HostName:= ReadByteStr(TempCard);

          if Avail(4) then begin
            Move(Buf[BufPos], TempCard, 4);
            TempCard:= LEtoN(TempCard);
            if (TempCard > 0) and (TempCard < 40) then begin
              Inc(BufPos, 4);
              Servers[Idx].Mode:= ReadByteStr(TempCard);

              if Avail(4) then begin
                Move(Buf[BufPos], TempCard, 4);
                TempCard:= LEtoN(TempCard);
                if (TempCard > 0) and (TempCard < 40) then begin
                  Inc(BufPos, 4);
                  Servers[Idx].Map:= ReadByteStr(TempCard);
                end;
              end;
            end;
          end;
        end;
      end;

      RepaintServerList:= true;

      QueryServerInfo(Servers[Idx].Address+':'+IntToStr(Servers[Idx].Port)+'#'+IntToStr(Servers[Idx].Tag), true, false, false, false);
    end;

    'c':
    begin
      BufPos:= 11;
      if not Avail(2) then Exit;
      Move(Buf[BufPos], TempWord, 2);
      TempWord:= LEtoN(TempWord);
      if TempWord > 100 then TempWord:= 100;
      Inc(BufPos, 2);
      Servers[Idx].Players:= TempWord;
      SetLength(Servers[Idx].aPlayers, TempWord);

      for i:= 0 to TempWord -1 do begin
        if not Avail(1) then begin
          SetLength(Servers[Idx].aPlayers, i);
          break;
        end;
        TempByte:= Buf[BufPos];
        Inc(BufPos, 1);
        Servers[Idx].aPlayers[i].Name:= ReadByteStr(TempByte);
        TempInt:= 0;
        if Avail(4) then begin
          Move(Buf[BufPos], TempInt, 4);
          TempInt:= LEtoN(TempInt);
        end;
        Inc(BufPos, 4);
        if TempInt > 1000000 then TempInt:= 1000000;
        if TempInt < 0 then TempInt:= 0;
        Servers[Idx].aPlayers[i].Score:= TempInt;
      end;

      RepaintPlayerList:= true;
    end;

    'r':
    begin
      BufPos:= 11;
      if not Avail(2) then Exit;
      Move(Buf[BufPos], TempWord, 2);
      TempWord:= LEtoN(TempWord);
      if TempWord > 30 then TempWord:= 30;
      Inc(BufPos, 2);
      SetLength(Servers[Idx].aRules, TempWord);

      for i:= 0 to TempWord -1 do begin
        if not Avail(1) then begin
          SetLength(Servers[Idx].aRules, i);
          break;
        end;
        TempByte:= Buf[BufPos];
        Inc(BufPos, 1);
        Servers[Idx].aRules[i].Rule:= ReadByteStr(TempByte);
        if not Avail(1) then begin
          SetLength(Servers[Idx].aRules, i+1);
          break;
        end;
        TempByte:= Buf[BufPos];
        Inc(BufPos, 1);
        Servers[Idx].aRules[i].Value:= ReadByteStr(TempByte);
      end;

      RepaintRulesList:= true;
    end;
  end;

  if QueryQueue.Count <= 0 then
    UpdateServers;

  if RepaintServerList then
    lbServers.Invalidate;
  if RepaintPlayerList then
    lbPlayers.Invalidate;
  if RepaintRulesList then
    lbRules.Invalidate;
end;

procedure TfmMain.QueryServerInfo(Server: String; bPing: Boolean; bInfo: Boolean; bPlayers: Boolean; bRules: Boolean);
var
  Buf: array[0..14] of Byte;
  Ticks: LongWord;
  Host, IP: String;
  Port, Tag: Word;
  ColPos, TagPos: Integer;
  Parts: TStringArray;
  i: Integer;
begin
  Tag:= 0;
  ColPos:= Pos(':', Server);
  TagPos:= Pos('#', Server);
  if ColPos <> 0 then begin
    Host:= Copy(Server, 1, ColPos-1);
    if TagPos <> 0 then begin
      Port:= StrToIntDef(Copy(Server, ColPos+1, TagPos-(ColPos+1)), 7777);
      Tag:= StrToIntDef(Copy(Server, TagPos+1, Length(Server)-TagPos), 0);
    end else
      Port:= StrToIntDef(Copy(Server, ColPos+1, Length(Server)-ColPos), 7777);
  end else begin
    Host:= Server;
    Port:= 7777;
  end;
  if Tag = 0 then
    Tag:= Port;

  IP:= ResolveHost(Host);
  if IP = '' then Exit;

  FillChar(Buf, SizeOf(Buf), 0);
  Buf[0]:= Ord('S');
  Buf[1]:= Ord('A');
  Buf[2]:= Ord('M');
  Buf[3]:= Ord('P');
  Parts:= IP.Split(['.']);
  for i:= 0 to 3 do
    Buf[4+i]:= StrToIntDef(Parts[i], 0);
  Buf[8]:= Lo(Tag);
  Buf[9]:= Hi(Tag);

  if bInfo then begin
    Buf[10]:= Ord('i');
    QuerySend(IP, Port, Buf, 11);
  end;

  if bPing then begin
    Buf[10]:= Ord('p');
    Ticks:= NtoLE(NowMs);
    Move(Ticks, Buf[11], 4);
    QuerySend(IP, Port, Buf, 15);
  end;

  if bPlayers then begin
    Buf[10]:= Ord('c');
    QuerySend(IP, Port, Buf, 11);
  end;

  if bRules then begin
    Buf[10]:= Ord('r');
    QuerySend(IP, Port, Buf, 11);
  end;
end;

procedure TfmMain.ServerConnect(Server: String; Port: String; Password: String);
var
  IP: String;
  Args: array of string;
begin
  if not FileExists(gta_sa_exe) then begin
    MessageDlg('GTA: San Andreas executable not found.'#13#10'('+gta_sa_exe+')'#13#10#13#10'Please locate it now.', mtError, [mbOk], 0);
    GetGTAExe;
  end;
  if not FileExists(gta_sa_exe) then begin
    MessageDlg('GTA: San Andreas executable STILL not found.'#13#10'('+gta_sa_exe+')'#13#10#13#10'Aborting launch.', mtError, [mbOk], 0);
    Exit;
  end;

  IP:= ResolveHost(Server);
  if IP = '' then IP:= Server;

  Args:= ['-c', '-n', edName.Text, '-h', IP, '-p', Port];
  if Password <> '' then
    Args:= Args + ['-z', Password];

  if not RunProgram(gta_sa_exe, Args, ExtractFilePath(gta_sa_exe)) then
    MessageDlg('Unable to execute.', mtError, [mbOk], 0);
end;
end.
