figma.showUI(__html__, { width: 300, height: 200 });

enum TypeMessage {
    RequestPage = 1,
}

/* Обработчик запроса страницы */
async function requestPageHandler() {
    const pngBytes = await figma.currentPage.exportAsync({
        format: "PNG",
        constraint: { type: "SCALE", value: 1 },
    });
    // Отправляем бинарный PNG в UI
    figma.ui.postMessage({ type: "requestPage", png: pngBytes });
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

        const typeByte = msg.bytes[0];
        console.log("Received message of type:", typeByte);

        switch (typeByte) {
            case TypeMessage.RequestPage:
                requestPageHandler();
                break;
            default:
                console.log("Неизвестный тип сообщения:", typeByte);
        }
    }
};