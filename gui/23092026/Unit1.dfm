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
    Left = 168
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
    Text = 'load'
  end
  object Memo1: TMemo
    Left = 424
    Top = 160
    Width = 185
    Height = 89
    Lines.Strings = (
      '1')
    ScrollBars = ssBoth
    TabOrder = 1
  end
  object Button1: TButton
    Left = 311
    Top = 178
    Width = 75
    Height = 25
    Caption = 'Load file'
    TabOrder = 2
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 311
    Top = 209
    Width = 75
    Height = 25
    Caption = 'save file'
    TabOrder = 3
    OnClick = Button2Click
  end
  object ed2: TEdit
    Left = 168
    Top = 216
    Width = 121
    Height = 62
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -40
    Font.Name = 'Segoe UI'
    Font.Style = []
    ImeName = 'ed1'
    ParentFont = False
    TabOrder = 4
    Text = 'save'
  end
  object btn3: TButton
    Left = 295
    Top = 284
    Width = 75
    Height = 25
    Caption = 'Clear_memo'
    TabOrder = 5
    OnClick = btn3Click
  end
  object cmb1: TComboBox
    Left = 295
    Top = 255
    Width = 145
    Height = 23
    TabOrder = 6
    OnCloseUp = cmb1CloseUp
    Items.Strings = (
      #1044#1086#1073#1072#1074#1080#1090#1100' '#1089#1090#1088#1086#1082#1091' '#1074' '#1082#1086#1085#1077#1094
      #1044#1086#1073#1072#1074#1080#1090#1100' '#1089#1090#1088#1086#1082#1091' '#1087#1086#1089#1083#1077
      #1053#1072#1081#1090#1080' '#1089#1083#1086#1074#1086
      #1042#1099#1074#1077#1089#1090#1080' '#1089#1090#1088#1086#1082#1091' '#1087#1086' '#1085#1086#1084#1077#1088#1091)
  end
end
