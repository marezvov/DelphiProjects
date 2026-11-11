unit Unit2;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Buttons;

type
  TMatrix = array of array of Double;

  TForm2 = class(TForm)
    re1: TRichEdit;
    btnFormat: TButton;
    btnLoadFile: TButton;
    OpenDialog1: TOpenDialog;
    otf1: TOpenDialog;
    btn2: TButton;
    fd1: TFontDialog;
    btnLoadMatrix: TButton;
    btnRandomMatrix: TButton;
    lblTabCount: TLabel;
    ed2: TEdit;
    lblTab: TLabel;
    ed_tab: TEdit;
    btn3: TButton;
    procedure FormCreate(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormDeactivate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormHide(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnLoadFileClick(Sender: TObject);
    procedure btnFormatClick(Sender: TObject);
    procedure btn2Click(Sender: TObject);
    procedure HighlightKeywords;
    procedure re1Click(Sender: TObject);
    procedure rE1DblClick(Sender: TObject);
    procedure btnLoadMatrixClick(Sender: TObject);
    procedure btnRandomMatrixClick(Sender: TObject);
    procedure btn3Click(Sender: TObject);
    procedure PrintMatrix(const ATitle: string; const M: TMatrix);
    function LoadMatrixFromFile(const AFileName: string): TMatrix;
    procedure edtTabStepKeyPress(Sender: TObject; var Key: Char);
    procedure ed_tabKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure re1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure re1KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form2: TForm2;
  s2: string;

implementation

uses
  Unit1;

{$R *.dfm}

procedure TForm2.FormCreate(Sender: TObject);
begin
  if Assigned(Form1) and Assigned(Form1.Memo2) then
    Form1.Memo2.Lines.Append(#13#10 + s2 + #13#10 + 'Событие onCreate формы2');
end;

procedure TForm2.FormActivate(Sender: TObject);
begin
  if Assigned(Form1) and Assigned(Form1.Memo2) then
    Form1.Memo2.Lines.Append(#13#10 + 'События onactivate form2');
end;

procedure TForm2.FormDeactivate(Sender: TObject);
begin
  if Assigned(Form1) and Assigned(Form1.Memo2) then
    Form1.Memo2.Lines.Append(#13#10 + 'События ondeactivate form2');
end;

procedure TForm2.FormShow(Sender: TObject);
begin
  if Assigned(Form1) and Assigned(Form1.Memo2) then
    Form1.Memo2.Lines.Append(#13#10 + 'События onshow form2');
end;

procedure TForm2.FormHide(Sender: TObject);
begin
  if Assigned(Form1) and Assigned(Form1.Memo2) then
    Form1.Memo2.Lines.Append(#13#10 + 'События onhide form2');
end;

procedure TForm2.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if Assigned(Form1) and Assigned(Form1.Memo2) then
    Form1.Memo2.Lines.Append(#13#10 + 'События onclose form2');
end;

procedure TForm2.FormDestroy(Sender: TObject);
begin
  // При разрушении формы
end;

procedure TForm2.FormResize(Sender: TObject);
begin
  if Assigned(Form1) and Assigned(Form1.Memo2) then
    Form1.Memo2.Lines.Append(#13#10 + 'События onresize form2');
end;

procedure TForm2.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (key = ord('Q')) and (ssCtrl in Shift) then
    Application.Terminate;
end;

procedure TForm2.HighlightKeywords;
const
  Keywords: array[0..3] of string = ('program', 'uses', 'begin', 'end');
var
  i, posFound: Integer;
begin
  re1.Lines.BeginUpdate;
  try
    for i := Low(Keywords) to High(Keywords) do
    begin
      posFound := re1.FindText(Keywords[i], 0, Length(re1.Text), [stWholeWord]);
      while posFound <> -1 do
      begin
        re1.SelStart := posFound;
        re1.SelLength := Length(Keywords[i]);
        re1.SelAttributes.Color := clBlue;
        re1.SelAttributes.Style := [fsBold];
        posFound := re1.FindText(Keywords[i], posFound + Length(Keywords[i]), Length(re1.Text) - (posFound + Length(Keywords[i])), [stWholeWord]);
      end;
    end;
    re1.SelStart := 0;
    re1.SelLength := 0;
  finally
    re1.Lines.EndUpdate;
  end;
end;

procedure TForm2.btnLoadFileClick(Sender: TObject);
begin
  re1.SelAttributes.Assign(re1.DefAttributes); //1
  if OpenDialog1.Execute then
  begin
    re1.Lines.LoadFromFile(OpenDialog1.FileName);
    HighlightKeywords;
  end;
end;

procedure TForm2.btnFormatClick(Sender: TObject);
begin
  // Способ 1 (построчное присваивание):
  {
  if FD1.Execute then
    with re1.SelAttributes do
    begin
      Color := fd1.Font.Color;
      name := fd1.Font.Name;
      size := fd1.Font.Size;
      style := fd1.Font.Style;
    end;
  }

  // Способ 2 (через Assign):
  if FD1.Execute then   //2
    re1.SelAttributes.Assign(fd1.Font);

  re1.SetFocus;
end;

procedure TForm2.btn2Click(Sender: TObject);
begin
  if otf1.Execute then
  begin
    re1.Lines.LoadFromFile(otf1.FileName);
    HighlightKeywords;
  end;
end;

procedure TForm2.re1Click(Sender: TObject);
begin
//     re1.Paragraph.Alignment := TAlignment(random(3));
//  if re1.Paragraph.Alignment = taCenter then
//    re1.Paragraph.Alignment := taRightJustify
//  else
//    re1.Paragraph.Alignment := taCenter;
end;

procedure TForm2.rE1DblClick(Sender: TObject);
var
  s, c, i, j: Integer;
  str: string;
begin
  i := 5;
  re1.Lines.Clear();

  re1.WantTabs := True;

  re1.Paragraph.TabCount := 5;

  for j := 0 to i - 1 do
  begin
    re1.Paragraph.tab[j] := 50 + 50 * j;
  end;

  for s := 1 to i do
  begin
    str := '';
    for c := 1 to i do
    begin
      str := str + Random(100).ToString + #9;
    end;
    re1.Lines.Add(str);
  end;

  i := 5;

  re1.Paragraph.TabCount := 5;

  for j := 0 to i - 1 do
  begin
    re1.Paragraph.tab[j] := 70 + 70 * j;
  end;

  for s := 1 to i do
  begin
    str := '';
    for c := 1 to i do
    begin
      str := str + Random(100).ToString + #9;
    end;
    re1.Lines.Add(str);
  end;
end;

procedure TForm2.btn3Click(Sender: TObject);
var i: int32;
    t: int32;
begin
  re1.Paragraph.TabCount := StrToInt(ed2.Text);
  t := StrToInt(ed_tab.Text);
  if re1.Paragraph.Tab[0] = t then Exit;
  for i := 0 to re1.Paragraph.TabCount - 1 do
    re1.Paragraph.Tab[i] := t * (i + 1);
end;

procedure TForm2.edtTabStepKeyPress(Sender: TObject; var Key: Char);
begin
if not (key in ['0'..'9', #8, #10, #13]) then
  key := #0;
end;

procedure TForm2.ed_tabKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then begin
    btn3.Click;
  //  key:=0;
    re1.SetFocus;
  end;
end;

procedure TForm2.ed2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then begin
    ed_tab.SetFocus;
  end;
end;

procedure TForm2.re1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if (key = ord('F')) and (ssCtrl in Shift) then
    re1.SelAttributes.Assign(fd1.Font);
end;

procedure TForm2.re1KeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = #10) or (Key = #9) then
    re1.SelLength := 0;
end;

// Вывод матрицы через табуляторы RichEdit (WantTabs, Paragraph.TabCount, Paragraph.tab[j] и #9)
procedure TForm2.PrintMatrix(const ATitle: string; const M: TMatrix);
var
  r, c, rowCount, colCount, tabStep: Integer;
  rowStr: string;
begin
  rowCount := Length(M);
  if rowCount = 0 then
  begin
    re1.Lines.Add(ATitle + ': [пустая матрица]');
    Exit;
  end;
  colCount := Length(M[0]);

  tabStep := 60; // стандартный фиксированный шаг для матрицы

  re1.Lines.BeginUpdate;
  try
    re1.WantTabs := True;
    re1.Paragraph.TabCount := colCount;

    for c := 0 to colCount - 1 do
    begin
      re1.Paragraph.tab[c] := tabStep * (c + 1);
    end;

    if ATitle <> '' then
      re1.Lines.Add(ATitle);

    for r := 0 to rowCount - 1 do
    begin
      rowStr := '';
      for c := 0 to colCount - 1 do
      begin
        // Форматирование вещественного числа (например: 12.35) и символ табуляции #9
        rowStr := rowStr + Format('%.2f', [M[r][c]]) + #9;
      end;
      re1.Lines.Add(rowStr);
    end;
    re1.Lines.Add(''); // Пустая строка-разделитель
  finally
    re1.Lines.EndUpdate;
  end;
end;

// Загрузка матрицы из текстового файла
function TForm2.LoadMatrixFromFile(const AFileName: string): TMatrix;
var
  lines: TStringList;
  r, c: Integer;
  lineText, token: string;
  tokens: TArray<string>;
  rowValues: array of Double;
  valDouble: Double;
  fs: TFormatSettings;
begin
  Result := nil;
  lines := TStringList.Create;
  try
    lines.LoadFromFile(AFileName);
    fs := TFormatSettings.Create;
    fs.DecimalSeparator := '.'; // Поддержка точек

    for r := 0 to lines.Count - 1 do
    begin
      lineText := Trim(lines[r]);
      if lineText = '' then
        Continue;

      // Заменяем запятые на точки для универсального парсинга вещественных чисел
      lineText := StringReplace(lineText, ',', '.', [rfReplaceAll]);
      // Разбиваем по пробелам и знакам табуляции
      tokens := lineText.Split([' ', #9], TStringSplitOptions.ExcludeEmpty);

      SetLength(rowValues, Length(tokens));
      for c := 0 to High(tokens) do
      begin
        token := tokens[c];
        if not TryStrToFloat(token, valDouble, fs) then
          valDouble := 0.0;
        rowValues[c] := valDouble;
      end;

      if Length(rowValues) > 0 then
      begin
        SetLength(Result, Length(Result) + 1);
        SetLength(Result[High(Result)], Length(rowValues));
        for c := 0 to High(rowValues) do
          Result[High(Result)][c] := rowValues[c];
      end;
    end;
  finally
    lines.Free;
  end;
end;

procedure TForm2.btnLoadMatrixClick(Sender: TObject);
var
  M: TMatrix;
begin
  if otf1.Execute then
  begin
    M := LoadMatrixFromFile(otf1.FileName);
    PrintMatrix('Загруженная матрица (' + ExtractFileName(otf1.FileName) + ')', M);
  end;
end;

procedure TForm2.btnRandomMatrixClick(Sender: TObject);
var
  M: TMatrix;
  r, c, rows, cols: Integer;
begin
  Randomize;
  rows := 3 + Random(3); // 3..5 строк
  cols := 3 + Random(3); // 3..5 столбцов
  SetLength(M, rows, cols);

  for r := 0 to rows - 1 do
    for c := 0 to cols - 1 do
      // Генерация вещественных чисел в диапазоне от -50.00 до +50.00
      M[r][c] := (Random(10000) - 5000) / 100.0;

  PrintMatrix('Случайная матрица', M);
end;

initialization
  s2 := 'Инициализация Unit2';

end.
