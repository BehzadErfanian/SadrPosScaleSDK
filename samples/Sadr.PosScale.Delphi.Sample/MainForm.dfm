object ScaleForm: TScaleForm
  Left = 0
  Top = 0
  BorderStyle = bsSingle
  BorderIcons = [biSystemMenu, biMinimize]
  Caption = 'SADR POS Scale - Delphi Sample'
  ClientHeight = 392
  ClientWidth = 512
  Font.Name = 'Tahoma'
  Font.Height = -14
  Position = poScreenCenter
  OnCreate = FormCreate
  OnCloseQuery = FormCloseQuery
  object Brand: TImage
    Left = 16
    Top = 12
    Width = 112
    Height = 44
    Proportional = True
    Stretch = True
    Center = True
  end
  object BrandText: TLabel
    Left = 140
    Top = 24
    Width = 350
    Height = 26
    Caption = 'Powered by SADR POS Scale'

  end
  object PortEdit: TEdit
    Left = 16
    Top = 68
    Width = 90
    Height = 25
    Text = '18765'

  end
  object TokenEdit: TEdit
    Left = 120
    Top = 68
    Width = 242
    Height = 25
    PasswordChar = '*'
    MaxLength = 64
    TextHint = 'API token'
  end
  object ConnectButton: TButton
    Left = 376
    Top = 66
    Width = 120
    Height = 29
    Caption = 'Connect'
    OnClick = ConnectClick
  end
  object WeightLabel: TLabel
    Left = 16
    Top = 108
    Width = 480
    Height = 72
    Caption = '--.--- kg'
    AutoSize = False
    Alignment = taCenter
    Font.Height = -44
    Font.Style = [fsBold]
    ParentFont = False
  end
  object StateLabel: TLabel
    Left = 16
    Top = 190
    Width = 480
    Height = 24
    Caption = 'Not connected'
    AutoSize = False
  end
  object ZeroButton: TButton
    Left = 16
    Top = 228
    Width = 150
    Height = 38
    Caption = 'Zero'
    OnClick = ZeroClick
    Enabled = False
  end
  object TareButton: TButton
    Left = 180
    Top = 228
    Width = 150
    Height = 38
    Caption = 'Tare'
    OnClick = TareClick
    Enabled = False
  end
  object ClearButton: TButton
    Left = 344
    Top = 228
    Width = 152
    Height = 38
    Caption = 'Clear tare'
    OnClick = ClearClick
    Enabled = False
  end
  object GramsEdit: TEdit
    Left = 16
    Top = 282
    Width = 150
    Height = 25
    Text = '250'
    NumbersOnly = True
  end
  object ManualButton: TButton
    Left = 180
    Top = 278
    Width = 316
    Height = 34
    Caption = 'Manual tare (grams)'
    OnClick = ManualClick
    Enabled = False
  end
  object ResultLabel: TLabel
    Left = 16
    Top = 328
    Width = 480
    Height = 48
    Caption = 'Enter authorized token'
    AutoSize = False
    WordWrap = True
  end
  object Poll: TTimer
    Interval = 100
    OnTimer = PollTimer
    Left = 464
    Top = 12
  end
end
