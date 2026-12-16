unit TabStrip;

{$mode delphi}{$H+}

interface

uses
  Classes, SysUtils, Math, Controls, Graphics, Types, LCLType, LCLIntf;

type
  TTabStrip = class(TCustomControl)
  private
    FTabs: TStringList;
    FTabIndex: Integer;
    FUnselectedColor: TColor;
    FSelectedColor: TColor;
    FBackgroundColor: TColor;
    FStartMargin: Integer;
    FEndMargin: Integer;
    FSoftTop: Boolean;
    FOnChange: TNotifyEvent;
    FMem: TBitmap;
    FStarts, FSizes: array of Integer;
    function EdgeWidth: Integer;
    function TabHeight: Integer;
    procedure CalcTabPositions;
    procedure SetTabIndex(Value: Integer);
    procedure TabsChanged(Sender: TObject);
  protected
    procedure Paint; override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Tabs: TStringList read FTabs;
    property TabIndex: Integer read FTabIndex write SetTabIndex;
    property UnselectedColor: TColor read FUnselectedColor write FUnselectedColor;
    property SelectedColor: TColor read FSelectedColor write FSelectedColor;
    property BackgroundColor: TColor read FBackgroundColor write FBackgroundColor;
    property StartMargin: Integer read FStartMargin write FStartMargin;
    property EndMargin: Integer read FEndMargin write FEndMargin;
    property SoftTop: Boolean read FSoftTop write FSoftTop;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
    property Font;
  end;

implementation

type
  TEdgePart = (epSelectedLeft, epUnselectedLeft, epSelectedRight, epUnselectedRight);

constructor TTabStrip.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ControlStyle := ControlStyle + [csOpaque, csCaptureMouse, csDoubleClicks];
  FTabs := TStringList.Create;
  FTabs.OnChange := TabsChanged;
  FTabIndex := -1;
  FStartMargin := 5;
  FEndMargin := 5;
  FSelectedColor := clBtnFace;
  FUnselectedColor := clWindow;
  FBackgroundColor := clBtnFace;
  FMem := TBitmap.Create;
  Width := 185;
  Height := 21;
end;

destructor TTabStrip.Destroy;
begin
  FMem.Free;
  FTabs.Free;
  inherited Destroy;
end;

procedure TTabStrip.TabsChanged(Sender: TObject);
begin
  if FTabIndex >= FTabs.Count then FTabIndex := FTabs.Count - 1;
  Invalidate;
end;

procedure TTabStrip.SetTabIndex(Value: Integer);
begin
  if (Value < -1) or (Value >= FTabs.Count) or (Value = FTabIndex) then Exit;
  FTabIndex := Value;
  Invalidate;
end;

function TTabStrip.EdgeWidth: Integer;
begin
  Result := Scale96ToForm(9);
end;

function TTabStrip.TabHeight: Integer;
begin
  Canvas.Font := Font;
  Result := Canvas.TextHeight('T') + Scale96ToForm(4);
end;

procedure TTabStrip.CalcTabPositions;
var
  Start, Stop, Index, Size: Integer;
begin
  Canvas.Font := Font;
  SetLength(FStarts, 0);
  SetLength(FSizes, 0);
  Start := Scale96ToForm(FStartMargin) + EdgeWidth;
  Stop := Width - Scale96ToForm(FEndMargin);
  Index := 0;
  while (Start < Stop) and (Index < FTabs.Count) do begin
    Size := Canvas.TextWidth(FTabs[Index]);
    if Start + Size + EdgeWidth > Stop then Break;
    SetLength(FStarts, Index + 1);
    SetLength(FSizes, Index + 1);
    FStarts[Index] := Start;
    FSizes[Index] := Size;
    Inc(Start, Size + EdgeWidth);
    Inc(Index);
  end;
end;

