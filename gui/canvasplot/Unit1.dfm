object Form1: TForm1
  Left = 0
  Top = 0
  Caption = #1043#1088#1072#1092#1080#1082' '#1092#1091#1085#1082#1094#1080#1080
  ClientHeight = 441
  ClientWidth = 760
  Color = clCream
  Constraints.MaxHeight = 800
  Constraints.MaxWidth = 1400
  Constraints.MinHeight = 320
  Constraints.MinWidth = 520
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnCreate = FormCreate
  OnPaint = FormPaint
  OnResize = FormResize
  TextHeight = 15
  object Panel1: TPanel
    Left = 540
    Top = 0
    Width = 220
    Height = 441
    Align = alRight
    BorderWidth = 1
    BorderStyle = bsSingle
    Caption = #1055#1072#1085#1077#1083#1100' '#1091#1087#1088#1072#1074#1083#1077#1085#1080#1103
    Color = clCream
    ParentBackground = False
    TabOrder = 0
    VerticalAlignment = taAlignTop
    ExplicitLeft = 530
    ExplicitHeight = 409
    object lblColor: TLabel
      Left = 14
      Top = 63
      Width = 35
      Height = 15
      Caption = #1062#1074#1077#1090' $'
    end
    object lblX1: TLabel
      Left = 14
      Top = 94
      Width = 26
      Height = 15
      Caption = 'xmin'
    end
    object lblX2: TLabel
      Left = 64
      Top = 94
      Width = 27
      Height = 15
      Caption = 'xmax'
    end
    object lblY1: TLabel
      Left = 114
      Top = 94
      Width = 27
      Height = 15
      Caption = 'ymin'
    end
    object lblY2: TLabel
      Left = 164
      Top = 94
      Width = 28
      Height = 15
      Caption = 'ymax'
    end
    object lblA: TLabel
      Left = 26
      Top = 144
      Width = 6
      Height = 15
      Caption = 'a'
    end
    object lblB: TLabel
      Left = 76
      Top = 144
      Width = 7
      Height = 15
      Caption = 'b'
    end
    object lblC: TLabel
      Left = 126
      Top = 144
      Width = 6
      Height = 15
      Caption = 'c'
    end
    object lblD: TLabel
      Left = 176
      Top = 144
      Width = 7
      Height = 15
      Caption = 'd'
    end
    object cmbTypeFunction: TComboBox
      Left = 14
      Top = 28
      Width = 192
      Height = 23
      TabOrder = 0
      Text = #1042#1080#1076' '#1092#1091#1085#1082#1094#1080#1080
      OnChange = cmbTypeFunctionChange
      Items.Strings = (
        #1087#1072#1088#1072#1073#1086#1083#1072
        'sin(x)'
        'cos(x)'
        'tg(x)'
        'ln(x)'
        'e**x'
        'sin(x)/x'
        'arctg(x)'
        'LoadFromFile')
    end
    object edtColor: TEdit
      Left = 54
      Top = 60
      Width = 58
      Height = 23
      TabOrder = 1
      Text = '000000'
      OnChange = edtColorChange
    end
    object cbColor: TColorBox
      Left = 118
      Top = 60
      Width = 88
      Height = 22
      TabOrder = 2
      OnChange = cbColorChange
    end
    object edtX1: TEdit
      Left = 14
      Top = 113
      Width = 44
      Height = 23
      TabOrder = 3
      Text = '-10'
    end
    object edtX2: TEdit
      Left = 64
      Top = 113
      Width = 44
      Height = 23
      TabOrder = 4
      Text = '10'
    end
    object edtY1: TEdit
      Left = 114
      Top = 113
      Width = 44
      Height = 23
      TabOrder = 5
      Text = '-10'
    end
    object edtY2: TEdit
      Left = 164
      Top = 113
      Width = 44
      Height = 23
      TabOrder = 6
      Text = '10'
    end
    object edtA: TEdit
      Left = 14
      Top = 163
      Width = 44
      Height = 23
      TabOrder = 7
      Text = '0'
    end
    object edtB: TEdit
      Left = 64
      Top = 163
      Width = 44
      Height = 23
      TabOrder = 8
      Text = '0'
    end
    object edtC: TEdit
      Left = 114
      Top = 163
      Width = 44
      Height = 23
      TabOrder = 9
      Text = '0'
    end
    object edtD: TEdit
      Left = 164
      Top = 163
      Width = 44
      Height = 23
      TabOrder = 10
      Text = '0'
    end
    object btn1: TButton
      Left = 14
      Top = 200
      Width = 72
      Height = 25
      Caption = #1055#1086#1089#1090#1088#1086#1080#1090#1100
      TabOrder = 11
      OnClick = btn1Click
    end
    object btnclear: TButton
      Left = 92
      Top = 200
      Width = 54
      Height = 25
      Caption = 'Clear'
      TabOrder = 12
      OnClick = btnclearClick
    end
    object btnPrint: TButton
      Left = 152
      Top = 200
      Width = 54
      Height = 25
      Caption = 'Print'
      TabOrder = 13
      OnClick = btnPrintClick
    end
  end
  object PrintDialog1: TPrintDialog
    Left = 480
    Top = 24
  end
  object OpenTextFileDialog1: TOpenTextFileDialog
    Filter = #1058#1077#1082#1089#1090#1086#1074#1099#1077' '#1092#1072#1081#1083#1099' (*.txt)|*.txt'
    Left = 480
    Top = 72
  end
end
