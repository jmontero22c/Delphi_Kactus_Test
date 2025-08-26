unit MainForm;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf,
  FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys,
  FireDAC.VCLUI.Wait, Data.DB, FireDAC.Comp.Client, Vcl.StdCtrls,
  FireDAC.Phys.MSSQL, FireDAC.Phys.MSSQLDef, FireDAC.Stan.Param, FireDAC.DatS,
  FireDAC.DApt.Intf, FireDAC.DApt, FireDAC.Comp.DataSet, Vcl.Grids, Vcl.DBGrids,
  Vcl.ExtCtrls, Vcl.Buttons, Vcl.DBCtrls, DM;

type
  TForm1 = class(TForm)
    PageControl1: TPageControl;
    TabConnection: TTabSheet;
    TabClients: TTabSheet;
    editServer: TEdit;
    lblServer: TLabel;
    lblUsername: TLabel;
    editUsername: TEdit;
    editPass: TEdit;
    lblPassword: TLabel;
    lblDatabase: TLabel;
    editDatabase: TEdit;
    Button1: TButton;
    DBGridClientes: TDBGrid;
    DBNavClientes: TDBNavigator;
    TabProductos: TTabSheet;
    Panel1: TPanel;
    Label1: TLabel;
    BtnDelete: TButton;
    BtnAdd: TButton;
    Button2: TButton;
    Button3: TButton;
    Edit1: TEdit;
    Edit2: TEdit;
    Label2: TLabel;
    Label3: TLabel;
    DBGridProductos: TDBGrid;
    Panel2: TPanel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Button4: TButton;
    Button5: TButton;
    Edit3: TEdit;
    Edit4: TEdit;
    Button6: TButton;
    Button7: TButton;
    DBNavigator1: TDBNavigator;
    procedure Button1Click(Sender: TObject);
    procedure TabClientsEnter(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BtnAddClick(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure BtnDeleteClick(Sender: TObject);
    procedure TabProductosEnter(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button7Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.BtnAddClick(Sender: TObject);
begin
  Panel1.Visible := True;
  BtnAdd.Visible := False;
  BtnDelete.Visible := False;
  Edit1.Text := '';
  Edit2.Text := '';
end;

procedure TForm1.BtnDeleteClick(Sender: TObject);
begin
  if MessageDlg('¿Eliminar cliente?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    UDM.DeleteClient;
end;

procedure TForm1.Button1Click(Sender: TObject);
var result: string;
begin
  result := UDM.ConnectDB(editServer.Text,editDatabase.Text,editUsername.Text,editPass.Text);
  if result.IsEmpty then
  begin
    TabClients.TabVisible := True;
    TabProductos.TabVisible := True;
    ShowMessage('Conexión exitosa a SQL Server');
  end
  else
  begin
    ShowMessage('Error de conexión: ' + result);
    TabClients.TabVisible := False;
    TabProductos.TabVisible := False;
  end;
end;

//Insertar Productos
procedure TForm1.Button4Click(Sender: TObject);
var name, value, result: string;
begin
  name    := Edit3.Text;
  value   := Edit4.Text;

  if name.IsEmpty or value.IsEmpty then
  begin
    ShowMessage('No puede haber campos vacios');
    Exit;
  end;

  result := UDM.InsertProducts(name,StrToInt(value));

  if(result.IsEmpty) then
  begin
    Panel2.Visible := False;
    Button6.Visible := True;
    Button7.Visible := True;
    Edit3.Text := '';
    Edit4.Text := '';
    UDM.GetProducts;
  end
  else
  begin
    ShowMessage('Error Insertando Valores: '+result);
  end;
end;

//Insertar Clientes
procedure TForm1.Button2Click(Sender: TObject);
var name, address, result: string;
begin
  name    := Edit1.Text;
  address := Edit2.Text;

  if name.IsEmpty then
  begin
    ShowMessage('El campo Nombre no puede ser vacio');
    Exit;
  end;

  result := UDM.InsertClients(name, address);

  if(result.IsEmpty) then
  begin
    Panel1.Visible := False;
    BtnAdd.Visible := True;
    BtnDelete.Visible := True;
    Edit1.Text := '';
    Edit2.Text := '';
    UDM.GetClients;
  end
  else
  begin
    ShowMessage('Error Insertando Valores: '+result);
  end;
end;

//Ocultar "Anadir Clientes"
procedure TForm1.Button3Click(Sender: TObject);
begin
  Panel1.Visible := False;
  BtnAdd.Visible := True;
  BtnDelete.Visible := True;
  Edit1.Text := '';
  Edit2.Text := '';
end;

//Ocultar "Anadir Productos"
procedure TForm1.Button5Click(Sender: TObject);
begin
  Panel2.Visible := False;
  Button6.Visible := True;
  Button7.Visible := True;
  Edit3.Text := '';
  Edit4.Text := '';
end;

procedure TForm1.Button6Click(Sender: TObject);
begin
  Panel2.Visible := True;
  Button6.Visible := False;
  Button7.Visible := False;
  Edit3.Text := '';
  Edit4.Text := '';
end;

procedure TForm1.Button7Click(Sender: TObject);
begin
  if MessageDlg('¿Eliminar producto?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    UDM.DeleteProduct;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  TabClients.TabVisible := False;
  TabProductos.TabVisible := False;
end;

procedure TForm1.TabClientsEnter(Sender: TObject);
begin
  UDM.GetClients;
end;

procedure TForm1.TabProductosEnter(Sender: TObject);
begin
  UDM.GetProducts;
end;

end.
