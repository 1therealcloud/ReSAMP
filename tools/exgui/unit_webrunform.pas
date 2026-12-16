unit unit_webrunform;

{$mode delphi}{$H+}

interface

uses
  SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Buttons;

type
  Twnd_webrunform = class(TForm)
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    Label1: TLabel;

    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);

  private
  public
  end;

var
  wnd_webrunform: Twnd_webrunform;

implementation

{$R *.lfm}

procedure Twnd_webrunform.BitBtn2Click(Sender: TObject);
begin
  ModalResult:= mrCancel;
end;

procedure Twnd_webrunform.BitBtn3Click(Sender: TObject);
begin
  ModalResult:= mrOk;
end;

procedure Twnd_webrunform.BitBtn1Click(Sender: TObject);
begin
  ModalResult:= mrYes;
end;
end.
