unit ExportFavorites;

{$mode delphi}{$H+}

interface

uses
  SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls;

type
  TfmExportFavorites = class(TForm)
    cbIncludeSavedPasswords: TCheckBox;
    bnOk: TButton;
  private
  public
  end;

var
  fmExportFavorites: TfmExportFavorites;

implementation

{$R *.lfm}
end.
