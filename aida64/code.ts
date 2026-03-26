figma.showUI(__html__, { width: 300, height: 200 });

enum TypeMessage {
    RequestPage = 0x01,
    RequestNodes = 0x02,
    SendText = 0x03,
    SendImg = 0x04,
    SendTextColor = 0x05,
}

const DELIMITER = 0xFF;
const ESC = 0xFE;

function stringToUtf8Bytes(str: string): Uint8Array {
    const bytes: number[] = [];
    for (let i = 0; i < str.length; i++) {
        let codePoint = str.charCodeAt(i);

        // Проверка на суррогатную пару (emoji и редкие символы)
        if (0xd800 <= codePoint && codePoint <= 0xdbff && i + 1 < str.length) {
            const next = str.charCodeAt(i + 1);
            if (0xdc00 <= next && next <= 0xdfff) {
                codePoint = 0x10000 + ((codePoint - 0xd800) << 10) + (next - 0xdc00);
                i++; // пропускаем следующий символ, он уже учтён
            }
        }

        // Преобразуем в UTF-8
        if (codePoint <= 0x7f) {
            bytes.push(codePoint);
        } else if (codePoint <= 0x7ff) {
            bytes.push(
                0xc0 | (codePoint >> 6),
                0x80 | (codePoint & 0x3f)
            );
        } else if (codePoint <= 0xffff) {
            bytes.push(
                0xe0 | (codePoint >> 12),
                0x80 | ((codePoint >> 6) & 0x3f),
                0x80 | (codePoint & 0x3f)
            );
        } else {
            bytes.push(
                0xf0 | (codePoint >> 18),
                0x80 | ((codePoint >> 12) & 0x3f),
                0x80 | ((codePoint >> 6) & 0x3f),
                0x80 | (codePoint & 0x3f)
            );
        }
    }
    return new Uint8Array(bytes);
}

function utf8BytesToString(bytes: Uint8Array): string {
    let out = "";
    let i = 0;

    while (i < bytes.length) {
        const b = bytes[i++];

        if (b < 0x80) {
            out += String.fromCharCode(b);
        } else if (b < 0xE0) {
            const b2 = bytes[i++];
            out += String.fromCharCode(((b & 0x1F) << 6) | (b2 & 0x3F));
        } else if (b < 0xF0) {
            const b2 = bytes[i++];
            const b3 = bytes[i++];
            out += String.fromCharCode(
                ((b & 0x0F) << 12) |
                ((b2 & 0x3F) << 6) |
                (b3 & 0x3F)
            );
        } else {
            const b2 = bytes[i++];
            const b3 = bytes[i++];
            const b4 = bytes[i++];
            let code =
                ((b & 0x07) << 18) |
                ((b2 & 0x3F) << 12) |
                ((b3 & 0x3F) << 6) |
                (b4 & 0x3F);
            code -= 0x10000;
            out += String.fromCharCode(
                0xD800 + (code >> 10),
                0xDC00 + (code & 0x3FF)
            );
        }
    }
    return out;
}

/* Функции для кодирования и декодирования сообщений с использованием экранирования */
function encode(elements: Uint8Array[]): Uint8Array {
    let length = 0;
    for (const el of elements) {
        for (const b of el) {
            if (b === DELIMITER || b === ESC) {
                length += 2;
            }
            else {
                length += 1;
            }
        }
        length += 1;
    }

    const result = new Uint8Array(length);
    let offset = 0;

    for (const el of elements) {
        for (const b of el) {
            if (b === DELIMITER || b === ESC) {
                result[offset++] = ESC;
            }
            result[offset++] = b;
        }
        result[offset++] = DELIMITER;
    }
    return result;
}

/* Декодирование сообщения с учетом экранирования */
function decode(bytes: Uint8Array): Uint8Array[] {
    const elements: Uint8Array[] = [];
    let temp: number[] = [];
    let i = 0;

    while (i < bytes.length) {
        const b = bytes[i++];
        if (b === ESC) {
            temp.push(bytes[i++]);
        } else if (b === DELIMITER) {
            elements.push(new Uint8Array(temp));
            temp = [];
        } else {
            temp.push(b);
        }
    }
    return elements;
}

/* Обработчик запроса страницы */
async function requestPageHandler() {
    await new Promise(resolve => setTimeout(resolve, 500));
    const bytes = await figma.currentPage.exportAsync({
        format: "PNG",
        constraint: { type: "SCALE", value: 1 },
    });
    const encoded = encode([bytes]);
    // Отправляем бинарный PNG в UI
    figma.ui.postMessage({ type: "requestPage", png: encoded });
}

/* Получение имен всех текстовых и геометрических нод на странице */
function getAllNodeNames() {
    const types = ["RECTANGLE", "ELLIPSE", "POLYGON", "STAR", "TEXT"] as const;

    const nodes = figma.currentPage.findAll(n =>
        types.indexOf(n.type as typeof types[number]) !== -1
    );

    const encoded = encode(nodes.map(node => stringToUtf8Bytes(node.name)));

    figma.ui.postMessage({ type: "requestNodes", nodes: encoded });
}

