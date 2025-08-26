object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Delphi Kactus Test'
  ClientHeight = 441
  ClientWidth = 635
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnCreate = FormCreate
  TextHeight = 15
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 635
    Height = 441
    ActivePage = TabClients
    Align = alClient
    TabOrder = 0
    object TabConnection: TTabSheet
      Caption = 'Conexion'
      object lblServer: TLabel
        Left = 200
        Top = 110
        Width = 48
        Height = 21
        Caption = 'Server:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object lblUsername: TLabel
        Left = 200
        Top = 146
        Width = 35
        Height = 21
        Caption = 'User:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object lblPassword: TLabel
        Left = 200
        Top = 186
        Width = 69
        Height = 21
        Caption = 'Password:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object lblDatabase: TLabel
        Left = 200
        Top = 222
        Width = 67
        Height = 21
        Caption = 'Database:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object editServer: TEdit
        Left = 290
        Top = 112
        Width = 121
        Height = 23
        TabOrder = 0
        Text = 'DAEORO'
      end
      object editUsername: TEdit
        Left = 290
        Top = 148
        Width = 121
        Height = 23
        TabOrder = 1
        Text = 'sa'
      end
      object editPass: TEdit
        Left = 290
        Top = 184
        Width = 121
        Height = 23
        ParentShowHint = False
        PasswordChar = '*'
        ShowHint = False
        TabOrder = 2
        Text = 'admin'
      end
      object editDatabase: TEdit
        Left = 290
        Top = 220
        Width = 121
        Height = 23
        TabOrder = 3
        Text = 'FacturacionDB'
      end
      object Button1: TButton
        Left = 264
        Top = 296
        Width = 113
        Height = 41
        Caption = 'Conectar'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 4
        OnClick = Button1Click
      end
    end
    object TabClients: TTabSheet
      Caption = 'Clientes'
      ImageIndex = 1
      OnEnter = TabClientsEnter
      object DBGridClientes: TDBGrid
        Left = 0
        Top = 0
        Width = 442
        Height = 411
        Align = alClient
        DataSource = DataModule3.DSClientes
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = 'Segoe UI'
        TitleFont.Style = []
      end
      object DBNavClientes: TDBNavigator
        Left = 254
        Top = 360
        Width = 166
        Height = 25
        DataSource = DataModule3.DSClientes
        VisibleButtons = [nbPost, nbCancel]
        TabOrder = 1
      end
      object Panel1: TPanel
        Left = 442
        Top = 0
        Width = 185
        Height = 411
        Align = alRight
        TabOrder = 2
        Visible = False
        object Label1: TLabel
          Left = 6
          Top = 45
          Width = 49
          Height = 17
          Caption = 'Nombre'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
        end
        object Label2: TLabel
          Left = 1
          Top = 1
          Width = 183
          Height = 21
          Align = alTop
          Alignment = taCenter
          Caption = 'Anadir Cliente'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          ExplicitWidth = 98
        end
        object Label3: TLabel
          Left = 6
          Top = 93
          Width = 54
          Height = 17
          Caption = 'Direccion'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
        end
        object Button2: TButton
          Left = 2
          Top = 376
          Width = 85
          Height = 25
          Caption = 'Confirmar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          OnClick = Button2Click
        end
        object Button3: TButton
          Left = 97
          Top = 376
          Width = 85
          Height = 25
          Caption = 'Cancelar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          OnClick = Button3Click
        end
        object Edit1: TEdit
          Left = 6
          Top = 64
          Width = 171
          Height = 23
          TabOrder = 2
        end
        object Edit2: TEdit
          Left = 6
          Top = 112
          Width = 171
          Height = 23
          TabOrder = 3
        end
      end
      object BtnDelete: TButton
        Left = 125
        Top = 360
        Width = 122
        Height = 25
        Caption = 'Eliminar Cliente'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 3
        OnClick = BtnDeleteClick
      end
      object BtnAdd: TButton
        Left = 7
        Top = 360
        Width = 113
        Height = 25
        Caption = 'Anadir Cliente'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 4
        OnClick = BtnAddClick
      end
    end
    object TabProductos: TTabSheet
      Caption = 'Productos'
      ImageIndex = 2
      OnEnter = TabProductosEnter
      object DBGridProductos: TDBGrid
        Left = 0
        Top = 0
        Width = 442
        Height = 411
        Align = alClient
        DataSource = DataModule3.DSProducts
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = 'Segoe UI'
        TitleFont.Style = []
      end
      object Panel2: TPanel
        Left = 442
        Top = 0
        Width = 185
        Height = 411
        Align = alRight
        TabOrder = 1
        Visible = False
        object Label4: TLabel
          Left = 6
          Top = 45
          Width = 49
          Height = 17
          Caption = 'Nombre'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
        end
        object Label5: TLabel
          Left = 1
          Top = 1
          Width = 183
          Height = 21
          Align = alTop
          Alignment = taCenter
          Caption = 'Anadir Producto'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          ExplicitWidth = 113
        end
        object Label6: TLabel
          Left = 6
          Top = 93
          Width = 30
          Height = 17
          Caption = 'Valor'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
        end
        object Button4: TButton
          Left = 2
          Top = 376
          Width = 85
          Height = 25
          Caption = 'Confirmar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          OnClick = Button4Click
        end
        object Button5: TButton
          Left = 97
          Top = 376
          Width = 85
          Height = 25
          Caption = 'Cancelar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          OnClick = Button5Click
        end
        object Edit3: TEdit
          Left = 6
          Top = 64
          Width = 171
          Height = 23
          TabOrder = 2
        end
        object Edit4: TEdit
          Left = 6
          Top = 112
          Width = 171
          Height = 23
          NumbersOnly = True
          TabOrder = 3
        end
      end
      object Button6: TButton
        Left = 7
        Top = 360
        Width = 113
        Height = 25
        Caption = 'Anadir Producto'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        OnClick = Button6Click
      end
      object Button7: TButton
        Left = 125
        Top = 360
        Width = 122
        Height = 25
        Caption = 'Eliminar Producto'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 3
        OnClick = Button7Click
      end
      object DBNavigator1: TDBNavigator
        Left = 254
        Top = 360
        Width = 166
        Height = 25
        DataSource = DataModule3.DSProducts
        VisibleButtons = [nbPost, nbCancel]
        TabOrder = 4
      end
    end
  end
end
