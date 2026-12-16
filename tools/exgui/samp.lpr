program samp;

{$mode delphi}{$H+}

uses
  {$IFDEF UNIX}
  cthreads,
  {$ENDIF}
  Interfaces, Forms,
  SampPlatform, QueryNet, HttpFetch, FindSort,
  Main, About, RconConfig, Settings, ServerProperties,
  ImportFavorites, ExportFavorites, MasterUpdate, unit_webrunform;

{$R *.res}

begin
  RequireDerivedFormResource := True;
  Application.Title := 'SA-MP 0.3';
  Application.Scaled := True;
  Application.Initialize;
  Application.CreateForm(TfmMain, fmMain);
  Application.CreateForm(TfmAbout, fmAbout);
  Application.CreateForm(TfmMasterUpdate, fmMasterUpdate);
  Application.CreateForm(Twnd_webrunform, wnd_webrunform);
  Application.Run;
end.
