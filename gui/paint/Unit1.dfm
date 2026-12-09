object Form1: TForm1
  Left = 0
  Top = 0
  Caption = #1043#1088#1072#1092#1080#1082#1072' '#1074' Delphi  (VCL)'
  ClientHeight = 450
  ClientWidth = 650
  Color = clCream
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  KeyPreview = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnKeyPress = FormKeyPress
  OnMouseDown = FormMouseDown
  OnMouseMove = FormMouseMove
  OnMouseUp = FormMouseUp
  OnResize = FormResize
  DesignSize = (
    650
    450)
  TextHeight = 15
  object lbl2: TLabel
    Left = 160
    Top = 15
    Width = 51
    Height = 17
    Caption = 'X=0 Y=0'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object Shape1: TShape
    Left = 40
    Top = 168
    Width = 65
    Height = 65
  end
  object Shape2: TShape
    Left = 40
    Top = 248
    Width = 65
    Height = 65
    Shape = stEllipse
  end
  object Shape3: TShape
    Left = 40
    Top = 328
    Width = 65
    Height = 65
    Shape = stCircle
  end
  object im1: TImage
    Left = 140
    Top = 0
    Width = 510
    Height = 450
    Anchors = [akLeft, akTop, akRight, akBottom]
    Visible = False
  end
  object im2: TImage
    Left = 200
    Top = 150
    Width = 150
    Height = 120
    Visible = False
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 140
    Height = 450
    Align = alLeft
    BevelOuter = bvNone
    TabOrder = 0
    ExplicitHeight = 418
    object Label1: TLabel
      Left = 0
      Top = 0
      Width = 140
      Height = 21
      Align = alTop
      Alignment = taCenter
      Caption = #1059#1087#1088#1072#1074#1083#1077#1085#1080#1077
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
      ExplicitWidth = 96
    end
    object lbl3: TLabel
      Left = 10
      Top = 248
      Width = 120
      Height = 55
      AutoSize = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
    object cmb1: TComboBox
      Left = 10
      Top = 26
      Width = 120
      Height = 23
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnChange = cmb1Change
      OnMouseEnter = cmb1MouseEnter
      Items.Strings = (
        'Pixels'
        'Lines'
        'Polyline'
        'rectangle'
        'ellipse'
        'freehand'
        'shapes')
    end
    object btn1: TButton
      Left = 10
      Top = 53
      Width = 120
      Height = 24
      Caption = 'Clear'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnClick = btn1Click
    end
    object btnStart: TButton
      Left = 10
      Top = 80
      Width = 120
      Height = 24
      Caption = #1055#1091#1089#1082' ('#1047#1072#1082#1088#1072#1089#1082#1072')'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnClick = btnStartClick
    end
    object btnXor: TButton
      Left = 10
      Top = 107
      Width = 120
      Height = 24
      Caption = #1055#1091#1089#1082' (XOR)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      OnClick = btnXorClick
    end
    object btnImage: TButton
      Left = 10
      Top = 134
      Width = 120
      Height = 24
      Caption = #1055#1091#1089#1082' (Image)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      OnClick = btnImageClick
    end
    object btnMoveImage: TButton
      Left = 10
      Top = 161
      Width = 120
      Height = 24
      Caption = #1044#1074#1080#1078#1077#1085#1080#1077' Image'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      OnClick = btnMoveImageClick
    end
    object btnStop: TButton
      Left = 10
      Top = 188
      Width = 120
      Height = 24
      Caption = #1057#1090#1086#1087
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 6
      OnClick = btnStopClick
    end
    object btnTimer: TButton
      Left = 10
      Top = 217
      Width = 120
      Height = 25
      Caption = 'Timer'
      TabOrder = 7
      OnClick = btnTimerClick
    end
  end
  object Timer1: TTimer
    Enabled = False
    Interval = 20
    OnTimer = Timer1Timer
    Left = 56
    Top = 288
  end
end
