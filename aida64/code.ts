figma.showUI(__html__, { width: 300, height: 200 });

enum TypeMessage {
    RequestPage = 0x01,
    RequestNodes = 0x02,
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
    const pngBytes = await figma.currentPage.exportAsync({
        format: "PNG",
        constraint: { type: "SCALE", value: 1 },
    });
    const encoded = encode([pngBytes]);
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
        const typeByte = msg.bytes[0];
        console.log("Received message of type:", typeByte);

        switch (typeByte) {
            case TypeMessage.RequestPage:
                requestPageHandler();
                break;
            case TypeMessage.RequestNodes:
                getAllNodeNames();
                break;
            default:
                console.log("Неизвестный тип сообщения:", typeByte);
        }
    }
};