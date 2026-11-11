object Form2: TForm2
  Left = 0
  Top = 0
  Caption = 'Form2'
  ClientHeight = 441
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  KeyPreview = True
  OnActivate = FormActivate
  OnKeyDown = FormKeyDown
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnDeactivate = FormDeactivate
  OnHide = FormHide
  OnResize = FormResize
  OnShow = FormShow
  TextHeight = 15
  object lblTabCount: TLabel
    Left = 16
    Top = 220
    Width = 61
    Height = 15
    Caption = 'Tabs count:'
  end
  object lblTab: TLabel
    Left = 16
    Top = 268
    Width = 52
    Height = 15
    Caption = 'Tab (size):'
  end
  object re1: TRichEdit
    Left = 274
    Top = 0
    Width = 350
    Height = 441
    Align = alRight
    Font.Charset = 254
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    ScrollBars = ssBoth
    TabOrder = 0
    WantTabs = True
    OnClick = re1Click
    OnDblClick = rE1DblClick
    OnKeyDown = re1KeyDown
    OnKeyPress = re1KeyPress
    ExplicitLeft = 264
    ExplicitHeight = 409
  end
  object btnLoadFile: TButton
    Left = 16
    Top = 24
    Width = 90
    Height = 25
    Caption = '&Loadfile'
    TabOrder = 1
    OnClick = btnLoadFileClick
  end
  object btnFormat: TButton
    Left = 16
    Top = 64
    Width = 90
    Height = 25
    Caption = '&format'
    TabOrder = 2
    OnClick = btnFormatClick
  end
  object btn2: TButton
    Left = 16
    Top = 104
    Width = 90
    Height = 25
    Caption = 'btn2'
    TabOrder = 3
    OnClick = btn2Click
  end
  object btnLoadMatrix: TButton
    Left = 16
    Top = 144
    Width = 110
    Height = 25
    Caption = 'Load Matrix'
    TabOrder = 4
    OnClick = btnLoadMatrixClick
  end
  object btnRandomMatrix: TButton
    Left = 16
    Top = 184
    Width = 110
    Height = 25
    Caption = 'Random Matrix'
    TabOrder = 5
    OnClick = btnRandomMatrixClick
  end
  object ed2: TEdit
    Left = 16
    Top = 238
    Width = 50
    Height = 23
    TabOrder = 6
    Text = '5'
    OnKeyDown = ed2KeyDown
  end
  object ed_tab: TEdit
    Left = 16
    Top = 286
    Width = 50
    Height = 23
    TabOrder = 7
    Text = '50'
    OnKeyDown = ed_tabKeyDown
    OnKeyPress = edtTabStepKeyPress
  end
  object btn3: TButton
    Left = 72
    Top = 285
    Width = 54
    Height = 25
    Caption = 'tab'
    TabOrder = 8
    OnClick = btn3Click
  end
  object OpenDialog1: TOpenDialog
    Left = 144
    Top = 24
  end
  object otf1: TOpenDialog
    Filter = 'txt|*.txt|dpr|*.dpr|pas|*.pas|dfm|*.dfm|rtf|*rtf'
    Left = 144
    Top = 72
  end
  object fd1: TFontDialog
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -24
    Font.Name = 'Segoe UI'
    Font.Style = []
    Left = 152
    Top = 224
  end
end
