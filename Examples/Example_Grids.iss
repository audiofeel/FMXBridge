[Setup]
AppName=FMXBridge_Grids
AppVersion=1.4
CreateAppDir=no
SetupIconFile=Files\setup.ico
SetupArchitecture=x64
Compression=zip

[Files]
#if SetupSetting("SetupArchitecture") == "x64"
  Source: "Modules\FMXBridge_x64.dll"; DestName: "FMXBridge.dll"; Flags: dontcopy
#else
  Source: "Modules\FMXBridge_x86.dll"; DestName: "FMXBridge.dll"; Flags: dontcopy
#endif

Source: "Files\Styles\LightStyle.fsf"; Flags: dontcopy
Source: "Files\setup.ico"; Flags: dontcopy
Source: "Files\Grids\*"; Flags: dontcopy

[Code]
#include "Modules\FMXBridgeHandle.iss"

// Номера столбцов задаём один раз и далее используем их вместо чисел
// непосредственно в вызовах. Так проще читать обработчики и менять таблицу.
const
  COL_NAME       = 0;
  COL_ENABLED    = 1;
  COL_PROGRESS   = 2;
  COL_MODE       = 3;
  COL_DATETIME   = 4;
  COL_DATE       = 5;
  COL_TIME       = 6;
  COL_PRICE      = 7;
  COL_FACTOR     = 8;
  COL_PERCENT    = 9;
  COL_GLYPH      = 10;
  COL_RESULT     = 11;

var
  FMXForm           : FForm;
  FormLayer         : FLayout;
  TitleBar          : FWinTitleBar;

  Grid              : FStringGrid;
  GuideLabel        : FLabel;
  StatusLabel       : FLabel;
  GridImageEnabled  : Integer;
  GridImageDisabled : Integer;

// Создаём интерфейсные обёртки. Они нужны до построения формы, поскольку
// все дальнейшие обращения к FMX-компонентам выполняются через них.
procedure FMXInit;
begin
  FMXForm          := InitFormHandle;
  FormLayer        := InitLayoutHandle;
  TitleBar         := InitWinTitleBarHandle;

  Grid             := InitStringGridHandle;
  GuideLabel       := InitLabelHandle;
  StatusLabel      := InitLabelHandle;
end;

function InitializeSetup(): Boolean;
begin
  FMXInit;
  Result := True;
end;

procedure DeinitializeSetup();
begin
  FMXBridgeShutDown;
end;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm:= False;
end;

// Один обработчик обслуживает обе кнопки заголовка. Определяем нажатую
// кнопку по объекту Sender и выполняем соответствующее действие.
procedure CommonOnClick(Sender: TObject);
begin
  case Sender of

    TObject(TitleBar.GetObjectMinBtn):
      FMXForm.Minimize;

    TObject(TitleBar.GetObjectCloseBtn):
      WizardForm.Close;

  end;
end;

// Преобразуем текст ячейки в число. Функция нужна потому, что значения
// в TStringGrid хранятся как строки, а формат отображения может зависеть
// от региональных настроек Windows.
function ReadNumber(const AText: String): Extended;
var
  S: String;
  DotPos: Integer;
  CommaPos: Integer;
