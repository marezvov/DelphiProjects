unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  System.Math, System.Types;

type
  TForm1 = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    cmb1: TComboBox;
    btn1: TButton;
    btnStart: TButton;
    btnXor: TButton;
    btnImage: TButton;
    btnMoveImage: TButton;
    btnStop: TButton;
    lbl2: TLabel;
    lbl3: TLabel;
    Shape1: TShape;
    Shape2: TShape;
    Shape3: TShape;
    im1: TImage;
    im2: TImage;
    Timer1: TTimer;
    btnTimer: TButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormResize(Sender: TObject);
    procedure btn1Click(Sender: TObject);
    procedure btnStartClick(Sender: TObject);
    procedure btnXorClick(Sender: TObject);
    procedure btnImageClick(Sender: TObject);
    procedure btnMoveImageClick(Sender: TObject);
    procedure btnStopClick(Sender: TObject);
    procedure FormMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure FormMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure FormMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure cmb1MouseEnter(Sender: TObject);
    procedure cmb1Change(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure btnTimerClick(Sender: TObject);
  private
    cl: TColor;
    Points: TArray<TPoint>;
    LastPolyline: TArray<TPoint>;
    PolylineFinished: Boolean;
    rect, rect1: TRect;
    FRunning: Boolean;
    StartX, StartY: Integer;
    IsDrawingShape: Boolean;
    CurrentShape: TShape;
    procedure ResetHiddenShapes;
    procedure ShapeMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure ShapeMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure ShapeMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
  public
    { Public declarations }
  end;

var
  Form1: TForm1;
  act: Boolean;

implementation

{$R *.dfm}

procedure TForm1.ResetHiddenShapes;
begin
  if Assigned(Shape1) then
  begin
    Shape1.SetBounds(40, 168, 65, 65);
    Shape1.Shape := stRectangle;
    Shape1.Brush.Color := clWhite;
    Shape1.Brush.Style := bsSolid;
    Shape1.Pen.Color := clBlack;
    Shape1.Pen.Width := 1;
    Shape1.SendToBack;
  end;
  if Assigned(Shape2) then
  begin
    Shape2.SetBounds(40, 248, 65, 65);
    Shape2.Shape := stEllipse;
    Shape2.Brush.Color := clWhite;
    Shape2.Brush.Style := bsSolid;
    Shape2.Pen.Color := clBlack;
    Shape2.Pen.Width := 1;
    Shape2.SendToBack;
  end;
  if Assigned(Shape3) then
  begin
    Shape3.SetBounds(40, 328, 65, 65);
    Shape3.Shape := stCircle;
    Shape3.Brush.Color := clWhite;
    Shape3.Brush.Style := bsSolid;
    Shape3.Pen.Color := clBlack;
    Shape3.Pen.Width := 1;
    Shape3.SendToBack;
  end;
end;

procedure TForm1.ShapeMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  P: TPoint;
begin
  if Sender is TControl then
  begin
    P := TControl(Sender).ClientToScreen(Point(X, Y));
    P := ScreenToClient(P);
    FormMouseDown(Sender, Button, Shift, P.X, P.Y);
  end;
end;

procedure TForm1.ShapeMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
var
  P: TPoint;
begin
  if Sender is TControl then
  begin
    P := TControl(Sender).ClientToScreen(Point(X, Y));
    P := ScreenToClient(P);
    FormMouseMove(Sender, Shift, P.X, P.Y);
  end;
end;

procedure TForm1.ShapeMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  P: TPoint;
begin
  if Sender is TControl then
  begin
    P := TControl(Sender).ClientToScreen(Point(X, Y));
    P := ScreenToClient(P);
    FormMouseUp(Sender, Button, Shift, P.X, P.Y);
  end;
end;

procedure TForm1.Timer1Timer(Sender: TObject);
var
  dx, i, ix, iy: Integer;
  MinX, MaxX: Integer;
begin
  if Length(Points) < 2 then Exit;

  dx := 10;

  MinX := Points[0].X;
  MaxX := Points[0].X;
  for i := 1 to High(Points) do
  begin
    if Points[i].X < MinX then MinX := Points[i].X;
    if Points[i].X > MaxX then MaxX := Points[i].X;
  end;

  // Направление движения по Timer1.Tag (0 = вправо, 1 = влево)
  if Timer1.Tag = 0 then
  begin
    if MaxX + dx >= rect.Right - 5 then
      Timer1.Tag := 1;
  end
  else
  begin
    if MinX - dx <= rect.Left + 5 then
      Timer1.Tag := 0;
  end;

  // Смещение координат на dx
  for i := 0 to High(Points) do
    if Timer1.Tag = 0 then
      Points[i].X := Points[i].X + dx
    else
      Points[i].X := Points[i].X - dx;

  // Очистка и перерисовка (в том же режиме, как у нас)
  Form1.Canvas.Pen.Mode := pmCopy;
  Form1.Canvas.Brush.Style := bsSolid;
  Form1.Canvas.Brush.Color := clCream;
  Form1.Canvas.FillRect(rect);

  Form1.Canvas.Pen.Color := cl;
  Form1.Canvas.Pen.Width := 4;
  Form1.Canvas.Polyline(Points);

  // Маркеры точек вершин 10х10
  for i := 0 to High(Points) do
    for ix := 0 to 9 do
      for iy := 0 to 9 do
        Form1.Canvas.Pixels[Points[i].X + ix, Points[i].Y + iy] := cl;

  LastPolyline := Copy(Points);
  lbl3.Caption := 'Timer: Направление=' + Timer1.Tag.ToString;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  KeyPreview := True;
  DoubleBuffered := True;
  cmb1.ItemIndex := 0;
  cmb1.ShowHint := True;
  cl := clRed;
  PolylineFinished := False;
  FRunning := False;

  // Рабочая область рисования на всё поле формы справа от Panel1
  rect.Left := Panel1.Width;
  rect.Top := 0;
  rect.Right := ClientWidth;
  rect.Bottom := ClientHeight;
  lbl2.Caption := 'Ширина=' + (ClientWidth - Panel1.Width).ToString + #13#10
                + 'Высота=' + ClientHeight.ToString;
  cmb1.SelLength := 0;

  // Настройка TImage на всё поле (изначально скрыт в другом слое)
  im1.Left := Panel1.Width;
  im1.Top := 0;
  im1.Width := ClientWidth - Panel1.Width;
  im1.Height := ClientHeight;
  im1.Visible := False;
  im1.Picture.Bitmap.SetSize(im1.Width, im1.Height);

  // Настройка движущейся картинки im2 (изначально скрыта)
  im2.Visible := False;

  Timer1.Enabled := False;
  Timer1.Tag := 0;
  Timer1.Interval := 20;
  btnTimer.Caption := 'Пуск (Timer)';

  Shape1.OnMouseDown := ShapeMouseDown;
  Shape1.OnMouseMove := ShapeMouseMove;
  Shape1.OnMouseUp := ShapeMouseUp;

  Shape2.OnMouseDown := ShapeMouseDown;
  Shape2.OnMouseMove := ShapeMouseMove;
  Shape2.OnMouseUp := ShapeMouseUp;

  Shape3.OnMouseDown := ShapeMouseDown;
  Shape3.OnMouseMove := ShapeMouseMove;
  Shape3.OnMouseUp := ShapeMouseUp;

  ResetHiddenShapes;
end;

procedure TForm1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  btnStopClick(Sender);
end;

procedure TForm1.FormResize(Sender: TObject);
begin
  rect.Left := Panel1.Width;
  rect.Top := 0;
  rect.Right := ClientWidth;
  rect.Bottom := ClientHeight;

  if Assigned(im1) then
  begin
    im1.Left := Panel1.Width;
    im1.Top := 0;
    im1.Width := ClientWidth - Panel1.Width;
    im1.Height := ClientHeight;
    if (im1.Width > 0) and (im1.Height > 0) then
      im1.Picture.Bitmap.SetSize(im1.Width, im1.Height);
  end;

  lbl2.Caption := 'Ширина=' + (ClientWidth - Panel1.Width).ToString + #13#10
                + 'Высота=' + ClientHeight.ToString;
end;

// Подсказки при наведении на выпадающий список
procedure TForm1.cmb1MouseEnter(Sender: TObject);
begin
  case cmb1.ItemIndex of
    0: cmb1.Hint := 'Выполняйте Left, Right или Middle Click' + sLineBreak
                  + 'в нужных точках холста (10x10)';

    1: cmb1.Hint := 'Нажмите кнопку мыши в начале линии и' + sLineBreak
                  + 'отпустите в конце. Зажмите Ctrl для ломаной линии';

    2: cmb1.Hint := 'Кликните точки полилинии (последняя: Ctrl + Click).' + sLineBreak
                  + 'После завершения: стрелки сдвигают копию на dx,' + sLineBreak
                  + 'или запустите анимацию кнопками на панели';

    3: cmb1.Hint := 'Рисование прямоугольников (зажмите и тяните).' + sLineBreak
                  + 'Удерживайте Alt для сплошной заливки';

    4: cmb1.Hint := 'Рисование штрихованного эллипса' + sLineBreak
                  + '(зелёный контур, красная диагональная штриховка)';

    5: cmb1.Hint := 'Свободное рисование (Freehand).' + sLineBreak
                  + 'Нажмите кнопку и ведите курсор';

    6: cmb1.Hint := 'Рисование фигур (Shapes):' + sLineBreak
                  + 'Влево-вверх: эллипс, влево-вниз: окружность,' + sLineBreak
                  + 'Вправо-вверх: прямоугольник';
  else
    cmb1.Hint := 'Выберите инструмент для рисования';
  end;
end;

// Обновление подсказки сразу при смене пункта
procedure TForm1.cmb1Change(Sender: TObject);
begin
  if FRunning then
    btnStopClick(Sender);
  cmb1MouseEnter(Sender);
end;

// Очистка холста
procedure TForm1.btn1Click(Sender: TObject);
begin
  btnStopClick(Sender);

  rect.Left := Panel1.Width;
  rect.Top := 0;
  rect.Right := ClientWidth;
  rect.Bottom := ClientHeight;

  Form1.Canvas.Pen.Mode := pmCopy;
  Form1.Canvas.Brush.Style := bsSolid;
  Form1.Canvas.Brush.Color := clCream;
  Form1.Canvas.FillRect(rect);

  lbl3.Caption := '';
  Points := nil;
  LastPolyline := nil;
  PolylineFinished := False;
  ResetHiddenShapes;
end;

// 1. Метод: Закрашивание (Canvas с FillRect)
procedure TForm1.btnStartClick(Sender: TObject);
var
  dx: Integer;
  i: Integer;
  MinX, MaxX: Integer;
begin
  if FRunning then
  begin
    btnStopClick(Sender);
    Exit;
  end;

  im1.Visible := False;
  im2.Visible := False;

  if Length(Points) < 2 then
  begin
    if Length(LastPolyline) >= 2 then
      Points := Copy(LastPolyline)
    else
    begin
      SetLength(Points, 4);
      Points[0] := Point(Panel1.Width + 30, 80);
      Points[1] := Point(Panel1.Width + 80, 140);
      Points[2] := Point(Panel1.Width + 140, 60);
      Points[3] := Point(Panel1.Width + 190, 120);
    end;
  end;

  rect.Left := Panel1.Width;
  rect.Top := 0;
  rect.Right := ClientWidth;
  rect.Bottom := ClientHeight;

  Form1.Canvas.Pen.Mode := pmCopy;
  Form1.Canvas.Brush.Style := bsSolid;
  Form1.Canvas.Brush.Color := clCream;
  Form1.Canvas.FillRect(rect);

  Form1.Canvas.Pen.Color := cl;
  Form1.Canvas.Pen.Width := 4;
  Form1.Canvas.Polyline(Points);

  dx := 5;
  FRunning := True;
  btnStart.Caption := 'Стоп (Закраска)';

  while FRunning do
  begin
    MinX := Points[0].X;
    MaxX := Points[0].X;
    for i := 1 to High(Points) do
    begin
      if Points[i].X < MinX then MinX := Points[i].X;
      if Points[i].X > MaxX then MaxX := Points[i].X;
    end;

    if (dx > 0) and (MaxX + dx >= rect.Right - 5) then
      dx := -dx
    else if (dx < 0) and (MinX + dx <= rect.Left + 5) then
      dx := -dx;

    for i := 0 to High(Points) do
      Points[i].X := Points[i].X + dx;

    // Затирание через FillRect всего холста
    Form1.Canvas.Brush.Style := bsSolid;
    Form1.Canvas.Brush.Color := clCream;
    Form1.Canvas.FillRect(rect);

    Form1.Canvas.Polyline(Points);

    LastPolyline := Copy(Points);
    lbl3.Caption := 'Закраска: dx=' + dx.ToString;

    Sleep(20);
    Application.ProcessMessages;
  end;

  btnStart.Caption := 'Пуск (Закраска)';
end;

// 2. Метод: XOR (Canvas с режимом пера pmXor)
procedure TForm1.btnXorClick(Sender: TObject);
var
  dx: Integer;
  i: Integer;
  MinX, MaxX: Integer;
begin
  if FRunning then
  begin
    btnStopClick(Sender);
    Exit;
  end;

  im1.Visible := False;
  im2.Visible := False;

  if Length(Points) < 2 then
  begin
    if Length(LastPolyline) >= 2 then
      Points := Copy(LastPolyline)
    else
    begin
      SetLength(Points, 4);
      Points[0] := Point(Panel1.Width + 30, 80);
      Points[1] := Point(Panel1.Width + 80, 140);
      Points[2] := Point(Panel1.Width + 140, 60);
      Points[3] := Point(Panel1.Width + 190, 120);
    end;
  end;

  rect.Left := Panel1.Width;
  rect.Top := 0;
  rect.Right := ClientWidth;
  rect.Bottom := ClientHeight;

  // Очищаем холст один раз перед стартом
  Form1.Canvas.Pen.Mode := pmCopy;
  Form1.Canvas.Brush.Style := bsSolid;
  Form1.Canvas.Brush.Color := clCream;
  Form1.Canvas.FillRect(rect);

  // Настраиваем режим pmXor
  Form1.Canvas.Pen.Color := cl;
  Form1.Canvas.Pen.Width := 4;
  Form1.Canvas.Pen.Mode := pmXor;

  // Рисуем начальную полилинию в режиме pmXor
  Form1.Canvas.Polyline(Points);

  dx := 5;
  FRunning := True;
  btnXor.Caption := 'Стоп (XOR)';

  while FRunning do
  begin
    MinX := Points[0].X;
    MaxX := Points[0].X;
    for i := 1 to High(Points) do
    begin
      if Points[i].X < MinX then MinX := Points[i].X;
      if Points[i].X > MaxX then MaxX := Points[i].X;
    end;

    if (dx > 0) and (MaxX + dx >= rect.Right - 5) then
      dx := -dx
    else if (dx < 0) and (MinX + dx <= rect.Left + 5) then
      dx := -dx;

    // ЗАТИРАНИЕ: повторный вызов pmXor стирает линию
    Form1.Canvas.Polyline(Points);

    // Смещение координат на dx
    for i := 0 to High(Points) do
      Points[i].X := Points[i].X + dx;

    // РИСОВАНИЕ: вызов pmXor рисует линию в новых координатах
    Form1.Canvas.Polyline(Points);

    LastPolyline := Copy(Points);
    lbl3.Caption := 'XOR: dx=' + dx.ToString;

    Sleep(20);
    Application.ProcessMessages;
  end;

  Form1.Canvas.Pen.Mode := pmCopy;
  btnXor.Caption := 'Пуск (XOR)';
end;

// 3. Метод: TImage слой (анимация полилинии внутри TImage)
procedure TForm1.btnImageClick(Sender: TObject);
var
  dx: Integer;
  i: Integer;
  MinX, MaxX: Integer;
  ImPoints: TArray<TPoint>;
  SourcePoints: TArray<TPoint>;
begin
  if FRunning then
  begin
    btnStopClick(Sender);
    Exit;
  end;

  im2.Visible := False;

  // Источник точек для полилинии
  if Length(Points) >= 2 then
    SourcePoints := Copy(Points)
  else if Length(LastPolyline) >= 2 then
    SourcePoints := Copy(LastPolyline)
  else
    SourcePoints := nil;

  // Переносим точки в систему координат im1
  if Length(SourcePoints) >= 2 then
  begin
    SetLength(ImPoints, Length(SourcePoints));
    for i := 0 to High(SourcePoints) do
    begin
      ImPoints[i].X := SourcePoints[i].X - Panel1.Width;
      ImPoints[i].Y := SourcePoints[i].Y;
    end;
  end
  else
  begin
    SetLength(ImPoints, 4);
    ImPoints[0] := Point(30, im1.Height div 2);
    ImPoints[1] := Point(80, (im1.Height div 2) - 80);
    ImPoints[2] := Point(140, (im1.Height div 2) + 60);
    ImPoints[3] := Point(200, im1.Height div 2);
  end;

  // Делаем TImage видимым из другого слоя и выводим на передний план
  im1.Visible := True;
  im1.BringToFront;
  im1.Picture.Bitmap.SetSize(im1.Width, im1.Height);

  // Очищаем im1 и рисуем начальное положение
  im1.Canvas.Brush.Style := bsSolid;
  im1.Canvas.Brush.Color := clCream;
  im1.Canvas.FillRect(im1.ClientRect);

  im1.Canvas.Pen.Color := cl;
  im1.Canvas.Pen.Width := 4;
  im1.Canvas.Polyline(ImPoints);

  dx := 5;
  FRunning := True;
  btnImage.Caption := 'Стоп (Image)';

  while FRunning do
  begin
    MinX := ImPoints[0].X;
    MaxX := ImPoints[0].X;
    for i := 1 to High(ImPoints) do
    begin
      if ImPoints[i].X < MinX then MinX := ImPoints[i].X;
      if ImPoints[i].X > MaxX then MaxX := ImPoints[i].X;
    end;

    // Отскок от краев im1: движение по иксу вправо-влево
    if (dx > 0) and (MaxX + dx >= im1.Width - 10) then
      dx := -dx
    else if (dx < 0) and (MinX + dx <= 10) then
      dx := -dx;

    for i := 0 to High(ImPoints) do
      ImPoints[i].X := ImPoints[i].X + dx;

    // Плавная перерисовка в буфере TImage без мерцания
    im1.Canvas.Brush.Style := bsSolid;
    im1.Canvas.Brush.Color := clCream;
    im1.Canvas.FillRect(im1.ClientRect);

    im1.Canvas.Pen.Color := cl;
    im1.Canvas.Pen.Width := 4;
    im1.Canvas.Polyline(ImPoints);

    lbl3.Caption := 'Image слой: dx=' + dx.ToString;

    Sleep(20);
    Application.ProcessMessages;
  end;

  // При остановке синхронизируем координаты с холстом формы
  SetLength(Points, Length(ImPoints));
  for i := 0 to High(ImPoints) do
  begin
    Points[i].X := ImPoints[i].X + Panel1.Width;
    Points[i].Y := ImPoints[i].Y;
  end;
  LastPolyline := Copy(Points);

  Form1.Canvas.Pen.Mode := pmCopy;
  Form1.Canvas.Brush.Style := bsSolid;
  Form1.Canvas.Brush.Color := clCream;
  Form1.Canvas.FillRect(rect);
  Form1.Canvas.Pen.Color := cl;
  Form1.Canvas.Pen.Width := 4;
  Form1.Canvas.Polyline(Points);

  // Скрываем слой TImage обратно
  im1.Visible := False;
  btnImage.Caption := 'Пуск (Image)';
end;

// 4. Метод: Движение самой картинки TImage с точками
procedure TForm1.btnMoveImageClick(Sender: TObject);
var
  dx: Integer;
  i, ix, iy: Integer;
  MinX, MaxX, MinY, MaxY: Integer;
  BoxW, BoxH: Integer;
  LocalPoints: TArray<TPoint>;
  SourcePoints: TArray<TPoint>;
begin
  if FRunning then
  begin
    btnStopClick(Sender);
    Exit;
  end;

  im1.Visible := False;

  // Источник точек для полилинии
  if Length(Points) >= 2 then
    SourcePoints := Copy(Points)
  else if Length(LastPolyline) >= 2 then
    SourcePoints := Copy(LastPolyline)
  else
    SourcePoints := nil;

  if Length(SourcePoints) >= 2 then
  begin
    MinX := SourcePoints[0].X;
    MaxX := SourcePoints[0].X;
    MinY := SourcePoints[0].Y;
    MaxY := SourcePoints[0].Y;
    for i := 1 to High(SourcePoints) do
    begin
      if SourcePoints[i].X < MinX then MinX := SourcePoints[i].X;
      if SourcePoints[i].X > MaxX then MaxX := SourcePoints[i].X;
      if SourcePoints[i].Y < MinY then MinY := SourcePoints[i].Y;
      if SourcePoints[i].Y > MaxY then MaxY := SourcePoints[i].Y;
    end;

    BoxW := MaxX - MinX + 30;
    BoxH := MaxY - MinY + 30;
    if BoxW < 60 then BoxW := 60;
    if BoxH < 60 then BoxH := 60;

    SetLength(LocalPoints, Length(SourcePoints));
    for i := 0 to High(SourcePoints) do
    begin
      LocalPoints[i].X := SourcePoints[i].X - MinX + 15;
      LocalPoints[i].Y := SourcePoints[i].Y - MinY + 15;
    end;

    im2.SetBounds(MinX - 15, MinY - 15, BoxW, BoxH);
  end
  else
  begin
    // Образец полилинии, если пользователь ещё ничего не нарисовал
    BoxW := 220;
    BoxH := 120;
    im2.SetBounds(Panel1.Width + 40, (ClientHeight - BoxH) div 2, BoxW, BoxH);

    SetLength(LocalPoints, 4);
    LocalPoints[0] := Point(20, 60);
    LocalPoints[1] := Point(70, 20);
    LocalPoints[2] := Point(140, 90);
    LocalPoints[3] := Point(200, 50);
  end;

  // Настройка битмапа картинки im2
  im2.Picture.Bitmap.SetSize(im2.Width, im2.Height);
  im2.Canvas.Brush.Style := bsSolid;
  im2.Canvas.Brush.Color := clCream;
  im2.Canvas.FillRect(im2.ClientRect);

  // Рисуем полилинию внутри самой картинки im2
  im2.Canvas.Pen.Color := cl;
  im2.Canvas.Pen.Width := 4;
  im2.Canvas.Polyline(LocalPoints);

  // Рисуем маркеры точек 10х10 внутри картинки im2
  for i := 0 to High(LocalPoints) do
    for ix := 0 to 9 do
      for iy := 0 to 9 do
        im2.Canvas.Pixels[LocalPoints[i].X + ix, LocalPoints[i].Y + iy] := cl;

  // Очищаем фоновый холст формы под картинкой
  Form1.Canvas.Brush.Style := bsSolid;
  Form1.Canvas.Brush.Color := clCream;
  Form1.Canvas.FillRect(rect);

  // Делаем саму картинку видимой и выводим на передний план
  im2.Visible := True;
  im2.BringToFront;

  dx := 5;
  FRunning := True;
  btnMoveImage.Caption := 'Стоп (Move)';

  while FRunning do
  begin
    // Отскок от правого и левого края рабочей области формы
    if (dx > 0) and (im2.Left + im2.Width + dx >= rect.Right - 5) then
      dx := -dx
    else if (dx < 0) and (im2.Left + dx <= rect.Left + 5) then
      dx := -dx;

    // Двигаем саму картинку с точками по оси X!
    im2.Left := im2.Left + dx;

    lbl3.Caption := 'Движение Image: X=' + im2.Left.ToString;

    Sleep(20);
    Application.ProcessMessages;
  end;

  // При остановке сохраняем новые координаты вершин на холст формы
  SetLength(Points, Length(LocalPoints));
  for i := 0 to High(LocalPoints) do
  begin
    Points[i].X := im2.Left + LocalPoints[i].X;
    Points[i].Y := im2.Top + LocalPoints[i].Y;
  end;
  LastPolyline := Copy(Points);

  // Отрисовываем финальное состояние на холсте формы
  Form1.Canvas.Brush.Style := bsSolid;
  Form1.Canvas.Brush.Color := clCream;
  Form1.Canvas.FillRect(rect);
  Form1.Canvas.Pen.Color := cl;
  Form1.Canvas.Pen.Width := 4;
  Form1.Canvas.Polyline(Points);
  for i := 0 to High(Points) do
    for ix := 0 to 9 do
      for iy := 0 to 9 do
        Form1.Canvas.Pixels[Points[i].X + ix, Points[i].Y + iy] := cl;

  im2.Visible := False;
  btnMoveImage.Caption := 'Движение Image';
end;

// Кнопка Стоп (останавливает любой активный метод)
procedure TForm1.btnStopClick(Sender: TObject);
begin
  FRunning := False;
  Timer1.Enabled := False;
  Form1.Canvas.Pen.Mode := pmCopy;
  btnStart.Caption := 'Пуск (Закраска)';
  btnXor.Caption := 'Пуск (XOR)';
  btnImage.Caption := 'Пуск (Image)';
  btnMoveImage.Caption := 'Движение Image';
  btnTimer.Caption := 'Пуск (Timer)';
  im1.Visible := False;
  im2.Visible := False;
  lbl3.Caption := 'Анимация остановлена';
end;

procedure TForm1.btnTimerClick(Sender: TObject);
var
  i, ix, iy: Integer;
begin
  if Timer1.Enabled then
  begin
    btnStopClick(Sender);
    Exit;
  end;

  if FRunning then
    btnStopClick(Sender);

  im1.Visible := False;
  im2.Visible := False;

  if Length(Points) < 2 then
  begin
    if Length(LastPolyline) >= 2 then
      Points := Copy(LastPolyline)
    else
    begin
      SetLength(Points, 4);
      Points[0] := Point(Panel1.Width + 30, 80);
      Points[1] := Point(Panel1.Width + 80, 140);
      Points[2] := Point(Panel1.Width + 140, 60);
      Points[3] := Point(Panel1.Width + 190, 120);
    end;
  end;

  rect.Left := Panel1.Width;
  rect.Top := 0;
  rect.Right := ClientWidth;
  rect.Bottom := ClientHeight;

  // Очищаем и рисуем начальное состояние полилинии
  Form1.Canvas.Pen.Mode := pmCopy;
  Form1.Canvas.Brush.Style := bsSolid;
  Form1.Canvas.Brush.Color := clCream;
  Form1.Canvas.FillRect(rect);

  Form1.Canvas.Pen.Color := cl;
  Form1.Canvas.Pen.Width := 4;
  Form1.Canvas.Polyline(Points);

  for i := 0 to High(Points) do
    for ix := 0 to 9 do
      for iy := 0 to 9 do
        Form1.Canvas.Pixels[Points[i].X + ix, Points[i].Y + iy] := cl;

  LastPolyline := Copy(Points);

  Timer1.Tag := 0; // 0 = вправо, 1 = влево
  Timer1.Interval := 20;
  Timer1.Enabled := True;
  btnTimer.Caption := 'Стоп (Timer)';
  lbl3.Caption := 'Timer: запущен';
end;

// Движение мыши
procedure TForm1.FormMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
var
  TargetShape: TShape;
  L, T, W, H, Side: Integer;
begin
  lbl2.Caption := 'X=' + X.ToString + ' Y=' + Y.ToString;

  if (cmb1.ItemIndex = 1) and (ssCtrl in Shift) then
  begin
    Form1.Canvas.LineTo(X, Y);
    lbl3.Caption := 'Xt=' + X.ToString + ' Yt=' + Y.ToString;
  end;
  if ((cmb1.ItemIndex = 5) and act) then
  begin
    Form1.Canvas.LineTo(X, Y);
    lbl3.Caption := 'Xt=' + X.ToString + ' Yt=' + Y.ToString;
  end;

  if (cmb1.ItemIndex = 6) and IsDrawingShape then
  begin
    if (X = StartX) and (Y = StartY) then Exit;

    // Определение типа фигуры по направлению движения мышки:
    // Влево-вверх: эллипс
    // Влево-вниз: окружность
    // Вправо-вверх (и вправо): прямоугольник
    if (X < StartX) and (Y < StartY) then
    begin
      TargetShape := Shape2;
      TargetShape.Shape := stEllipse;
    end
    else if (X < StartX) and (Y >= StartY) then
    begin
      TargetShape := Shape3;
      TargetShape.Shape := stCircle;
    end
    else
    begin
      TargetShape := Shape1;
      TargetShape.Shape := stRectangle;
    end;

    // Если во время движения направление сменилось - возвращаем предыдущую фигуру под панель
    if (CurrentShape <> nil) and (CurrentShape <> TargetShape) then
    begin
      CurrentShape.Left := 40;
      CurrentShape.SendToBack;
    end;

    CurrentShape := TargetShape;
    CurrentShape.Brush.Color := cl;
    CurrentShape.Brush.Style := bsSolid;
    CurrentShape.Pen.Color := cl;
    CurrentShape.Pen.Width := 2;

    if CurrentShape.Shape = stCircle then
    begin
      Side := Max(Abs(X - StartX), Abs(Y - StartY));
      if Side < 1 then Side := 1;
      L := StartX - Side;
      T := StartY;
      W := Side;
      H := Side;
    end
    else
    begin
      L := Min(StartX, X);
      T := Min(StartY, Y);
      W := Abs(X - StartX);
      H := Abs(Y - StartY);
      if W < 1 then W := 1;
      if H < 1 then H := 1;
    end;

    CurrentShape.SetBounds(L, T, W, H);
    CurrentShape.BringToFront;
    lbl3.Caption := 'X=' + X.ToString + ' Y=' + Y.ToString;
  end;
end;

procedure TForm1.FormMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  i, j, k: Byte;
  p: TPoint;
begin
  lbl2.Caption := 'X=' + X.ToString + ' Y=' + Y.ToString;

  // 1. Точное определение цвета по нажатой кнопке
  case Button of
    mbLeft:   cl := clRed;
    mbRight:  cl := clBlue;
    mbMiddle: cl := $FFFF00;
  end;

  // Точки 10х10 для Pixels и Polyline
  if cmb1.ItemIndex in [0, 2] then
  begin
    k := 10;
    Form1.Canvas.Pen.Color := cl;
    for i := 0 to k - 1 do
      for j := 0 to k - 1 do
        Form1.Canvas.Pixels[X + i, Y + j] := cl;
  end;

  // Начало отрезка для Lines
  if ((cmb1.ItemIndex = 1) or (cmb1.ItemIndex = 5)) then
  begin
    Form1.Canvas.MoveTo(X, Y);
    Form1.Canvas.Pen.Width := 3;
    Form1.Canvas.Pen.Color := cl;
    lbl3.Caption := 'Xs=' + X.ToString + ' Ys=' + Y.ToString;
    act := not(act);
  end;

  // Фиксация стартовой координаты
  if cmb1.ItemIndex in [2, 3, 4] then
  begin
    p.X := X;
    p.Y := Y;
    rect1.Left := X;
    rect1.Top := Y;
    if (cmb1.ItemIndex = 2) and PolylineFinished then
    begin
      Points := nil;
      PolylineFinished := False;
    end;
    Points := Points + [p];
  end;

  // Режим shapes (индекс 6)
  if cmb1.ItemIndex = 6 then
  begin
    if X >= Panel1.Width then
    begin
      StartX := X;
      StartY := Y;
      IsDrawingShape := True;
      CurrentShape := nil;
      lbl3.Caption := 'Xs=' + X.ToString + ' Ys=' + Y.ToString;
    end;
  end;
end;

procedure TForm1.FormMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  p: TPoint;
begin
  if cmb1.ItemIndex = 1 then
  begin
    Form1.Canvas.LineTo(X, Y);
    lbl3.Caption := lbl3.Caption + #13#10 + 'Xe=' + X.ToString + ' Ye=' + Y.ToString;
  end;

  if (cmb1.ItemIndex = 2) and (ssCtrl in Shift) then
  begin
    p.X := X;
    p.Y := Y;
    Points := Points + [p];
    Form1.Canvas.Pen.Color := cl;
    Form1.Canvas.Pen.Width := 4;
    Form1.Canvas.Polyline(Points);
    LastPolyline := Copy(Points);
    PolylineFinished := True;
    lbl3.Caption := 'Полилиния завершена.' + sLineBreak + 'Нажмите кнопку анимации на панели';
  end;

  // Прямоугольник (с заливкой по Alt)
  if cmb1.ItemIndex = 3 then
  begin
    rect1.Right := X;
    rect1.Bottom := Y;
    Form1.Canvas.Pen.Color := cl;
    Form1.Canvas.Pen.Width := 2;

    if ssAlt in Shift then
    begin
      Form1.Canvas.Brush.Style := bsSolid;
      Form1.Canvas.Brush.Color := cl;
    end
    else
      Form1.Canvas.Brush.Style := bsClear;

    Form1.Canvas.Rectangle(rect1);
  end;

  // Эллипс с изменяемым цветом
  if cmb1.ItemIndex = 4 then
    with Form1 do
    begin
      rect1.Right := X;
      rect1.Bottom := Y;
      Canvas.Brush.Color := cl;          // Цвет выбранной кнопки мыши
      Canvas.Brush.Style := bsDiagCross;
      Canvas.Pen.Color := cl;            // Цвет выбранной кнопки мыши
      Canvas.Pen.Width := 5;
      Canvas.Ellipse(rect1);
    end;

  if cmb1.ItemIndex = 6 then
  begin
    if IsDrawingShape then
    begin
      IsDrawingShape := False;
      if CurrentShape <> nil then
      begin
        lbl3.Caption := lbl3.Caption + #13#10 + 'Xe=' + X.ToString + ' Ye=' + Y.ToString;
        CurrentShape := nil;
      end;
    end;
  end;
end;

procedure TForm1.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
const
  DX: Integer = 20;
var
  StepX, StepY: Integer;
  i, ix, iy: Integer;
  NewPoints: TArray<TPoint>;
begin
  if (cmb1.ItemIndex = 2) and PolylineFinished and (Length(LastPolyline) > 1) and not FRunning and not Timer1.Enabled then
  begin
    StepX := 0;
    StepY := 0;

    case Key of
      VK_LEFT, Ord('A'):
        StepX := -DX;
      VK_RIGHT, Ord('D'), Ord('X'), VK_SPACE:
        StepX := DX;
      VK_UP, Ord('W'):
        StepY := -DX;
      VK_DOWN, Ord('S'):
        StepY := DX;
    else
      Exit;
    end;

    // Сдвиг на константу dx (и dy при нажатии вверх/вниз)
    SetLength(NewPoints, Length(LastPolyline));
    for i := 0 to High(LastPolyline) do
    begin
      NewPoints[i].X := LastPolyline[i].X + StepX;
      NewPoints[i].Y := LastPolyline[i].Y + StepY;
    end;

    // Предыдущую версию оставляем на холсте (Canvas не очищается)
    // Рисуем новую сдвинутую копию полилинии
    Form1.Canvas.Pen.Color := cl;
    Form1.Canvas.Pen.Width := 4;
    Form1.Canvas.Polyline(NewPoints);

    // Рисуем маркеры вершин 10х10
    for i := 0 to High(NewPoints) do
      for ix := 0 to 9 do
        for iy := 0 to 9 do
          Form1.Canvas.Pixels[NewPoints[i].X + ix, NewPoints[i].Y + iy] := cl;

    // Запоминаем текущую сдвинутую полилинию, чтобы следующий сдвиг продолжался от неё
    LastPolyline := NewPoints;
    Points := Copy(NewPoints);

    lbl3.Caption := 'Сдвиг на dx: ' + StepX.ToString + ', dy: ' + StepY.ToString;
    Key := 0;
  end;
end;

procedure TForm1.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = ^Q) or (Key = #17) then
    Application.Terminate;
end;

end.