async function setText(decoded: Uint8Array[]) {
    var result = "";
    if (decoded.length < 3) {
        result = "Недостаточно данных для установки текста";
        console.error(result);
    }
    else {
        const nodeName = utf8BytesToString(decoded[1]);
        const text = utf8BytesToString(decoded[2]);

        console.log(nodeName, text);

        const nodes = figma.currentPage.findAll(
            n => n.type === "TEXT" && n.name === nodeName
        ) as TextNode[];

        if (!nodes.length) {
            result = "Не найдены текстовые ноды с именем: " + nodeName;
            console.error(result);
        }
        else {
            for (const node of nodes) {
                // если mixed fonts — берём первый сегмент
                if (node.fontName === figma.mixed) {
                    const len = node.characters.length;
                    const font = node.getRangeFontName(0, Math.max(1, len)) as FontName;
                    await figma.loadFontAsync(font);
                } else {
                    await figma.loadFontAsync(node.fontName as FontName);
                }

                node.characters = text;
            }
            result = `Установлен текст "${text}" в "${nodeName}"`;
            console.log(result);
        }
    }

    const encoded = encode([stringToUtf8Bytes(result)]);
    figma.ui.postMessage({ type: "sendText", result: encoded });
}

async function setImage(decoded: Uint8Array[]) {
    let result = "";

    if (decoded.length < 3) {
        result = "Недостаточно данных для вставки изображения";
        console.error(result);
        const encodedError = encode([stringToUtf8Bytes(result)]);
        figma.ui.postMessage({ type: "sendImg", result: encodedError });
        return;
    }

    const nodeName = utf8BytesToString(decoded[1]);
    const imgBytes = decoded[2];  // PNG как Uint8Array
    const mode = decoded.length >= 4 ? utf8BytesToString(decoded[3]).toUpperCase() : "FILL";

    // Найти только RECTANGLE по имени
    const nodes = figma.currentPage.findAll(
        n => n.type === "RECTANGLE" && n.name === nodeName
    ) as RectangleNode[];

    if (!nodes.length) {
        result = "Не найдены прямоугольники с именем: " + nodeName;
        console.error(result);
    } else {
        const image = figma.createImage(imgBytes);

        for (const node of nodes) {
            // создаём новый объект ImagePaint сразу с нужным scaleMode
            let fill: ImagePaint;
            switch (mode) {
                case "FIT":
                    fill = {
                        type: "IMAGE",
                        imageHash: image.hash,
                        scaleMode: "FIT"
                    };
                    break;
                case "CROP":
                    fill = {
                        type: "IMAGE",
                        imageHash: image.hash,
                        scaleMode: "CROP"
                    };
                    break;
                case "TILL":
                    fill = {
                        type: "IMAGE",
                        imageHash: image.hash,
                        scaleMode: "TILE"
                    };
                    break;
                default:
                    fill = {
                        type: "IMAGE",
                        imageHash: image.hash,
                        scaleMode: "FILL"
                    };
            }

            node.fills = [fill];
        }

        result = `Изображение вставлено в "${nodeName}" с режимом ${mode}`;
        console.log(result);
    }

    const encoded = encode([stringToUtf8Bytes(result)]);
    figma.ui.postMessage({ type: "sendImg", result: encoded });
}


async function setTextColor(decoded: Uint8Array[]) {
    let result = "";

    if (decoded.length < 3) {
        result = "Недостаточно данных для установки цвета текста";
        console.error(result);
        figma.ui.postMessage({ type: "sendTextColor", result: encode([stringToUtf8Bytes(result)]) });
        return;
    }

    const nodeName = utf8BytesToString(decoded[1]);
    const hexColor = utf8BytesToString(decoded[2]);

    const hexRegex = /^#[0-9A-Fa-f]{6}$/;
    if (!hexRegex.test(hexColor)) {
        result = "Неверный формат цвета: " + hexColor + ". Ожидается #RRGGBB";
        console.error(result);
        figma.ui.postMessage({ type: "sendTextColor", result: encode([stringToUtf8Bytes(result)]) });
        return;
    }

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

/* Обработчик сообщений от UI */
figma.ui.onmessage = (msg) => {
    if (msg.type === "wsMessage") {
        // Проверка на наличие данных
        if (!msg.bytes) {
            return;
        }
        // Проверка на пустой массив
        if (msg.bytes.length === 0) {
            return;
        }

        const decodedMessages = decode(new Uint8Array(msg.bytes));
        if (decodedMessages.length < 1) {
            return;
        }
        const typeByte = decodedMessages[0][0];
        console.log("Received message of type:", typeByte);

        switch (typeByte) {
            case TypeMessage.RequestPage:
                requestPageHandler();
                break;
            case TypeMessage.RequestNodes:
                getAllNodeNames();
                break;
            case TypeMessage.SendText:
                setText(decodedMessages);
                break;
            case TypeMessage.SendImg:
                setImage(decodedMessages);
                break;
            case TypeMessage.SendTextColor:
                setTextColor(decodedMessages).catch(err => console.error(err));
                break;
            default:
                console.log("Неизвестный тип сообщения:", typeByte);
        }
    }
};