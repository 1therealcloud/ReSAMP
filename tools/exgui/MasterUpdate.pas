unit MasterUpdate;

{$mode delphi}{$H+}

interface

uses
  SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls;

type
  TfmMasterUpdate = class(TForm)
    lblPleaseWait: TLabel;
    lblUpdating: TLabel;
  private
  public
  end;

var
  fmMasterUpdate: TfmMasterUpdate;

implementation

{$R *.lfm}
end.
