import QtQuick

/*!
    @brief Экран главного окна приложения.
    @note Включает в себя границы, управление окном и само окно.
    @warning AppFrame64 должен быть первым и прямым потомком Window.
*/

Rectangle {
    id: root

    required property Window window
    default property alias contentData: content.data
    // Кол-во пикслей для области резайза
    property int resizeArea: 6

    anchors.fill: parent

    color: Dark64.colorBackground
    border.width: window.visibility === Window.Maximized ? 0 : Dark64.sizeBorder
    border.color: Dark64.colorBorder
    radius: window.visibility === Window.Maximized ? 0 : 10

    MouseArea {
        anchors {
            left: parent.left
            top: parent.top
            bottom: parent.bottom
        }
        width: root.resizeArea
        cursorShape: Qt.SizeHorCursor
        onPressed: mouse => {
            if (mouse.button === Qt.LeftButton) {
                mouse.accepted = false;
                root.window.startSystemResize(Qt.LeftEdge);
            }
        }
    }

    MouseArea {
        anchors {
            right: parent.right
            top: parent.top
            bottom: parent.bottom
        }
        width: root.resizeArea
        cursorShape: Qt.SizeHorCursor
        onPressed: mouse => {
            if (mouse.button === Qt.LeftButton) {
                mouse.accepted = false;
                root.window.startSystemResize(Qt.RightEdge);
            }
        }
    }

    MouseArea {
        anchors {
            top: parent.top
            left: parent.left
            right: parent.right
        }
        height: root.resizeArea
        cursorShape: Qt.SizeVerCursor
        onPressed: mouse => {
            mouse.accepted = false;
            root.window.startSystemResize(Qt.TopEdge);
        }
    }

    MouseArea {
        anchors {
            bottom: parent.bottom
            left: parent.left
            right: parent.right
        }
        height: root.resizeArea
        cursorShape: Qt.SizeVerCursor
        onPressed: mouse => {
            mouse.accepted = false;
            root.window.startSystemResize(Qt.BottomEdge);
        }
    }

    MouseArea {
        anchors.left: parent.left
        anchors.top: parent.top
        width: root.resizeArea
        height: root.resizeArea
        cursorShape: Qt.SizeFDiagCursor
        onPressed: mouse => {
            mouse.accepted = false;
            root.window.startSystemResize(Qt.TopEdge | Qt.LeftEdge);
        }
    }

    MouseArea {
        anchors.right: parent.right
        anchors.top: parent.top
        width: root.resizeArea
        height: root.resizeArea
        cursorShape: Qt.SizeBDiagCursor
        onPressed: mouse => {
            mouse.accepted = false;
            root.window.startSystemResize(Qt.TopEdge | Qt.RightEdge);
        }
    }

    MouseArea {
        anchors.left: parent.left
        anchors.bottom: parent.bottom
        width: root.resizeArea
        height: root.resizeArea
        cursorShape: Qt.SizeBDiagCursor
        onPressed: mouse => {
            mouse.accepted = false;
            root.window.startSystemResize(Qt.BottomEdge | Qt.LeftEdge);
        }
    }

    MouseArea {
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        width: root.resizeArea
        height: root.resizeArea
        cursorShape: Qt.SizeFDiagCursor
        onPressed: mouse => {
            mouse.accepted = false;
            root.window.startSystemResize(Qt.BottomEdge | Qt.RightEdge);
        }
    }

    Item {
        id: frameBar
        property int iconPadding: 6
        property int iconWidth: 40
        property int iconHeight: 30

        anchors {
            top: root.top
            left: root.left
            right: root.right
            margins: Dark64.sizeBorder
        }
        height: 30

        MouseArea {
            anchors.fill: parent
            propagateComposedEvents: true
            acceptedButtons: Qt.LeftButton

            onPressed: function (mouse) {
                mouse.accepted = false; // позволяем окну получить событие
                root.window.startSystemMove();
            }
        }

        IconButton64 {
            id: windowClose
            anchors.right: parent.right
            width: parent.iconWidth
            height: parent.iconHeight
            icon.source: "qrc:/icons/icon/close.svg"
            leftPadding: parent.iconPadding
            rightPadding: parent.iconPadding

            onClicked: root.window.close()
        }

        IconButton64 {
            id: windowCollapse
            anchors.right: windowClose.left
            width: parent.iconWidth
            height: parent.iconHeight
            icon.source: "qrc:/icons/icon/fullscreen.svg"
            leftPadding: parent.iconPadding
            rightPadding: parent.iconPadding

            onClicked: {
                if (root.window.visibility === Window.Maximized)
                    root.window.showNormal();
                else
                    root.window.showMaximized();
            }
        }

        IconButton64 {
            id: windowHide
            anchors.right: windowCollapse.left
            width: parent.iconWidth
            height: parent.iconHeight
            icon.source: "qrc:/icons/icon/line.svg"
            leftPadding: parent.iconPadding
            rightPadding: parent.iconPadding

            onClicked: root.window.showMinimized()
        }
    }

    Item {
        id: content
        anchors {
            top: frameBar.bottom
            right: parent.right
            left: parent.left
            bottom: parent.bottom
        }
    }
}
