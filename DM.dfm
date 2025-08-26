object DataModule3: TDataModule3
  Height = 480
  Width = 640
  object FDConnection1: TFDConnection
    Params.Strings = (
      'Database=FacturacionDB'
      'User_Name=sa'
      'Password=admin'
      'Server=DAEORO'
      'DriverID=MSSQL')
    Left = 568
    Top = 40
  end
  object DSClientes: TDataSource
    Left = 568
    Top = 96
  end
  object FDQuery1: TFDQuery
    Connection = FDConnection1
    Left = 568
    Top = 272
  end
  object DSProducts: TDataSource
    Left = 568
    Top = 152
  end
  object FDQuery2: TFDQuery
    Connection = FDConnection1
    Left = 568
    Top = 328
  end
end
