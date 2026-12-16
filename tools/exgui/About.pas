unit About;

{$mode delphi}{$H+}

interface

uses
  SysUtils, Classes, Graphics, Controls, Forms, ExtCtrls;

type
  TfmAbout = class(TForm)
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormClick(Sender: TObject);
  private
    FTimer: TTimer;
    FBuffer: TBitmap;
    FRollY: Double;
    FLastTick: QWord;
    procedure TimerTick(Sender: TObject);
    procedure PaintCredits(Sender: TObject);
  end;

  TCreditLine = record
    Line: String;
    Color: TColor;
    Bold: Boolean;
  end;

const
  NO_LINE     = TColor(-1);
  COLOR_TITLE = TColor($000080FF);
  COLOR_NAME  = TColor($00FFFFFF);
  COLOR_URL   = TColor($00FFAA00);

  LINE_SPACING = 20;
  ROLL_START   = 300;
  ROLL_SPEED   = 20.0;

var
  CreditLines: Array[0..45] of TCreditLine =
  (
    (Line: 'San Andreas'; Color: COLOR_NAME; Bold: true),
    (Line: 'Multiplayer'; Color: COLOR_TITLE; Bold: true),

    (Line: ''; Color: NO_LINE; Bold: false),
    (Line: ''; Color: NO_LINE; Bold: false),

    (Line: 'Coding:'; Color: COLOR_TITLE; Bold: true),
    (Line: ''; Color: NO_LINE; Bold: false),
    (Line: 'Kalcor'; Color: COLOR_NAME; Bold: false),
    (Line: 'spookie'; Color: COLOR_NAME; Bold: false),

    (Line: ''; Color: NO_LINE; Bold: false),
    (Line: ''; Color: NO_LINE; Bold: false),

    (Line: 'Past coders:'; Color: COLOR_TITLE; Bold: true),
    (Line: ''; Color: NO_LINE; Bold: false),
    (Line: 'Y_Less'; Color: COLOR_NAME; Bold: false),

    (Line: ''; Color: NO_LINE; Bold: false),
    (Line: ''; Color: NO_LINE; Bold: false),

    (Line: 'Beta Testing:'; Color: COLOR_TITLE; Bold: true),
    (Line: ''; Color: NO_LINE; Bold: false),
    (Line: 'BlueG, cessil, CrazyBob'; Color: COLOR_NAME; Bold: false),
    (Line: 'DamianC, dugi, d0'; Color: COLOR_NAME; Bold: false),
    (Line: 'Jay, JernejL, kaisersouse'; Color: COLOR_NAME; Bold: false),
    (Line: 'KingJ, Matite, Mmartin'; Color: COLOR_NAME; Bold: false),
    (Line: 'RayW, Si|ent, Wicko'; Color: COLOR_NAME; Bold: false),

    (Line: ''; Color: NO_LINE; Bold: false),
    (Line: ''; Color: NO_LINE; Bold: false),
    (Line: ''; Color: NO_LINE; Bold: false),
    (Line: ''; Color: NO_LINE; Bold: false),
    (Line: ''; Color: NO_LINE; Bold: false),
    (Line: ''; Color: NO_LINE; Bold: false),
    (Line: ''; Color: NO_LINE; Bold: false),
    (Line: ''; Color: NO_LINE; Bold: false),

    (Line: 'www.sa-mp.com'; Color: COLOR_URL; Bold: true),

    (Line: ''; Color: NO_LINE; Bold: false),
    (Line: ''; Color: NO_LINE; Bold: false),
    (Line: ''; Color: NO_LINE; Bold: false),
    (Line: ''; Color: NO_LINE; Bold: false),
    (Line: ''; Color: NO_LINE; Bold: false),
    (Line: ''; Color: NO_LINE; Bold: false),
    (Line: ''; Color: NO_LINE; Bold: false),
    (Line: ''; Color: NO_LINE; Bold: false),
    (Line: ''; Color: NO_LINE; Bold: false),
    (Line: ''; Color: NO_LINE; Bold: false),
    (Line: ''; Color: NO_LINE; Bold: false),
    (Line: ''; Color: NO_LINE; Bold: false),
    (Line: ''; Color: NO_LINE; Bold: false),
    (Line: ''; Color: NO_LINE; Bold: false),
    (Line: ''; Color: NO_LINE; Bold: false)
  );

  fmAbout: TfmAbout;

implementation

{$R *.lfm}

procedure TfmAbout.FormCreate(Sender: TObject);
begin
  FBuffer:= TBitmap.Create;
  FTimer:= TTimer.Create(Self);
  FTimer.Enabled:= false;
  FTimer.Interval:= 25;
  FTimer.OnTimer:= TimerTick;
  OnPaint:= PaintCredits;
end;

procedure TfmAbout.FormDestroy(Sender: TObject);
begin
  FBuffer.Free;
end;

procedure TfmAbout.FormShow(Sender: TObject);
begin
  FRollY:= ROLL_START;
  FLastTick:= GetTickCount64;
  FTimer.Enabled:= true;
end;

procedure TfmAbout.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  FTimer.Enabled:= false;
end;

procedure TfmAbout.FormClick(Sender: TObject);
begin
  Close;
end;

procedure TfmAbout.TimerTick(Sender: TObject);
var
  Now: QWord;
begin
  Now:= GetTickCount64;
  FRollY:= FRollY - ROLL_SPEED * (Now - FLastTick) / 1000.0;
  FLastTick:= Now;
  if FRollY < -((High(CreditLines) * 12) + 50) then
    FRollY:= ROLL_START;
  Invalidate;
end;

procedure TfmAbout.PaintCredits(Sender: TObject);
var
  i, Y, W, H: Integer;
begin
  W:= ClientWidth - 4;
  H:= ClientHeight - 4;
  if (W <= 0) or (H <= 0) then Exit;
  FBuffer.SetSize(W, H);
  with FBuffer.Canvas do begin
    Brush.Style:= bsSolid;
    Brush.Color:= clBlack;
    FillRect(0, 0, W, H);
    Brush.Style:= bsClear;
    Font.Name:= 'Arial';
    Font.Height:= -18;
    Font.Quality:= fqAntialiased;
    Y:= Round(FRollY);
    for i:= 0 to High(CreditLines) do begin
      if (CreditLines[i].Color <> NO_LINE) and (Y > -LINE_SPACING) and (Y < H) then begin
        Font.Color:= CreditLines[i].Color;
        if CreditLines[i].Bold then
          Font.Style:= [fsBold]
        else
          Font.Style:= [];
        TextOut((W - TextWidth(CreditLines[i].Line)) div 2, Y, CreditLines[i].Line);
      end;
      Inc(Y, LINE_SPACING);
    end;
  end;
  Canvas.Brush.Color:= Color;
  Canvas.FillRect(0, 0, ClientWidth, ClientHeight);
  Canvas.Draw(2, 2, FBuffer);
end;
end.
