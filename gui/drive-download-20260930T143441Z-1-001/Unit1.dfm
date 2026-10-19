object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 643
  ClientWidth = 1138
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnActivate = FormActivate
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnDeactivate = FormDeactivate
  OnHide = FormHide
  OnMouseActivate = FormMouseActivate
  OnMouseMove = FormMouseMove
  OnPaint = FormPaint
  OnResize = FormResize
  OnShow = FormShow
  TextHeight = 15
  object lbl2: TLabel
    Left = 105
    Top = 84
    Width = 83
    Height = 15
    Caption = 'save file`s name'
  end
  object Memo1: TMemo
    Left = 423
    Top = 26
    Width = 361
    Height = 617
    Align = alRight
    ScrollBars = ssBoth
    TabOrder = 0
    WordWrap = False
    OnClick = Memo1Click
    OnMouseMove = Memo1MouseMove
  end
  object btloadfile: TButton
    Left = 8
    Top = 39
    Width = 75
    Height = 25
    Caption = 'load file'
    TabOrder = 1
    OnClick = btloadfileClick
  end
  object dt1: TEdit
    Left = 105
    Top = 40
    Width = 121
    Height = 23
    TabOrder = 2
  end
  object btsave: TButton
    Left = 8
    Top = 104
    Width = 75
    Height = 25
    Caption = 'save to file'
    TabOrder = 3
    OnClick = btsaveClick
  end
  object dt2: TEdit
    Left = 105
    Top = 105
    Width = 121
    Height = 23
    TabOrder = 4
  end
  object cmbx1: TComboBox
    Left = 8
    Top = 160
    Width = 218
    Height = 23
    TabOrder = 5
    OnCloseUp = cmbx1CloseUp
    Items.Strings = (
      #1044#1086#1073#1072#1074#1080#1090#1100' '#1089#1090#1088#1086#1082#1091' '#1074' '#1082#1086#1085#1077#1094
      #1076#1086#1073#1072#1074#1080#1090#1100' '#1089#1090#1088#1086#1082#1091' '#1087#1086#1089#1083#1077
      #1085#1072#1081#1090#1080' '#1089#1083#1086#1074#1086
      #1074#1099#1074#1077#1089#1090#1080' '#1089#1090#1088#1086#1082#1091' '#1087#1086' '#1085#1086#1084#1077#1088#1091)
  end
  object bt3: TButton
    Left = 8
    Top = 200
    Width = 75
    Height = 25
    Caption = 'clear memo'
    TabOrder = 6
    OnClick = bt3Click
  end
  object btnLoadFonts: TButton
    Left = 8
    Top = 240
    Width = 75
    Height = 25
    Caption = 'Load Fonts'
    TabOrder = 7
    OnClick = btnLoadFontsClick
  end
  object cmbListFonts: TComboBox
    Left = 8
    Top = 288
    Width = 218
    Height = 23
    TabOrder = 8
    OnCloseUp = cmbListFontsCloseUp
  end
  object cbScale: TCheckBox
    Left = 105
    Top = 204
    Width = 97
    Height = 17
    Caption = 'Scaleble'
    Checked = True
    State = cbChecked
    TabOrder = 9
    OnClick = cbScaleClick
  end
  object rd1: TRadioGroup
    Left = 8
    Top = 317
    Width = 218
    Height = 116
    Caption = 'rd1'
    Columns = 2
    Items.Strings = (
      'bsNone'
      'bsDialog'
      'bsSingle'
      'bsSizeToolWin'
      'bsSizeable'
      'bsToolWindow')
    TabOrder = 10
    OnClick = rd1Click
  end
  object btnShowForm2: TButton
    Left = 8
    Top = 450
    Width = 105
    Height = 25
    Caption = 'Show Form2'
    TabOrder = 13
    OnClick = btnShowForm2Click
  end
  object Memo2: TMemo
    Left = 784
    Top = 26
    Width = 354
    Height = 617
    Align = alRight
    ScrollBars = ssBoth
    TabOrder = 11
    WordWrap = False
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1138
    Height = 26
    Align = alTop
    Caption = 'Panel1'
    TabOrder = 12
    ExplicitWidth = 1128
    object lbl1: TLabel
      Left = 105
      Top = 11
      Width = 83
      Height = 15
      Caption = 'load file`s name'
    end
    object lblEvents: TLabel
      Left = 631
      Top = 11
      Width = 49
      Height = 15
      Caption = #1057#1086#1073#1099#1090#1080#1103
    end
    object lblFont: TLabel
      Left = 248
      Top = 11
      Width = 30
      Height = 15
      Caption = #1058#1077#1082#1089#1090
    end
    object lblMemoUp: TLabel
      Left = 255
      Top = 8
      Width = 3
      Height = 15
    end
  end
end
