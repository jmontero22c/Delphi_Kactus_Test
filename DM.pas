unit DM;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MSSQL,
  FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait, FireDAC.Stan.Param, FireDAC.DatS,
  FireDAC.DApt.Intf, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TDataModule3 = class(TDataModule)
    FDConnection1: TFDConnection;
    DSClientes: TDataSource;
    FDQuery1: TFDQuery;
    DSProducts: TDataSource;
    FDQuery2: TFDQuery;
  private
    { Private declarations }
  public
    { Public declarations }
    procedure GetClients;
    procedure GetProducts;
    procedure DeleteClient;
    procedure DeleteProduct;
    function InsertClients(name: string; address: string): string;
    function InsertProducts(name: string; value: Integer): string;
    function ConnectDB(server: string; database: string; user: string; pass: string): string;
  end;

var
  UDM: TDataModule3;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

function TDataModule3.ConnectDB(server: string; database: string; user: string; pass: string): string;
begin
  FDConnection1.Params.Clear;
  FDConnection1.Params.Add('DriverID=MSSQL');
  FDConnection1.Params.Add('Server='+server);
  FDConnection1.Params.Add('Database='+database);
  FDConnection1.Params.Add('User_Name='+user);
  FDConnection1.Params.Add('Password='+pass);
  FDConnection1.Params.Add('OSAuthent=No');

  try
    UDM.FDConnection1.Connected := True;
  except on E: Exception do
    begin
      Result := E.ToString();
    end;
  end;
end;

procedure TDataModule3.GetClients;
begin
  FDQuery1.Connection := UDM.FDConnection1;
  FDQuery1.SQL.Text := 'SELECT * FROM CLIENTES';
  FDQuery1.Active := True;

  UDM.DSClientes.DataSet := UDM.FDQuery1;
end;

procedure TDataModule3.GetProducts;
begin
  FDQuery2.Connection := UDM.FDConnection1;
  FDQuery2.SQL.Text := 'SELECT * FROM PRODUCTOS';
  FDQuery2.Active := True;

  UDM.DSProducts.DataSet := UDM.FDQuery2;
end;

function TDataModule3.InsertClients(name: string; address: string): string;
begin
  try
    FDConnection1.StartTransaction;
    FDQuery1.Close;
    FDQuery1.SQL.Text := 'INSERT INTO CLIENTES (NOMBRE_CLIENTE, DIRECCION) ' +
                  'VALUES (:NOMBRE, :DIRECCION); ';

    FDQuery1.ParamByName('NOMBRE').Value := name;
    FDQuery1.ParamByName('DIRECCION').Value := address;
    FDQuery1.ExecSQL;

    FDConnection1.Commit;
  except
    on E: Exception do
      begin
        FDConnection1.Rollback;
        GetClients;
        Result := E.ToString();
      end;
  end;
end;

function TDataModule3.InsertProducts(name: string; value: Integer): string;
begin
  try
    FDConnection1.StartTransaction;
    FDQuery2.Close;
    FDQuery2.SQL.Text := 'INSERT INTO PRODUCTOS (NOMBRE_PRODDUCTO, VALOR) ' +
                  'VALUES (:NOMBRE, :VALOR); ';

    FDQuery2.ParamByName('NOMBRE').Value := name;
    FDQuery2.ParamByName('VALOR').Value := value;
    FDQuery2.ExecSQL;

    FDConnection1.Commit;
  except
    on E: Exception do
      begin
        FDConnection1.Rollback;
        GetProducts;
        Result := E.ToString();
      end;
  end;
end;

procedure TDataModule3.DeleteProduct;
begin
  FDQuery2.Delete;
end;

procedure TDataModule3.DeleteClient;
begin
  FDQuery1.Delete;
end;

end.
