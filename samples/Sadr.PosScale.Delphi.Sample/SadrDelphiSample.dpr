program SadrDelphiSample;

uses
  Vcl.Forms,
  MainForm in 'MainForm.pas' {ScaleForm},
  SadrScaleClient in 'SadrScaleClient.pas';

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'SADR POS Scale - Delphi Sample';
  Application.CreateForm(TScaleForm, ScaleForm);
  Application.Run;
end.
