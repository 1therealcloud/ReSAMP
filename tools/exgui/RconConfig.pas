unit RconConfig;

{$mode delphi}{$H+}

interface

uses
  SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls;

type
  TfmRconConfig = class(TForm)
    edHost: TEdit;
    lbHost: TLabel;
    lbPassword: TLabel;
    edPassword: TEdit;
    bnConnect: TButton;
    bnCancel: TButton;
    procedure edHostKeyPress(Sender: TObject; var Key: Char);
    procedure bnCancelClick(Sender: TObject);
    procedure bnConnectClick(Sender: TObject);
    procedure edPasswordChange(Sender: TObject);
  private
  public
  end;

var
  fmRconConfig: TfmRconConfig;

implementation

uses
  SampPlatform;

{$R *.lfm}

procedure TfmRconConfig.edHostKeyPress(Sender: TObject; var Key: Char);
begin
  if not (Key in ['0'..'9','a'..'z','A'..'Z','.',':','-','_'])
    and (Key >= #32) then
    Key:= #0;
end;

procedure TfmRconConfig.bnCancelClick(Sender: TObject);
begin
  Close;
end;

procedure TfmRconConfig.bnConnectClick(Sender: TObject);
 var
  Server, Addr, Port: String;
begin
  Server:= edHost.Text;
  if Pos(':', Server) <> 0 then begin
    Addr:= Copy(Server, 1, Pos(':', Server)-1);
    Port:= Copy(Server, Pos(':', Server)+1, 5);
  end else begin
    Addr:= Server;
    Port:= '5193';
  end;
  if not RunProgram(ExtractFilePath(ParamStr(0)) + RconExeName, [Addr, Port, edPassword.Text],
    ExtractFilePath(ParamStr(0))) then
    MessageDlg('Unable to start ' + RconExeName + '.', mtError, [mbOk], 0);
  Close;
end;

procedure TfmRconConfig.edPasswordChange(Sender: TObject);
begin
  bnConnect.Enabled:= (edHost.Text <> '') and (edPassword.Text <> '');
end;
end.
