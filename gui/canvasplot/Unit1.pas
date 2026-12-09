unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  System.Types, System.Math, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.ExtDlgs, Vcl.Printers;

type
  TForm1 = class(TForm)
    Panel1: TPanel;
    btn1: TButton;
    btnclear: TButton;
    btnPrint: TButton;
    cmbTypeFunction: TComboBox;
    lblColor: TLabel;
    edtColor: TEdit;
    cbColor: TColorBox;
    lblX1: TLabel;
    edtX1: TEdit;
    lblX2: TLabel;
    edtX2: TEdit;
    lblY1: TLabel;
    edtY1: TEdit;
    lblY2: TLabel;
    edtY2: TEdit;
    lblA: TLabel;
    edtA: TEdit;
    lblB: TLabel;
    edtB: TEdit;
    lblC: TLabel;
    edtC: TEdit;
    lblD: TLabel;
    edtD: TEdit;
    PrintDialog1: TPrintDialog;
    OpenTextFileDialog1: TOpenTextFileDialog;
    procedure FormCreate(Sender: TObject);
    procedure FormPaint(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure btn1Click(Sender: TObject);
    procedure btnclearClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure cbColorChange(Sender: TObject);
    procedure edtColorChange(Sender: TObject);
    procedure cmbTypeFunctionChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;
  w, h: Integer;
  ll: Integer = 80; // отступ слева
  lr: Integer = 10; // отступ справа
  lt: Integer = 10; // отступ сверху
  lb: Integer = 50; // отступ снизу
  x1: Real = -10;
  x2: Real = 10;
  y1: Real = -10;
  y2: Real = 10;
  pa, pb, pc, pd: Real; // параметры a, b, c, d
  dx: Real;
  mx, my: Real;
  np: Integer = 1000;
  arx, ary: array of Real; // массивы координат из файла
  IsFileMode: Boolean = False;
  re: TRect;
  IsGraphDrawn: Boolean = False;

procedure ClearPlotArea;
procedure DrawAxes(ACanvas: TCanvas);
procedure risgrid(ACanvas: TCanvas);
procedure risgr(ACanvas: TCanvas; AWidth, AHeight: Integer);
procedure LoadPointsFromFile(const AFileName: string);
function f(x: Real): Real;
function IsDefined(x: Real): Boolean;

implementation

{$R *.dfm}

function ParseFloatSafe(const S: string; DefaultVal: Real): Real;
var
  Normalized: string;
  FS: TFormatSettings;
begin
  FS := TFormatSettings.Create;
  FS.DecimalSeparator := '.';
  Normalized := StringReplace(Trim(S), ',', '.', [rfReplaceAll]);
  Result := StrToFloatDef(Normalized, DefaultVal, FS);
end;

function TryParseFloatSafe(const S: string; out Val: Double): Boolean;
var
  Normalized: string;
  FS: TFormatSettings;
begin
  FS := TFormatSettings.Create;
  FS.DecimalSeparator := '.';
  Normalized := StringReplace(Trim(S), ',', '.', [rfReplaceAll]);
  Result := TryStrToFloat(Normalized, Val, FS);
end;


function GetPenColor: TColor;
var
  sColor: string;
begin
  sColor := Trim(Form1.edtColor.Text);
  if (sColor <> '') and (sColor[1] <> '$') then
    sColor := '$' + sColor;
  Result := StrToIntDef(sColor, clBlack);
end;

function IsDefined(x: Real): Boolean;
begin
  case Form1.cmbTypeFunction.ItemIndex of
    3: Result := Abs(Cos(x)) > 1e-5; // tg(x)
    4: Result := x > 0;              // ln(x)
    6: Result := Abs(x) > 1e-5;      // sin(x)/x
  else
    Result := True;
  end;
end;

function f(x: Real): Real;
var
  NoParams: Boolean;
begin
  NoParams := (pa = 0) and (pb = 0) and (pc = 0) and (pd = 0);

  case Form1.cmbTypeFunction.ItemIndex of
    0: begin // парабола
         if NoParams then
           Result := 3 * x * x + 7 * x - 1
         else
           Result := pa * x * x + pb * x + pc + pd;
       end;
    1: begin // sin(x)
         if NoParams then
           Result := Sin(x)
         else
           Result := pa * Sin(pb * x + pc) + pd;
       end;
    2: begin // cos(x)
         if NoParams then
           Result := Cos(x)
         else
           Result := pa * Cos(pb * x + pc) + pd;
       end;
    3: begin // tg(x)
         if NoParams then
           Result := Tan(x)
         else
           Result := pa * Tan(pb * x + pc) + pd;
       end;
    4: begin // ln(x)
         if NoParams then
           Result := Ln(x)
         else
           Result := pa * Ln(x) + pb;
       end;
    5: begin // e**x
         if NoParams then
           Result := Exp(x)
         else
           Result := pa * Exp(pb * x + pc) + pd;
       end;
    6: begin // sin(x)/x
         if NoParams then
           Result := Sin(x) / x
         else
           Result := pa * (Sin(pb * x) / x) + pc;
       end;
    7: begin // arctg(x)
         if NoParams then
           Result := ArcTan(x)
         else
           Result := pa * ArcTan(pb * x + pc) + pd;
       end;
  else
    Result := 3 * x * x + 7 * x - 1;
  end;
end;

procedure LoadPointsFromFile(const AFileName: string);
var
  SL: TStringList;
  HeaderParts, PartsX, PartsY: TArray<string>;
  i, nRows, nCols, count: Integer;
  vx, vy: Double;
  minY, maxY, padY: Real;
begin
  SL := TStringList.Create;
  try
    SL.LoadFromFile(AFileName);

    if SL.Count < 3 then
    begin
      ShowMessage('Неверный формат файла: ожидается минимум 3 строки (заголовок, X, Y)!');
      IsFileMode := False;
      Exit;
    end;

    // 1. Первая строка: количество рядов (2) и количество точек (101)
    HeaderParts := SL[0].Trim.Split([' ', #9, ';'], TStringSplitOptions.ExcludeEmpty);
    if Length(HeaderParts) < 2 then
    begin
      ShowMessage('Неверный заголовок файла!');
      IsFileMode := False;
      Exit;
    end;

    nRows := StrToIntDef(HeaderParts[0], 0);
    nCols := StrToIntDef(HeaderParts[1], 0);

    if (nRows < 2) or (nCols < 2) then
    begin
      ShowMessage('В файле должно быть минимум 2 точки!');
      IsFileMode := False;
      Exit;
    end;

    // 2. Вторая строка: массив X, третья строка: массив Y
    PartsX := SL[1].Trim.Split([' ', #9, ';'], TStringSplitOptions.ExcludeEmpty);
    PartsY := SL[2].Trim.Split([' ', #9, ';'], TStringSplitOptions.ExcludeEmpty);

    nCols := Min(nCols, Min(Length(PartsX), Length(PartsY)));
    SetLength(arx, nCols);
    SetLength(ary, nCols);

    count := 0;
    for i := 0 to nCols - 1 do
    begin
      if TryParseFloatSafe(PartsX[i], vx) and TryParseFloatSafe(PartsY[i], vy) then
      begin
        arx[count] := vx;
        ary[count] := vy;
        Inc(count);
      end;
    end;

    SetLength(arx, count);
    SetLength(ary, count);

    if count < 2 then
    begin
      ShowMessage('Не удалось прочитать числовые значения X и Y из файла!');
      IsFileMode := False;
      Exit;
    end;

    np := count;
    IsFileMode := True;

        // Находим реальные минимум и максимум по X и по Y среди всех точек файла
    x1 := arx[0];
    x2 := arx[0];
    minY := ary[0];
    maxY := ary[0];

    for i := 1 to np - 1 do
    begin
      if arx[i] < x1 then x1 := arx[i];
      if arx[i] > x2 then x2 := arx[i];
      if ary[i] < minY then minY := ary[i];
      if ary[i] > maxY then maxY := ary[i];
    end;

    // Небольшой отступ по краям (10%), чтобы контур не упирался в рамку
    if Abs(x2 - x1) < 1e-6 then
    begin
      x1 := x1 - 1;
      x2 := x2 + 1;
    end
    else
    begin
      padY := (x2 - x1) * 0.1;
      x1 := x1 - padY;
      x2 := x2 + padY;
    end;

    if Abs(maxY - minY) < 1e-6 then
    begin
      y1 := minY - 1;
      y2 := maxY + 1;
    end
    else
    begin
      padY := (maxY - minY) * 0.1;
      y1 := minY - padY;
      y2 := maxY + padY;
    end;


    // Записываем границы в поля ввода
    Form1.edtX1.Text := FloatToStrF(x1, ffGeneral, 6, 3);
    Form1.edtX2.Text := FloatToStrF(x2, ffGeneral, 6, 3);
    Form1.edtY1.Text := FloatToStrF(y1, ffGeneral, 6, 3);
    Form1.edtY2.Text := FloatToStrF(y2, ffGeneral, 6, 3);
  finally
    SL.Free;
  end;
end;


procedure ClearPlotArea;
begin
  re := Rect(0, 0, Form1.ClientWidth - Form1.Panel1.Width, Form1.ClientHeight);
  Form1.Canvas.Brush.Style := bsSolid;
  Form1.Canvas.Brush.Color := Form1.Color;
  Form1.Canvas.FillRect(re);
end;

procedure risgrid(ACanvas: TCanvas);
var
  dxGrid, dyGrid: Integer;
  dxr, dyr: Real;
begin
  dxGrid := w div 4;
  dyGrid := h div 4;

  with ACanvas do
  begin
    // Сетка
    Pen.Width := 1;
    Pen.Color := clBlue;
    Pen.Style := psDash;
    Brush.Style := bsClear;

    // Вертикальные линии сетки
    MoveTo(ll + dxGrid, lt);
    LineTo(ll + dxGrid, lt + h);

    MoveTo(ll + 2 * dxGrid, lt);
    LineTo(ll + 2 * dxGrid, lt + h);

    MoveTo(ll + 3 * dxGrid, lt);
    LineTo(ll + 3 * dxGrid, lt + h);

    // Горизонтальные линии сетки
    MoveTo(ll, lt + dyGrid);
    LineTo(ll + w, lt + dyGrid);

    MoveTo(ll, lt + 2 * dyGrid);
    LineTo(ll + w, lt + 2 * dyGrid);

    MoveTo(ll, lt + 3 * dyGrid);
    LineTo(ll + w, lt + 3 * dyGrid);

    // Надписи к сетке
    dxr := (x2 - x1) / 4;
    dyr := (y2 - y1) / 4;
    Font.Size := 10;
    Font.Color := clBlack;

    // По вертикали
    TextOut(10, lt + 2, FloatToStrF(y2, ffGeneral, 6, 3));
    TextOut(10, lt + dyGrid - 6, FloatToStrF(y2 - dyr, ffGeneral, 6, 3));
    TextOut(10, lt + 2 * dyGrid - 6, FloatToStrF(y2 - 2 * dyr, ffGeneral, 6, 3));
    TextOut(10, lt + h - dyGrid - 6, FloatToStrF(y1 + dyr, ffGeneral, 6, 3));
    TextOut(10, lt + h - 14, FloatToStrF(y1, ffGeneral, 6, 3));

    // По горизонтали
    TextOut(ll - 10, lt + h + 15, FloatToStrF(x1, ffGeneral, 6, 3));
    TextOut(ll + dxGrid - 10, lt + h + 15, FloatToStrF(x1 + dxr, ffGeneral, 6, 3));
    TextOut(ll + 2 * dxGrid - 10, lt + h + 15, FloatToStrF(x1 + 2 * dxr, ffGeneral, 6, 3));
    TextOut(ll + w - dxGrid - 10, lt + h + 15, FloatToStrF(x2 - dxr, ffGeneral, 6, 3));
    TextOut(ll + w - 20, lt + h + 15, FloatToStrF(x2, ffGeneral, 6, 3));
  end;
end;

procedure DrawAxes(ACanvas: TCanvas);
var
  x0, y0: Integer;
begin
  with ACanvas do
  begin
    // Внешняя рамка области построения
    Pen.Style := psSolid;
    Pen.Width := 1;
    Pen.Color := clSilver;
    Brush.Style := bsClear;
    Rectangle(ll, lt, ll + w + 1, lt + h + 1);

    // Главные оси абсцисс (X) и ординат (Y) с динамическим центром
    Pen.Style := psSolid;
    Pen.Width := 2;
    Pen.Color := clBlue;
    Brush.Style := bsSolid;
    Brush.Color := clBlue;

    // Ось ординат Y (x = 0)
    x0 := EnsureRange(ll + Round((0 - x1) * mx), ll, ll + w);
    MoveTo(x0, lt);
    LineTo(x0, lt + h);
    Polygon([Point(x0, lt), Point(x0 - 4, lt + 10), Point(x0 + 4, lt + 10)]);

    // Ось абсцисс X (y = 0)
    y0 := EnsureRange(lt + h - Round((0 - y1) * my), lt, lt + h);
    MoveTo(ll, y0);
    LineTo(ll + w, y0);
    Polygon([Point(ll + w, y0), Point(ll + w - 10, y0 - 4), Point(ll + w - 10, y0 + 4)]);
  end;
end;

procedure risgr(ACanvas: TCanvas; AWidth, AHeight: Integer);
var
  i: Integer;
  x, y, prevX, prevY, boundY, edgeX: Real;
  px, py: Integer;
  penDown, prevValid: Boolean;
begin
  if Form1.cmbTypeFunction.ItemIndex = -1 then
    Exit;

  x1 := ParseFloatSafe(Form1.edtX1.Text, -10);
  x2 := ParseFloatSafe(Form1.edtX2.Text, 10);
  y1 := ParseFloatSafe(Form1.edtY1.Text, -10);
  y2 := ParseFloatSafe(Form1.edtY2.Text, 10);

  pa := ParseFloatSafe(Form1.edtA.Text, 0);
  pb := ParseFloatSafe(Form1.edtB.Text, 0);
  pc := ParseFloatSafe(Form1.edtC.Text, 0);
  pd := ParseFloatSafe(Form1.edtD.Text, 0);

  if (x1 >= x2) or (y1 >= y2) then
  begin

IsGraphDrawn := False;
ShowMessage('Некорректные границы: должно быть xmin < xmax и ymin < ymax!');
Exit;
end;
w := AWidth - ll - lr;
h := AHeight - lt - lb;
if (w <= 10) or (h <= 10) then
Exit;
if not IsFileMode then
np := 1000;
dx := (x2 - x1) / (np - 1);
mx := w / (x2 - x1);
my := h / (y2 - y1);
risgrid(ACanvas);
DrawAxes(ACanvas);
with ACanvas do
begin
Pen.Style := psSolid;
Pen.Width := 3;
Pen.Color := GetPenColor;
// Режим построения по точкам из файла (arx, ary)
if IsFileMode and (Length(arx) >= 2) then
begin
penDown := False;
for i := 0 to np - 1 do
begin
x := arx[i];
y := ary[i];
if (x < x1) or (x > x2) or (y < y1) or (y > y2) then
begin
penDown := False;
Continue;
end;
px := ll + Round((x - x1) * mx);
py := lt + h - Round((y - y1) * my);
if not penDown then
begin
MoveTo(px, py);
penDown := True;
end
else
LineTo(px, py);
end;
Exit;
end;
// Режим построения аналитической функции y = f(x)
prevX := x1;
prevY := 0;
prevValid := False;
penDown := False;
for i := 0 to np - 1 do
begin
x := x1 + i * dx;
if not IsDefined(x) then
begin
penDown := False;
prevValid := False;
prevX := x;
Continue;
end;
y := f(x);
// Обработка разрыва на асимптоте
if prevValid and (Abs(y - prevY) > (y2 - y1)) then
begin
if penDown then
begin
if prevY > 0 then boundY := y2 else boundY := y1;
edgeX := (prevX + x) / 2;
LineTo(ll + Round((edgeX - x1) * mx), lt + h - Round((boundY - y1) * my));
end;
penDown := False;
prevValid := False;
end;
// Если y вне диапазона [y1; y2] — доводим до границы и поднимаем перо
if (y < y1) or (y > y2) then
begin
if penDown and prevValid and (Abs(y - prevY) > 1e-9) then
begin
if y > y2 then boundY := y2 else boundY := y1;
edgeX := prevX + (boundY - prevY) * (x - prevX) / (y - prevY);
LineTo(ll + Round((edgeX - x1) * mx), lt + h - Round((boundY - y1) * my));
end;
penDown := False;
end
else
begin
px := ll + Round((x - x1) * mx);
py := lt + h - Round((y - y1) * my);
if not penDown then
begin
if prevValid and ((prevY < y1) or (prevY > y2)) and (Abs(y - prevY) > 1e-9) then
begin
if prevY > y2 then boundY := y2 else boundY := y1;
edgeX := prevX + (boundY - prevY) * (x - prevX) / (y - prevY);
MoveTo(ll + Round((edgeX - x1) * mx), lt + h - Round((boundY - y1) * my));
LineTo(px, py);
end
else
MoveTo(px, py);
penDown := True;
end
else
LineTo(px, py);
end;
prevX := x;
prevY := y;
prevValid := True;
end;
end;
end;
procedure TForm1.FormCreate(Sender: TObject);
begin
DoubleBuffered := True;
Panel1.VerticalAlignment := taAlignTop;
Panel1.Alignment := taCenter;
cmbTypeFunction.ItemIndex := 0;
cbColor.Selected := clBlack;
edtColor.Text := '000000';
OpenTextFileDialog1.Filter := 'Текстовые файлы (.txt)|.txt|Все файлы (.)|.';
OpenTextFileDialog1.DefaultExt := 'txt';
end;
procedure TForm1.FormPaint(Sender: TObject);
begin
ClearPlotArea;
if IsGraphDrawn then
risgr(Canvas, ClientWidth - Panel1.Width, ClientHeight);
end;
procedure TForm1.FormResize(Sender: TObject);
begin
Invalidate;
end;
// Выбор пункта в ComboBox (LoadFromFile имеет ItemIndex = 8)
procedure TForm1.cmbTypeFunctionChange(Sender: TObject);
begin
if cmbTypeFunction.ItemIndex = 8 then
begin
if OpenTextFileDialog1.Execute then
begin
LoadPointsFromFile(OpenTextFileDialog1.FileName);
if IsFileMode then
begin
IsGraphDrawn := True;
Invalidate;
end;
end;
end
else
begin
IsFileMode := False;
np := 1000;
end;
end;
procedure TForm1.cbColorChange(Sender: TObject);
begin
edtColor.Text := IntToHex(ColorToRGB(cbColor.Selected), 6);
end;
procedure TForm1.edtColorChange(Sender: TObject);
begin
cbColor.Selected := GetPenColor;
end;
// Построить
procedure TForm1.btn1Click(Sender: TObject);
begin
if (cmbTypeFunction.ItemIndex = 8) and (not IsFileMode) then
begin
if OpenTextFileDialog1.Execute then
LoadPointsFromFile(OpenTextFileDialog1.FileName);
if not IsFileMode then
Exit;
end;
IsGraphDrawn := True;
Invalidate;
end;
// Очистить
procedure TForm1.btnclearClick(Sender: TObject);
begin
IsGraphDrawn := False;
Invalidate;
end;
// Печать графика (подстройка под альбомную и вертикальную ориентации)
procedure TForm1.btnPrintClick(Sender: TObject);
var
rect2: TRect;
mm, mp, scale: Real;
srcWidth, srcHeight: Integer;
begin
if not IsGraphDrawn then
begin
ShowMessage('Сначала постройте график!');
Exit;
end;
if PrintDialog1.Execute then
begin
srcWidth := ClientWidth - Panel1.Width;
srcHeight := ClientHeight;
re := Rect(0, 0, srcWidth, srcHeight);
Printer.BeginDoc;
try
mm := (Printer.PageWidth - 200) / srcWidth;
mp := (Printer.PageHeight - 200) / srcHeight;
if mm < mp then
scale := mm
else
scale := mp;
rect2.Left := 100;
rect2.Top := 100;
rect2.Width := Round(srcWidth * scale);
rect2.Height := Round(srcHeight * scale);
Printer.Canvas.CopyRect(rect2, Form1.Canvas, re);
finally
Printer.EndDoc;
end;
end;
end;
end.
