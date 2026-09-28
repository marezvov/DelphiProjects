object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 420
  ClientWidth = 638
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object Label1: TLabel
    Left = 184
    Top = 88
    Width = 333
    Height = 54
    Caption = #1042#1074#1077#1076#1080#1090#1077' '#1074#1072#1096' '#1090#1077#1082#1089#1090
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -40
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object ed1: TEdit
    Left = 184
    Top = 148
    Width = 121
    Height = 62
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -40
    Font.Name = 'Segoe UI'
    Font.Style = []
    ImeName = 'ed1'
    ParentFont = False
    TabOrder = 0
    Text = 'ed1'
  end
  object btn_strike: TButton
    Left = 8
    Top = 295
    Width = 617
    Height = 42
    Caption = #1047#1072#1095#1077#1088#1082#1085#1091#1090#1099#1081
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -40
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    OnClick = btn_strikeClick
  end
  object btn_bold: TButton
    Left = 8
    Top = 240
    Width = 185
    Height = 49
    Caption = #1046#1080#1088#1085#1099#1081
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -40
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    OnClick = btn_boldClick
  end
  object btn_ital: TButton
    Left = 199
    Top = 240
    Width = 146
    Height = 49
    Caption = #1050#1091#1088#1089#1080#1074
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -40
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    OnClick = btn_italClick
  end
  object btn_under: TButton
    Left = 351
    Top = 242
    Width = 274
    Height = 47
    Caption = #1055#1086#1076#1095#1077#1088#1082#1085#1091#1090#1099#1081
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -40
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 4
    OnClick = btn_underClick
  end
  object cb_bold: TCheckBox
    Left = 8
    Top = 352
    Width = 129
    Height = 17
    Caption = 'cb_bold'
    TabOrder = 5
    OnClick = cb_boldClick
  end
  object cb_ital: TCheckBox
    Left = 8
    Top = 384
    Width = 129
    Height = 17
    Caption = 'cb_ital'
    TabOrder = 6
    OnClick = cb_italClick
  end
  object cb_under: TCheckBox
    Left = 160
    Top = 352
    Width = 129
    Height = 17
    Caption = 'cb_under'
    TabOrder = 7
    OnClick = cb_underClick
  end
  object cb_strike: TCheckBox
    Left = 160
    Top = 384
    Width = 129
    Height = 17
    Caption = 'cb_strike'
    TabOrder = 8
    OnClick = cb_strikeClick
  end
  object cb_enbut: TCheckBox
    Left = 336
    Top = 343
    Width = 284
    Height = 49
    Caption = 'cb_enbut'
    TabOrder = 9
    OnClick = cb_enbutClick
  end
  object Memo1: TMemo
    Left = 424
    Top = 160
    Width = 185
    Height = 89
    Lines.Strings = (
      '1')
    TabOrder = 10
  end
  object Button1: TButton
    Left = 311
    Top = 178
    Width = 75
    Height = 25
    Caption = 'Load file'
    TabOrder = 11
  end
end
