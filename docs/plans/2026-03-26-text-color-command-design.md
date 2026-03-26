# Дизайн: команда SetTextColor (0x05)

## Краткое описание

Новая команда протокола `SetTextColor` (0x05) — устанавливает цвет заливки текстовой ноды в Figma по имени. Цвет задаётся HEX-строкой (`#RRGGBB`). Команда независима от `SendText` — позволяет менять цвет без изменения содержимого текста.

## Требования

- Пользователь вводит HEX-код цвета в текстовое поле в QML UI
- Цвет применяется ко всей текстовой ноде целиком (не поcимвольно)
- Новый выделенный тип команды `0x05` в бинарном протоколе
- Обратная совместимость — существующие команды не меняются

## Протокол

### Новое значение enum

```typescript
// aida64/code.ts
enum TypeMessage {
    RequestPage   = 0x01,
    RequestNodes  = 0x02,
    SendText      = 0x03,
    SendImg       = 0x04,
    SendTextColor = 0x05,  // НОВОЕ
}
```

### Формат сообщения

```
[0x05][имя_ноды_utf8][hex_цвет_utf8]
```

- `имя_ноды_utf8` — имя целевой TEXT-ноды в Figma
- `hex_цвет_utf8` — строка вида `#FF5500` (7 байт: # + 6 hex-цифр)

### Ответ

```typescript
figma.ui.postMessage({ type: "sendTextColor", result: encode([stringToUtf8Bytes(resultMessage)]) })
```

## Figma-плагин (aida64/code.ts)

### Новая функция `setTextColor(decoded: Uint8Array[])`

```typescript
async function setTextColor(decoded: Uint8Array[]) {
    let result = "";

    if (decoded.length < 3) {
        result = "Недостаточно данных для установки цвета текста";
        console.error(result);
        figma.ui.postMessage({ type: "sendTextColor", result: encode([stringToUtf8Bytes(result)]) });
        return;
    }

    const nodeName = utf8BytesToString(decoded[1]);
    const hexColor = utf8BytesToString(decoded[2]); // например "#FF5500"

    // Валидация HEX-формата
    const hexRegex = /^#[0-9A-Fa-f]{6}$/;
    if (!hexRegex.test(hexColor)) {
        result = "Неверный формат цвета: " + hexColor + ". Ожидается #RRGGBB";
        console.error(result);
        figma.ui.postMessage({ type: "sendTextColor", result: encode([stringToUtf8Bytes(result)]) });
        return;
    }

    // Парсинг HEX в RGB (диапазон 0..1 для Figma API)
    const r = parseInt(hexColor.slice(1, 3), 16) / 255;
    const g = parseInt(hexColor.slice(3, 5), 16) / 255;
    const b = parseInt(hexColor.slice(5, 7), 16) / 255;

    const nodes = figma.currentPage.findAll(
        n => n.type === "TEXT" && n.name === nodeName
    ) as TextNode[];

    if (!nodes.length) {
        result = "Не найдены текстовые ноды с именем: " + nodeName;
        console.error(result);
    } else {
        for (const node of nodes) {
            node.fills = [{ type: "SOLID", color: { r, g, b } }];
        }
        result = `Цвет ${hexColor} установлен на "${nodeName}"`;
        console.log(result);
    }

    figma.ui.postMessage({ type: "sendTextColor", result: encode([stringToUtf8Bytes(result)]) });
}
```

### Новый case в обработчике сообщений

```typescript
case TypeMessage.SendTextColor:
    setTextColor(decodedMessages).catch(err => console.error(err));
    break;
```

Примечание: `.catch()` обрабатывает rejected promise (заодно решает существующую проблему с unhandled promises).

## Десктопное приложение (se64)

### Изменения QML UI (HomeMain.qml)

Добавить `TextField64` с placeholder `#FFFFFF` рядом с полем ввода текста. Поле принимает 7-символьные HEX-строки.

```qml
InputBlock64 {
    title: "Цвет"
    description: "Цвет заливки текста в формате #RRGGBB"

    TextField64 {
        Layout.fillWidth: true
        placeholderText: "#FFFFFF"
        maximumLength: 7
        validator: RegularExpressionValidator {
            regularExpression: /^#[0-9A-Fa-f]{0,6}$/
        }
    }
}
```

### C++ протокол (PluginServer)

`PluginServer::binaryMessageReceived()` сейчас пустой. Нужно реализовать:
1. Декодирование входящих бинарных сообщений
2. Маршрутизацию ответов к нужному обработчику

Для отправки — добавить метод в `PluginServer`:

```cpp
void PluginServer::sendTextColor(const QString& nodeName, const QString& hexColor);
```

Метод кодирует `[0x05][nodeName][hexColor]` по тому же escape-протоколу и отправляет через `_pluginClient->sendBinaryMessage(data)`.

### HomeMainPresenter

Добавить метод для связи QML с сервером:

```cpp
Q_INVOKABLE void setTextColor(const QString& nodeName, const QString& hexColor);
```

## Поток данных

```
QML TextField (ввод hex)
  -> HomeMainPresenter::setTextColor(nodeName, hexColor)
    -> PluginServer::sendTextColor(nodeName, hexColor)
      -> WebSocket бинарное сообщение
        -> Figma-плагин ui.html onmessage
          -> code.ts figma.ui.onmessage
            -> setTextColor(decoded)
              -> node.fills = [{type: "SOLID", color: {r, g, b}}]
```

## Валидация

- QML-сторона: `RegularExpressionValidator` ограничивает ввод валидным HEX-форматом
- Плагин-сторона: regex `/^#[0-9A-Fa-f]{6}$/` валидирует перед применением
- Двойная валидация обеспечивает надёжность независимо от источника сообщения

## За рамками (out of scope)

- Color picker UI (пока только текстовое поле)
- Посимвольная раскраска (per-character ranges)
- Альфа-канал (прозрачность)
- Пресеты / палитра цветов
