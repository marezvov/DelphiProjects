unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls;

type
  TForm1 = class(TForm)
    Label1: TLabel;
    ed1: TEdit;
    Memo1: TMemo;
    Button1: TButton;
    Button2: TButton;
    ed2: TEdit;
    btn3: TButton;
    cmb1: TComboBox;
//    procedure btn_boldClick(Sender: TObject);
//    procedure btn_italClick(Sender: TObject);
//    procedure btn_underClick(Sender: TObject);
//    procedure btn_strikeClick(Sender: TObject);
//    procedure cb_boldClick(Sender: TObject);
//    procedure cb_italClick(Sender: TObject);
//    procedure cb_underClick(Sender: TObject);
//    procedure cb_strikeClick(Sender: TObject);
//    procedure cb_enbutClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure btn3Click(Sender: TObject);
    procedure cmb1CloseUp(Sender: TObject);
//    procedure cmb1Change(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.btn3Click(Sender: TObject);
begin
     Memo1.Clear;
end;
//
//procedure TForm1.btn_boldClick(Sender: TObject);
//begin
//  if FSBold in ed1.Font.Style then
//  begin
//    ed1.Font.Style := ed1.Font.Style - [FSBold];
//    btn_bold.Font.Style := btn_bold.Font.Style - [FSBold];
//
//  end
//  else
//  begin
//    ed1.Font.Style := ed1.Font.Style + [FSBold];
//    btn_bold.Font.Style := btn_bold.Font.Style + [FSBold];
//  end;
//end;
//
//procedure TForm1.btn_italClick(Sender: TObject);
//begin
//  if fsItalic in ed1.Font.Style then
//  begin
//    ed1.Font.Style := ed1.Font.Style - [fsItalic];
//    btn_ital.Font.Style := btn_ital.Font.Style - [fsItalic];
//
//  end
//  else
//  begin
//    ed1.Font.Style := ed1.Font.Style + [fsItalic];
//    btn_ital.Font.Style := btn_ital.Font.Style + [fsItalic];
//  end;
//end;
//
//procedure TForm1.btn_strikeClick(Sender: TObject);
//begin
//  if fsStrikeOut in ed1.Font.Style then
//  begin
//    ed1.Font.Style := ed1.Font.Style - [fsStrikeOut];
//    btn_strike.Font.Style := btn_strike.Font.Style - [fsStrikeOut];
//
//  end
//  else
//  begin
//    ed1.Font.Style := ed1.Font.Style + [fsStrikeOut];
//    btn_strike.Font.Style := btn_strike.Font.Style + [fsStrikeOut];
//  end;
//end;
//
//procedure TForm1.btn_underClick(Sender: TObject);
//begin
//  if fsUnderline in ed1.Font.Style then
//  begin
//    ed1.Font.Style := ed1.Font.Style - [fsUnderline];
//    btn_under.Font.Style :=  btn_under.Font.Style - [fsUnderline];
//
//  end
//  else
//  begin
//    ed1.Font.Style := ed1.Font.Style + [fsUnderline];
//    btn_under.Font.Style :=  btn_under.Font.Style + [fsUnderline];
//  end;
//end;
//
procedure TForm1.Button1Click(Sender: TObject);
begin
if ed1.Text = '' then
begin
   ed1.Text := 'Input name of file';
   exit;
end;

memo1.lines.LoadFromFile(ed1.Text+ '.txt' );
ed2.text := ed1.text;
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
if ed2.Text = '' then
begin
   ed2.Text := 'Input name of file';
   exit;
end;
memo1.lines.SaveToFile(ed2.Text+ '.txt');
end;


procedure TForm1.cmb1CloseUp(Sender: TObject);
begin
 memo1.lines.Append(cmb1.items[cmb1.ItemIndex]);
end;

//
//procedure TForm1.cb_boldClick(Sender: TObject);
//begin
//  if cb_bold.Checked then
//  begin
//    ed1.Font.Style := ed1.Font.Style + [fsbold];
//    btn_bold.Font.Style :=  btn_bold.Font.Style + [fsbold];
//
//  end
//  else
//  begin
//    ed1.Font.Style := ed1.Font.Style - [fsbold];
//    btn_bold.Font.Style :=  btn_bold.Font.Style - [fsbold];
//  end;
//end;
//
//procedure TForm1.cb_enbutClick(Sender: TObject);
//begin
//  if cb_enbut.checked then
//  begin
//    btn_bold.Enabled := True;
//    btn_ital.Enabled := True;
//    btn_strike.Enabled := True;
//    btn_under.Enabled := True;
//  end
//  else
//  begin
//    btn_bold.Enabled := False;
//    btn_ital.Enabled := false;
//    btn_strike.Enabled := False;
//    btn_under.Enabled := False;
//  end;
//
//end;
//
//procedure TForm1.cb_italClick(Sender: TObject);
//begin
//  if cb_ital.Checked then
//  begin
//    ed1.Font.Style := ed1.Font.Style + [fsitalic];
//    btn_ital.Font.Style :=  btn_ital.Font.Style + [fsitalic];
//
//  end
//  else
//  begin
//    ed1.Font.Style := ed1.Font.Style - [fsitalic];
//    btn_ital.Font.Style :=  btn_ital.Font.Style - [fsitalic];
//  end;
//end;
//
//procedure TForm1.cb_strikeClick(Sender: TObject);
//begin
//  if cb_strike.Checked then
//  begin
//    ed1.Font.Style := ed1.Font.Style + [fsstrikeout];
//    btn_strike.Font.Style :=  btn_strike.Font.Style + [fsstrikeout];
//
//  end
//  else
//  begin
//    ed1.Font.Style := ed1.Font.Style - [fsstrikeout];
//    btn_strike.Font.Style :=  btn_strike.Font.Style - [fsstrikeout];
//  end;
//end;
//
//procedure TForm1.cb_underClick(Sender: TObject);
//begin
//  if cb_under.Checked then
//  begin
//    ed1.Font.Style := ed1.Font.Style + [fsunderline];
//    btn_under.Font.Style :=  btn_under.Font.Style + [fsunderline];
//
//  end
//  else
//  begin
//    ed1.Font.Style := ed1.Font.Style - [fsunderline];
//    btn_under.Font.Style :=  btn_under.Font.Style - [fsunderline];
//  end;
//end;
//

end.

