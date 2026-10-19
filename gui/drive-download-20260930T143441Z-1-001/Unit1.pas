unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls;

type
  TForm1 = class(TForm)
    Memo1: TMemo;
    btloadfile: TButton;
    dt1: TEdit;
    lbl1: TLabel;
    btsave: TButton;
    dt2: TEdit;
    lbl2: TLabel;
    cmbx1: TComboBox;
    bt3: TButton;
    btnLoadFonts: TButton;
    cmbListFonts: TComboBox;
    lblMemoUp: TLabel;
    cbScale: TCheckBox;
    rd1: TRadioGroup;
    Memo2: TMemo;
    lblEvents: TLabel;
    lblFont: TLabel;
    Panel1: TPanel;
    btnShowForm2: TButton;
    procedure btnShowForm2Click(Sender: TObject);
    procedure btloadfileClick(Sender: TObject);
    procedure btsaveClick(Sender: TObject);
    procedure bt3Click(Sender: TObject);
    procedure cmbx1CloseUp(Sender: TObject);
    procedure btnLoadFontsClick(Sender: TObject);
    procedure cmbListFontsCloseUp(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormDeactivate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormHide(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure FormPaint(Sender: TObject);
    procedure cbScaleClick(Sender: TObject);
    procedure Memo1Click(Sender: TObject);
    procedure FormMouseActivate(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y, HitTest: Integer;
      var MouseActivate: TMouseActivate);
    procedure FormMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure Memo1MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: Integer);
    procedure rd1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;
  s: string;
  s1: string;

implementation

uses
  Unit2;

{$R *.dfm}

procedure TForm1.btnShowForm2Click(Sender: TObject);
begin
  Form2.Show;
end;

procedure TForm1.bt3Click(Sender: TObject);
begin
  Memo1.Clear;
end;

procedure TForm1.btloadfileClick(Sender: TObject);
begin
  if dt1.Text = '' then
  begin
    dt1.Text := '������� �����';
    exit;
  end
  else
  begin
    Memo1.Lines.LoadFromFile(dt1.Text + '.txt');
    dt2.Text := dt1.Text;
  end;
end;

procedure TForm1.btnLoadFontsClick(Sender: TObject);
var
  name: string;
  i: Integer;
begin
  // cmbListFonts.Items := Screen.Fonts;
  for name in Screen.Fonts do
  begin
    cmbListFonts.Items.Append(name);
  end;
  // for i := 0 to Screen.Fonts.count - 1 do
  // begin
  // cmbListFonts.Items.Append(Screen.Fonts[i]);
  // end;
end;

procedure TForm1.btsaveClick(Sender: TObject);
begin
  if dt1.Text = '' then
  begin
    dt1.Text := '������� �����';
    exit;
  end
  else
  begin
    Memo1.Lines.SaveToFile(dt2.Text + '.txt');
    dt1.Text := dt2.Text;
  end;
end;

procedure TForm1.cbScaleClick(Sender: TObject);
begin
  // form1.oncanresize()
end;

procedure TForm1.cmbListFontsCloseUp(Sender: TObject);
begin
  lblMemoUp.Caption := 'Font: ' +
    string(cmbListFonts.Items[cmbListFonts.ItemIndex]);
  Memo1.Font.name := cmbListFonts.Items[cmbListFonts.ItemIndex];

  // Memo1.Lines.Append(cmbx1.Items[cmbx1.ItemIndex]);
  // Memo1.Lines.Append('�������� ������ append ' + cmbx1.ItemIndex.ToString);
end;

procedure TForm1.cmbx1CloseUp(Sender: TObject);
begin
  Memo1.Lines.Append(cmbx1.Items[cmbx1.ItemIndex]);
  Memo1.Lines.Append('�������� ������ append ' + cmbx1.ItemIndex.ToString);
end;

procedure TForm1.FormActivate(Sender: TObject);
begin
     Memo2.lines.append(#13#10 + 'События onactivate form');
  Form1.Caption := 'GUI test1' + Form1.Width.ToString + ' ' +
    Form1.Height.ToString;
//  Form1.Width := random(Screen.Width);
//  Form1.Height := random(Screen.Height);
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  Memo2.Lines.Append(s1 + #13#10 + s2 + #13#10 + 'Событие onCreate формы1');
  Memo1.Lines.Append('Count fonts: ' + Screen.Fonts.Count.ToString + ' Cap: ' +
    Screen.Fonts.Capacity.ToString);
  Memo1.Lines.Append('Monitor: ' + Screen.DesktopRect.Width.ToString + 'pxl ' +
    Screen.DesktopRect.Height.ToString + 'pxl');
  lblMemoUp.Caption := 'Font: ' + Form1.Font.name;
  Form1.Caption := 'GUI test1';
  rd1.ItemIndex := ord(Form1.BorderStyle);
  Memo1.lines.append(rd1.items[ord(Form1.BorderStyle)]);
//  rd1.SetFocus(Form1.BorderStyle);
end;

procedure TForm1.FormDeactivate(Sender: TObject);
begin
  Memo2.Lines.Append(#13#10 + 'События ondeactivate form1');
end;

procedure TForm1.FormHide(Sender: TObject);
begin
  Memo2.Lines.Append(#13#10 + 'События onhide form1');
end;

procedure TForm1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Memo2.Lines.Append(#13#10 + 'События onclose form1');
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  // При закрытии формы
end;

procedure TForm1.FormPaint(Sender: TObject);
begin
  // Memo2.Lines.Append(#13#10 + 'События onpaint form1');
end;

procedure TForm1.FormMouseActivate(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y, HitTest: Integer;
  var MouseActivate: TMouseActivate);
begin
//  Form1.Width := random(Screen.Width);
//  Form1.Height := random(Screen.Height);
end;

procedure TForm1.FormMouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: Integer);
begin
//  Form1.Width := 150 + random(Screen.Width - 100);
//  Form1.Height := 150 + random(Screen.Height - 100);
//  Form1.Top := random(Screen.Height - 100);
//  Form1.left := random(Screen.Width - 100);
end;

procedure TForm1.FormResize(Sender: TObject);
begin
  Form1.Caption := 'GUI test1 ' + Form1.Width.ToString + ' ' +
    Form1.Height.ToString;
  Memo2.Lines.Append(#13#10 + 'События onresize form1');
end;

procedure TForm1.FormShow(Sender: TObject);
begin
  Memo2.Lines.Append(#13#10 + 'События onshow form1');
end;

procedure TForm1.Memo1Click(Sender: TObject);
begin
  ShowMessage('Go out. ' + Memo1.Lines.Count.ToString);
end;

procedure TForm1.Memo1MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: Integer);
begin
//  Form1.Width := 150 + random(Screen.Width - 100);
//  Form1.Height := 150 + random(Screen.Height - 100);
//  Form1.Top := random(Screen.Height - 100);
//  Form1.left := random(Screen.Width - 100);
end;

procedure TForm1.rd1Click(Sender: TObject);
begin
   Form1.Borderstyle := TFormBorderstyle(rd1.ItemIndex);
   Memo1.lines.append(rd1.items[ord(Form1.BorderStyle)]);
end;

end.
