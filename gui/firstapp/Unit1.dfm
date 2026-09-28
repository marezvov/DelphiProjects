object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'My_App'
  ClientHeight = 681
  ClientWidth = 1064
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object lbl1: TLabel
    Left = 24
    Top = 192
    Width = 225
    Height = 23
    Caption = #1042#1074#1077#1076#1080#1090#1077' '#1086#1087#1077#1088#1072#1085#1076' 1'
  end
  object lbl2: TLabel
    Left = 25
    Top = 250
    Width = 176
    Height = 31
    Caption = #1042#1074#1077#1076#1080#1090#1077' '#1086#1087#1077#1088#1072#1085#1076' 2'
  end
  object Ed1: TEdit
    Left = 24
    Top = 221
    Width = 209
    Height = 23
    TabOrder = 0
    Text = 'Operand1'
  end
  object Ed2: TEdit
    Left = 24
    Top = 267
    Width = 193
    Height = 30
    TabOrder = 1
    Text = 'Operand2'
  end
  object btn1: TButton
    Left = 269
    Top = 195
    Width = 73
    Height = 53
    Caption = '+'
    TabOrder = 2
    OnClick = btn1Click
  end
  object btn2: TButton
    Left = 269
    Top = 254
    Width = 73
    Height = 49
    Caption = '-'
    TabOrder = 3
    OnClick = btn2Click
  end
  object btn4: TButton
    Left = 348
    Top = 254
    Width = 67
    Height = 49
    Caption = '/'
    TabOrder = 4
    OnClick = btn4Click
  end
  object btn3: TButton
    Left = 348
    Top = 195
    Width = 67
    Height = 54
    Caption = '*'
    TabOrder = 5
    OnClick = btn3Click
  end
  object btn_proc: TButton
    Left = 421
    Top = 232
    Width = 28
    Height = 32
    Caption = '='
    TabOrder = 6
  end
  object Ed_result: TEdit
    Left = 455
    Top = 236
    Width = 218
    Height = 108
    TabOrder = 7
    Text = 'Result'
  end
end
