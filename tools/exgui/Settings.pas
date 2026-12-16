unit Settings;

{$mode delphi}{$H+}

interface

uses
  SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Buttons;

type
  TfmSettings = class(TForm)
    bnSave: TButton;
    bnCancel: TButton;
    gbPasswords: TGroupBox;
    cbSaveServerPasswords: TCheckBox;
    cbSaveRconPasswords: TCheckBox;
    edInstallLoc: TEdit;
    Label1: TLabel;
    sbBrowse: TSpeedButton;
    lblModelCacheTag: TLabel;
    edCacheLoc: TEdit;
    sbBrowseCache: TSpeedButton;
    lblProxyAddr: TLabel;
    edProxyAddress: TEdit;
    procedure bnSaveClick(Sender: TObject);
    procedure bnCancelClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure sbBrowseClick(Sender: TObject);
    procedure sbBrowseCacheClick(Sender: TObject);
  private
  public
  end;

var
  fmSettings: TfmSettings;

implementation

uses Main, SampPlatform;

{$R *.lfm}

procedure TfmSettings.bnSaveClick(Sender: TObject);
begin
  CfgWriteBool('SaveServPasses', cbSaveServerPasswords.Checked);
  CfgWriteBool('SaveRconPasses', cbSaveRconPasswords.Checked);
  CfgWriteString('artwork_proxy', edProxyAddress.Text);
  artwork_proxy:= edProxyAddress.Text;
  Close;
end;

procedure TfmSettings.bnCancelClick(Sender: TObject);
begin
  Close;
end;

procedure TfmSettings.FormCreate(Sender: TObject);
begin
  cbSaveServerPasswords.Checked:= CfgReadBool('SaveServPasses', cbSaveServerPasswords.Checked);
  cbSaveRconPasswords.Checked:= CfgReadBool('SaveRconPasses', cbSaveRconPasswords.Checked);

  edInstallLoc.Text:= ExtractFilePath(gta_sa_exe);
  edCacheLoc.Text:= model_cache;
  edProxyAddress.Text:= artwork_proxy;
end;

procedure TfmSettings.sbBrowseClick(Sender: TObject);
begin
  fmMain.GetGTAExe;
  edInstallLoc.Text:= ExtractFilePath(gta_sa_exe);
end;

procedure TfmSettings.sbBrowseCacheClick(Sender: TObject);
begin
  fmMain.GetModelCacheFolder;
  edCacheLoc.Text:= model_cache;
end;
end.
