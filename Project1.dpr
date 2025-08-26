program Project1;

uses
  Vcl.Forms,
  MainForm in 'MainForm.pas' {Form1},
  DM in 'DM.pas' {DataModule3: TDataModule};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TDataModule3, UDM);
  Application.Run;
end.