procedure TTabStrip.Paint;
var
  EW, A, H, TabH: Integer;
  Parts: array[TEdgePart] of TBitmap;

  procedure MakeParts;
  const
    MaskColor = clOlive;
  var
    P: TEdgePart;
  begin
    for P := Low(TEdgePart) to High(TEdgePart) do begin
      Parts[P] := TBitmap.Create;
      Parts[P].SetSize(EW, TabH);
      with Parts[P].Canvas do begin
        Brush.Color := MaskColor;
        Brush.Style := bsSolid;
        FillRect(Rect(0, 0, EW, TabH));
        Pen.Width := 1;
        case P of
          epUnselectedLeft: begin
            Pen.Color := clBtnShadow;
            PolyLine([Point(0, 0), Point(EW + 1, 0)]);
            Pen.Color := FUnselectedColor;
            Brush.Color := FUnselectedColor;
            Polygon([Point(A, 1), Point(EW - 1, H), Point(EW, H), Point(EW, 1), Point(A, 1)]);
            if FSoftTop then begin
              Pen.Color := FBackgroundColor;
              PolyLine([Point(A + 1, 1), Point(EW + 1, 1)]);
              Pen.Color := clWindowFrame;
              PolyLine([Point(A, 1), Point(EW - 1, H), Point(EW, H)]);
            end else begin
              Pen.Color := clWindowFrame;
              PolyLine([Point(0, 1), Point(EW + 1, 1), Point(A, 1), Point(EW - 1, H), Point(EW, H)]);
            end;
          end;
          epSelectedLeft: begin
            Pen.Color := FSelectedColor;
            Brush.Color := FSelectedColor;
            Polygon([Point(A, 0), Point(EW - 1, H), Point(EW, H), Point(EW, 0), Point(A, 0)]);
            Pen.Color := clBtnShadow;
            PolyLine([Point(0, 0), Point(A + 1, 0)]);
            Pen.Color := clBtnHighlight;
            PolyLine([Point(A + 1, 1), Point(EW, H + 1)]);
            Pen.Color := clWindowFrame;
            if FSoftTop then
              PolyLine([Point(A, 1), Point(EW - 1, H), Point(EW, H)])
            else
              PolyLine([Point(0, 1), Point(A, 1), Point(EW - 1, H), Point(EW, H)]);
          end;
          epUnselectedRight: begin
            Pen.Color := clBtnShadow;
            PolyLine([Point(-1, 0), Point(EW + 1, 0)]);
            Pen.Color := FUnselectedColor;
            Brush.Color := FUnselectedColor;
            Polygon([Point(EW - A, 1), Point(1, H), Point(0, H), Point(0, 1), Point(EW - A, 1)]);
            Pen.Color := clBtnShadow;
            PolyLine([Point(-1, 0), Point(EW + 1, 0)]);
            if FSoftTop then begin
              Pen.Color := FBackgroundColor;
              PolyLine([Point(0, 1), Point(EW - 1, 1)]);
              Pen.Color := clWindowFrame;
              PolyLine([Point(EW - A + 1, 1), Point(2, H), Point(-1, H)]);
            end else begin
              Pen.Color := clWindowFrame;
              PolyLine([Point(0, 1), Point(EW + 1, 1), Point(EW - A + 1, 1), Point(2, H), Point(-1, H)]);
            end;
          end;
          epSelectedRight: begin
            Pen.Color := FSelectedColor;
            Brush.Color := FSelectedColor;
            Polygon([Point(EW - A, 1), Point(2, H), Point(0, H), Point(0, 0), Point(EW + 1, 0)]);
            Pen.Color := clBtnShadow;
            PolyLine([Point(EW + 1, 0), Point(EW - A, 0), Point(EW - A, 1), Point(1, H), Point(-1, H)]);
            Pen.Color := clWindowFrame;
            if FSoftTop then
              PolyLine([Point(EW - A + 1, 1), Point(2, H), Point(-1, H)])
            else
              PolyLine([Point(EW, 1), Point(EW - A + 1, 1), Point(2, H), Point(-1, H)]);
          end;
        end;
      end;
      Parts[P].TransparentColor := MaskColor;
      Parts[P].Transparent := True;
    end;
  end;

  procedure PaintEdge(X: Integer; L, R: TEdgePart; Both: Boolean);
  begin
    FMem.Canvas.Draw(X, 0, Parts[L]);
    if Both then FMem.Canvas.Draw(X, 0, Parts[R]);
  end;

var
  Tab, Last: Integer;
  IsFirst, IsLast, IsSel, IsPrevSel: Boolean;
  R: TRect;
  TS: TTextStyle;
  P: TEdgePart;
