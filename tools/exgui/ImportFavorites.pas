unit ImportFavorites;

{$mode delphi}{$H+}

interface

uses
  SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls;

type
  TfmImportFavorites = class(TForm)
    rbAddToCurrent: TRadioButton;
    rbReplaceCurrent: TRadioButton;
    bnOk: TButton;
  private
  public
  end;

var
  fmImportFavorites: TfmImportFavorites;

implementation

{$R *.lfm}
end.
