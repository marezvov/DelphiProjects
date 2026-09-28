unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls;

type
  TForm1 = class(TForm)
    lbl1: TLabel;
    Ed1: TEdit;
    lbl2: TLabel;
    Ed2: TEdit;
    btn1: TButton;
    btn2: TButton;
    btn4: TButton;
    btn3: TButton;
    btn_proc: TButton;
    Ed_result: TEdit;
    procedure btn1Click(Sender: TObject);
    procedure btn2Click(Sender: TObject);
    procedure btn3Click(Sender: TObject);
    procedure btn4Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.btn1Click(Sender: TObject);
var i, j, k: int32;
begin

i := strtoint(Ed1.Text);
j := strtoint(Ed2.Text);
Ed_result.Text := inttostr(i + j);

end;

procedure TForm1.btn2Click(Sender: TObject);
var i, j, k: int32;
begin

i := strtoint(Ed1.Text);
j := strtoint(Ed2.Text);
Ed_result.Text := inttostr(i - j);
end;

procedure TForm1.btn3Click(Sender: TObject);
var i, j, k: int32;
begin

i := strtoint(Ed1.Text);
j := strtoint(Ed2.Text);
Ed_result.Text := inttostr(i * j);
end;

procedure TForm1.btn4Click(Sender: TObject);
var i, j, k: int32;
begin

i := strtoint(Ed1.Text);
j := strtoint(Ed2.Text);
Ed_result.Text := floattostr(i / j);
end;

end.


Form1.lbl1.name = "Metka";