begin
  EW := EdgeWidth;
  A := Scale96ToForm(3);
  TabH := TabHeight;
  H := TabH - 1;

  FMem.SetSize(ClientWidth, Max(ClientHeight, TabH + 5));
  CalcTabPositions;
  MakeParts;
  try
    with FMem.Canvas do begin
      Font := Self.Font;
      Brush.Style := bsSolid;
      Brush.Color := FBackgroundColor;
      FillRect(Rect(0, 0, FMem.Width, FMem.Height));
      if not FSoftTop then begin
        Pen.Color := clWindowFrame;
        MoveTo(0, 1);
        LineTo(FMem.Width + 1, 1);
      end;
    end;

    Last := High(FStarts);
    for Tab := 0 to Last do begin
      IsFirst := Tab = 0;
      IsLast := Tab = Last;
      IsSel := Tab = FTabIndex;
      IsPrevSel := Tab - 1 = FTabIndex;

      if IsFirst then begin
        if IsSel then PaintEdge(FStarts[Tab] - EW, epSelectedLeft, epSelectedLeft, False)
        else PaintEdge(FStarts[Tab] - EW, epUnselectedLeft, epUnselectedLeft, False);
      end else if IsPrevSel then
        PaintEdge(FStarts[Tab] - EW, epUnselectedLeft, epSelectedRight, True)
      else if IsSel then
        PaintEdge(FStarts[Tab] - EW, epUnselectedRight, epSelectedLeft, True)
      else
        PaintEdge(FStarts[Tab] - EW, epUnselectedLeft, epUnselectedRight, True);

      R := Rect(FStarts[Tab], 0, FStarts[Tab] + FSizes[Tab], TabH);
      with FMem.Canvas do begin
        Brush.Style := bsSolid;
        if IsSel then Brush.Color := FSelectedColor
        else Brush.Color := FUnselectedColor;
        FillRect(Rect(R.Left, Scale96ToForm(2), R.Right, R.Bottom));
        FillRect(Rect(R.Left, 0, R.Right, R.Bottom));

        Inc(R.Top, Scale96ToForm(2));
        TS := TextStyle;
        TS.Alignment := taCenter;
        TS.Layout := tlTop;
        TS.SingleLine := True;
        TS.Opaque := False;
        TS.Clipping := True;
        TS.ShowPrefix := True;
        Brush.Style := bsClear;
        TextRect(R, R.Left, R.Top, FTabs[Tab], TS);
        Brush.Style := bsSolid;
      end;

      if IsLast then begin
        if IsSel then P := epSelectedRight else P := epUnselectedRight;
        PaintEdge(FStarts[Tab] + FSizes[Tab], P, P, False);
      end;

      with FMem.Canvas do begin
        Pen.Color := clWindowFrame;
        MoveTo(FStarts[Tab], TabH - 1);
        LineTo(FStarts[Tab] + FSizes[Tab], TabH - 1);
        if IsSel then begin
          Pen.Color := clBtnShadow;
          MoveTo(FStarts[Tab], TabH - 2);
          LineTo(FStarts[Tab] + FSizes[Tab] + 1, TabH - 2);
        end else begin
          if FSoftTop then Pen.Color := FBackgroundColor
          else Pen.Color := clWindowFrame;
          MoveTo(FStarts[Tab], 1);
          LineTo(FStarts[Tab] + FSizes[Tab], 1);
          Pen.Color := clBtnShadow;
          MoveTo(FStarts[Tab], 0);
          LineTo(FStarts[Tab] + FSizes[Tab] + 1, 0);
        end;
      end;
    end;
  finally
    for P := Low(TEdgePart) to High(TEdgePart) do
      Parts[P].Free;
  end;

  Canvas.Draw(0, 0, FMem);
end;

procedure TTabStrip.MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  I, Extra, TabH: Integer;
begin
  inherited MouseDown(Button, Shift, X, Y);
  TabH := TabHeight;
  if (Button <> mbLeft) or (Y > TabH) then Exit;
  if Y < TabH div 2 then Extra := EdgeWidth div 3
  else Extra := EdgeWidth div 2;
  for I := 0 to High(FStarts) do
    if (X >= FStarts[I] - Extra) and (X <= FStarts[I] + FSizes[I] + Extra) then begin
      if I <> FTabIndex then begin
        FTabIndex := I;
        Invalidate;
        if Assigned(FOnChange) then FOnChange(Self);
      end;
      Exit;
    end;
end;
end.