begin
  S := Trim(AText);
  StringChange(S, ' ', '');
  StringChange(S, #160, '');

  // Числовые ячейки могут отображаться с учётом региональных настроек:
  // например, 1 234,56 или 1,234.56. Сначала убираем пробелы, в том числе
  // неразрывные, которые часто используются между разрядами числа.
  // Если в строке есть и точка, и запятая, последняя из них считается
  // десятичным разделителем, а другая удаляется как разделитель тысяч.
  // StrToFloat в Inno Setup получает уже нормализованную строку с точкой.
  DotPos := RPos('.', S);
  CommaPos := RPos(',', S);
  if (DotPos > 0) and (CommaPos > 0) then
  begin
    if DotPos > CommaPos then
      StringChange(S, ',', '')
    else
    begin
      StringChange(S, '.', '');
      StringChange(S, ',', '.');
    end;
  end
  else if CommaPos > 0 then
    StringChange(S, ',', '.');

  if S = '' then
    Result := 0
  else
  begin
    try
      Result := StrToFloat(S);
    except
      Result := 0;
    end;
  end;
end;

// Пересчитываем одну строку по её текущим значениям. Проверка индекса
// в начале защищает обращения к ячейкам от выхода за границы таблицы.
procedure UpdateRow(const ARow: Integer);
var
  EnabledText : String;
  ModeText    : String;
  IsEnabled   : Boolean;
  Percent     : Integer;
  ImageIndex  : Integer;
  Price       : Extended;
  Factor      : Extended;
  ModeFactor  : Extended;
  Total       : Extended;
  ResultText  : String;
begin
  if (ARow < 0) or (ARow >= Grid.GetRowCount) then
    Exit;

  // Читаем значения непосредственно из хранилища TStringGrid. Здесь нужны
  // уже записанные значения, а не только визуальное состояние редактора.
  EnabledText := Grid.GetCell(COL_ENABLED, ARow);
  ModeText := Grid.GetCell(COL_MODE, ARow);
  IsEnabled := SameText(EnabledText, 'True') or
               SameText(EnabledText, 'Yes') or
               (EnabledText = '1');

  Percent := StrToIntDef(Trim(Grid.GetCell(COL_PERCENT, ARow)), 0);
  if Percent < 0 then Percent := 0;
  if Percent > 100 then Percent := 100;

  Price := ReadNumber(Grid.GetCell(COL_PRICE, ARow));
  Factor := ReadNumber(Grid.GetCell(COL_FACTOR, ARow));

  // Выбранный элемент Popup влияет на итоговый коэффициент расчёта.
  // Значение по умолчанию — 1.0, поэтому обычный режим не меняет результат.
  ModeFactor := 1.0;
  if SameText(ModeText, 'Полный') then
    ModeFactor := 1.25
  else if SameText(ModeText, 'Выборочный') then
    ModeFactor := 0.75;

  // Progress и Glyph здесь не вводятся пользователем — это производные
  // столбцы. Поэтому обновляем их программно на основании исходных ячеек:
  // Progress повторяет процент, а Glyph показывает состояние Check.
  Grid.SetCell(COL_PROGRESS, ARow, IntToStr(Percent));
  if IsEnabled then
    ImageIndex := GridImageEnabled
  else
    ImageIndex := GridImageDisabled;
  Grid.SetGlyphCell(COL_GLYPH, ARow, ImageIndex);

  Total := Price * Factor * ModeFactor * Percent / 100.0;
  if IsEnabled then
  begin
    ResultText := 'Расчёт: ' + FloatToStr(Total) + ' (' + ModeText + ')';
    Grid.SetCellColor(COL_RESULT, ARow, $FFE5F4E5);
  end
  else
  begin
    ResultText := 'Отключено — расчёт не выполняется';
    Grid.SetCellColor(COL_RESULT, ARow, $FFFFF0D8);
  end;

  // Столбец результата закрыт для ручного редактирования, но обёртка всё
  // равно может записывать в него рассчитанное значение через SetCell.
  Grid.SetCell(COL_RESULT, ARow, ResultText);

  StatusLabel.Text(
    'Строка ' + IntToStr(ARow + 1) + '/' + IntToStr(Grid.GetRowCount) +
    ' | колонок: ' + IntToStr(Grid.GetColumnCount) +
    ' | первый заголовок: ' + Grid.GetColumnHeader(COL_NAME) +
    ' (' + FloatToStr(Grid.GetColumnWidth(COL_NAME)) + ')' + #13#10 +
    'Прочитано: ' + Grid.GetCell(COL_NAME, ARow) + ' | Включено: ' +
    Grid.GetCell(COL_ENABLED, ARow) + ' | Режим: ' +
    Grid.GetCell(COL_MODE, ARow) + ' | Объём: ' +
    Grid.GetCell(COL_PERCENT, ARow) + '%' + #13#10 +
    'Дата/время: ' + Grid.GetCell(COL_DATETIME, ARow) +
    ' | Дата: ' + Grid.GetCell(COL_DATE, ARow) +
    ' | Время: ' + Grid.GetCell(COL_TIME, ARow) + #13#10 +
    'Цена (Float): ' + Grid.GetCell(COL_PRICE, ARow) +
    ' | Коэффициент: ' + Grid.GetCell(COL_FACTOR, ARow) +
    ' | Progress: ' + Grid.GetCell(COL_PROGRESS, ARow) +
    ' | Glyph index: ' + Grid.GetCell(COL_GLYPH, ARow) + #13#10 +
    Grid.GetCell(COL_RESULT, ARow));
end;

procedure GridSelectionChanged(Sender: TObject);
begin
  UpdateRow(Grid.GetRow);
end;

procedure GridCellClicked(Sender: TObject; const ACol, ARow: Integer);
begin
  UpdateRow(ARow);
end;

procedure GridEditingDone(Sender: TObject; const ACol, ARow: Integer);
begin
  // Обновляем строку после завершения редактирования, а не во время ввода:
  // к этому моменту новое значение уже должно попасть в модель TStringGrid.
  // Затем пересчитываем результат и синхронизируем производные Progress и Glyph.
  UpdateRow(ARow);
end;

procedure GridDrawColumnCell(Sender: TObject; const ACol, ARow: Integer;
  const AValue: WideString; ALeft, ATop, ARight, ABottom: Single;
  AState: TGridDrawStates);
begin
  if ACol <> COL_RESULT then
    Exit;

  // OnDrawColumnCell вызывается после стандартной отрисовки ячейки, поэтому
  // здесь можно дорисовать рамку или маркер поверх её содержимого. Canvas
  // остаётся внутри DLL: CanvasDrawRect/CanvasFillRect используют текущий
  // Canvas только пока выполняется этот обработчик. Ограничиваем рисование
  // столбцом результата, чтобы не затрагивать остальные ячейки.
  if (Selected in AState) or (Focused in AState) then
    Grid.CanvasDrawRect(ALeft + 3, ATop + 3, ARight - 3, ABottom - 3,
      $FF438BD0, 1);

  if Pos('Отключено', AValue) > 0 then
    Grid.CanvasFillRect(ARight - 8, ATop + 8, ARight - 4, ABottom - 8,
      $FFD18A24)
  else
    Grid.CanvasFillRect(ARight - 8, ATop + 8, ARight - 4, ABottom - 8,
      $FF36A269);
end;

// Заполняем исходные данные примера. Производные столбцы Progress, Glyph
// и Result здесь не задаём: их значения будут вычислены позже в UpdateRow.
procedure FillSampleRow(const ARow: Integer; const AName, AEnabled,
  AMode, APrice, AFactor, APercent: String);
begin
  Grid.SetCell(COL_NAME, ARow, AName);
  Grid.SetCell(COL_ENABLED, ARow, AEnabled);
  Grid.SetCell(COL_MODE, ARow, AMode);
  Grid.SetCell(COL_DATETIME, ARow, GetDateTimeString('ddddd tt', #0, #0));
  Grid.SetCell(COL_DATE, ARow, GetDateTimeString('ddddd', #0, #0));
  Grid.SetCell(COL_TIME, ARow, GetDateTimeString('tt', #0, #0));
  Grid.SetCell(COL_PRICE, ARow, APrice);
  Grid.SetCell(COL_FACTOR, ARow, AFactor);
  Grid.SetCell(COL_PERCENT, ARow, APercent);
end;

// Создаём форму FMX и размещаем на ней
// таблицу и подписи. Все элементы создаются внутри DLL через обёртки.
procedure FMXDesigning;
begin
  FMXForm.FCreateBlankForm(WizardForm.Handle, $FFFAEBD7, '', True);
  FMXForm.LoadStyleFromFile(ExtractAndLoad('LightStyle.fsf'), 0);

  FormLayer.FCreate(FMXForm.Handle);
  FormLayer.Align(Client);

  TitleBar.FCreate(FormLayer.Handle, False);
  TitleBar.SetColor($40000000);
  TitleBar.MinimizeBtnOnClick(@CommonOnClick);
  TitleBar.CloseBtnOnClick(@CommonOnClick);

  Grid.FCreate(FormLayer.Handle);
  Grid.SetBounds(28, 72, 1365, 440);
  Grid.CanFocus(True);
  Grid.RowCount(3);
  Grid.RowHeight(48);

  // На время массового добавления столбцов и заполнения ячеек отключаем
  // промежуточные обновления таблицы. EndUpdate обязательно вызывается
  // в finally, чтобы вернуть обновление даже при возникновении исключения.
  Grid.BeginUpdate;
  try
    // В примере показаны типы столбцов, которые используются в этой таблице.
    // TCurrencyColumn в обёртке доступен, но здесь не добавлен: его штатный
    // редактор при перетаскивании мышью изменяет числовое значение. Для цены
    // используется TFloatColumn — в нём можно выделять и копировать текст.
    Grid.AddTypedColumn(GRID_COLUMN_TEXT, 'Задача', 158);
    Grid.AddTypedColumn(GRID_COLUMN_CHECK, 'Включено', 88);
    Grid.AddTypedColumn(GRID_COLUMN_PROGRESS, 'Progress', 100);
    Grid.AddTypedColumn(GRID_COLUMN_POPUP, 'Режим', 122);
    Grid.AddTypedColumn(GRID_COLUMN_DATETIME, 'Дата и время', 165);
    Grid.AddTypedColumn(GRID_COLUMN_DATE, 'Дата', 110);
    Grid.AddTypedColumn(GRID_COLUMN_TIME, 'Время', 100);
    Grid.AddTypedColumn(GRID_COLUMN_FLOAT, 'Цена', 130);
    Grid.AddTypedColumn(GRID_COLUMN_FLOAT, 'Коэффициент', 105);
    Grid.AddTypedColumn(GRID_COLUMN_INTEGER, 'Объём, %', 80);
    Grid.AddTypedColumn(GRID_COLUMN_GLYPH, 'Статус', 72);
    Grid.AddTypedColumn(GRID_COLUMN_TEXT, 'Результат', 135);

    // Сначала создаём столбец Popup, затем добавляем варианты его списка.
    // Диапазон Progress и числовой формат также задаём после создания колонок.
    Grid.AddPopupItem(COL_MODE, 'Обычный');
    Grid.AddPopupItem(COL_MODE, 'Полный');
    Grid.AddPopupItem(COL_MODE, 'Выборочный');
    Grid.SetProgressRange(COL_PROGRESS, 0, 100);
    Grid.SetNumberFormat(COL_PRICE, 2, True);
    Grid.SetNumberFormat(COL_FACTOR, 2, False);

    // Загружаем изображения один раз и сохраняем их индексы. В строках
    // таблицы хранятся именно эти индексы, а не пути к файлам изображений.
    GridImageEnabled := Grid.AddImageFromFile(ExtractAndLoad('grid_ok.png'));
    GridImageDisabled := Grid.AddImageFromFile(ExtractAndLoad('grid_wait.png'));

    FillSampleRow(0, 'Распаковка', 'True', 'Полный', '149.90', '1.25', '45');
    FillSampleRow(1, 'Проверка файлов', 'True', 'Выборочный', '79.50', '0.90', '78');
    FillSampleRow(2, 'Копирование', 'False', 'Обычный', '35.00', '1.10', '12');
  finally
    Grid.EndUpdate;
  end;

  // Подсвечиваем редактируемые входные ячейки, чтобы отличать их от
  // вычисляемых столбцов. Цвет результата задаётся отдельно в UpdateRow: он
  // зависит от того, включена строка или отключена.
  Grid.SetCellColor(COL_PERCENT, 0, $FFEAF2FF);
  Grid.SetCellColor(COL_PERCENT, 1, $FFEAF2FF);
  Grid.SetCellColor(COL_PERCENT, 2, $FFEAF2FF);

  // Запрещаем ручное изменение вычисляемых столбцов. Общий ReadOnly у всей
  // таблицы оставляем False, иначе редактировать исходные данные тоже нельзя.
  Grid.SetColumnReadOnly(COL_PROGRESS, True);
  Grid.SetColumnReadOnly(COL_GLYPH, True);
  Grid.SetColumnReadOnly(COL_RESULT, True);
  Grid.ReadOnly(False);
  Grid.RowSelect(False);
  Grid.AlwaysShowSelection(True);
  Grid.ShowHeader(True);
  Grid.ColumnResize(True);
  Grid.ColumnMove(True);
  Grid.AlternatingRowBackground(True);
  Grid.ColLines(True);
  Grid.RowLines(True);

  GuideLabel.FCreate(FormLayer.Handle);
  GuideLabel.SetBounds(30, 526, 1360, 40);
  GuideLabel.AutoSize(False);
  GuideLabel.Text(
    'Цена — Float: текст можно выделять и копировать без изменения числа мышью. ' +
    'Check, Popup и процент участвуют в расчёте.');
  GuideLabel.FontSetting('Segoe UI', 12, $FF606060);
  GuideLabel.TextSetting(False, txLeading, txCenter);

  StatusLabel.FCreate(FormLayer.Handle);
  StatusLabel.SetBounds(30, 572, 1360, 105);
  StatusLabel.AutoSize(False);
  StatusLabel.FontSetting('Segoe UI', 11, $FF404040);
  StatusLabel.TextSetting(False, txLeading, txLeading);

  // Подключаем обработчики после создания и заполнения таблицы. Изменение
  // выделения и щелчок обновляют отображаемую строку, завершение редактирования
  // пересчитывает её уже после записи нового значения в модель. Отрисовка
  // результата выполняется отдельно, когда FMX перерисовывает соответствующую ячейку.
  Grid.OnSelChanged(@GridSelectionChanged);
  Grid.OnCellClick(@GridCellClicked);
  Grid.OnEditingDone(@GridEditingDone);
  Grid.OnDrawColumnCell(@GridDrawColumnCell);

  // После подключения событий пересчитываем строки вручную: при начальном
  // заполнении таблицы события редактирования ещё не вызывались. Затем
  // выбираем первую ячейку и повторно обновляем строку, чтобы статусная
  // подпись сразу соответствовала текущему выделению.
  UpdateRow(0);
  UpdateRow(1);
  UpdateRow(2);
  Grid.SelectCell(COL_NAME, 0);
  UpdateRow(0);
end;

// Подготавливаем окно мастера нужного размера, строим интерфейс FMX
// и показываем его после завершения настройки всех элементов.
procedure InitializeWizard();
begin
  EmptyWizardForm(1440, 720);
  FMXDesigning;
  FMXForm.Show;
end;
