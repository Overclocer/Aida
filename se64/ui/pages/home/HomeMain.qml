import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Qt.labs.animation

Item {
    id: r
    property HomeMainPresenter presenter: FactoryPresenter.createHomeMainPresenter(this)

    property int count: 0

    Connections {
        function onPageChanged() {
            img.source = ""
            img.source = "image://aida/" + r.count + "image.png"
            r.count = r.count + 1
        }

        target: r.presenter
    }

    Rectangle {
        anchors {
            right: r.right
            left: r.left
            top: r.top
            bottom: sep1.top
        }

        z: 4
        visible: r.presenter.lock
        color: Dark64.colorBackgroundLighter

        MouseArea {
            anchors.fill: parent
            propagateComposedEvents: false
            onClicked: {

            }
        }

        BusyIndicator {
            anchors.centerIn: parent
            palette.dark: Dark64.colorHighlighted
            width: 56
            height: 56
            running: r.presenter.lock
        }
    }

    Item {
        id: flick
        z: -1

        anchors {
            top: parent.top
            right: parent.right
            left: parent.left
            bottom: sep1.top
        }

        clip: true

        Image {
            id: img

            property bool first: false

            fillMode: Image.PreserveAspectFit
            asynchronous: true

            onStatusChanged: {
                if (img.status == Image.Ready && !first) {
                    x = (flick.width - width) / 2
                    y = (flick.height - height) / 2
                    first = true
                }
            }

            Rectangle {
                id: imgWrap

                width: img.width + border.width * 2
                height: img.height + border.width * 2
                anchors.centerIn: parent
                color: "transparent"
                border.color: hover.hovered ? Dark64.colorHighlighted : Dark64.colorControlBase
                border.width: Dark64.sizeBorder * 2
                radius: 5

                DragHandler {
                    target: img
                }

                WheelHandler {
                    target: img
                    property: "scale"
                    targetTransformAroundCursor: false

                    onWheel: event => {
                                 if (img.scale < 0.2) {
                                     img.scale = 0.2
                                 }

                                 if (img.scale > 4) {
                                     img.scale = 4
                                 }
                             }
                }

                HoverHandler {
                    id: hover
                }
            }
        }
    }

    Rectangle {
        id: rightMenuWrap

        anchors {
            top: parent.top
            right: parent.right
            rightMargin: 10
            topMargin: 10
        }

        width: 42
        height: rightMenu.implicitHeight + rightMenu.anchors.margins * 2
        color: Dark64.colorBackgroundBase
        border.width: Dark64.sizeBorder
        border.color: Dark64.colorBorder
        radius: 5

        ColumnLayout {
            id: rightMenu

            anchors.fill: parent
            anchors.margins: 6
            spacing: 7

            Button64 {
                Layout.fillWidth: true
                Layout.preferredHeight: width
                icon.source: "qrc:/icons/icon/data_source.svg"
                padding: 1
                backgroundRadius: 4
                backgroundColor: hovered ? Dark64.colorControlDarker : "transparent"
                icon.color: sourceDataMain.visible ? Dark64.colorControlLighter : Dark64.colorControlBase

                Tooltip64 {
                    parent: parent
                    visible: parent.hovered
                    text: qsTr("Исходные данные")
                    delay: 500
                }

                onClicked: {
                    if (sourceDataMain.visible) {
                        sourceDataMain.visible = false
                    } else {
                        sourceDataMain.visible = true
                    }
                }
            }

            Button64 {
                Layout.fillWidth: true
                Layout.preferredHeight: width
                icon.source: "qrc:/icons/icon/matching.svg"
                padding: 1
                backgroundRadius: 4
                backgroundColor: hovered ? Dark64.colorControlDarker : "transparent"
                icon.color: matchingMain.visible ? Dark64.colorControlLighter : Dark64.colorControlBase

                Tooltip64 {
                    parent: parent
                    visible: parent.hovered
                    text: qsTr("Настройка соотнесений")
                    delay: 500
                }

                onClicked: {
                    if (matchingMain.visible) {
                        matchingMain.visible = false
                    } else {
                        matchingMain.visible = true
                    }
                }
            }

            Button64 {
                Layout.fillWidth: true
                Layout.preferredHeight: width
                icon.source: "qrc:/icons/icon/save_format.svg"
                padding: 1
                backgroundRadius: 4
                backgroundColor: hovered ? Dark64.colorControlDarker : "transparent"
                icon.color: saveFormatMain.visible ? Dark64.colorControlLighter : Dark64.colorControlBase

                Tooltip64 {
                    parent: parent
                    visible: parent.hovered
                    text: qsTr("Формат сохранения результата")
                    delay: 500
                }

                onClicked: {
                    if (saveFormatMain.visible) {
                        saveFormatMain.visible = false
                    } else {
                        saveFormatMain.visible = true
                    }
                }
            }

            // Button64 {
            //     Layout.fillWidth: true
            //     Layout.preferredHeight: width
            //     icon.source: "qrc:/icons/icon/data_current.svg"
            //     padding: 1
            //     backgroundRadius: 4
            //     backgroundColor: hovered ? Dark64.colorControlDarker : "transparent"
            //     icon.color: currentDataMain.visible ? Dark64.colorControlLighter : Dark64.colorControlBase

            //     Tooltip64 {
            //         parent: parent
            //         visible: parent.hovered
            //         text: qsTr("Текущие данные")
            //         delay: 500
            //     }

            //     onClicked: {
            //         if (currentDataMain.visible) {
            //             currentDataMain.visible = false;
            //         } else {
            //             currentDataMain.visible = true;
            //         }
            //     }
            // }
        }
    }

    Rectangle {
        id: leftMenuWrap

        anchors {
            top: parent.top
            left: parent.left
            leftMargin: 10
            topMargin: 10
        }

        width: 42
        height: leftMenu.implicitHeight + leftMenu.anchors.margins * 2
        color: Dark64.colorBackgroundBase
        border.width: Dark64.sizeBorder
        border.color: Dark64.colorBorder
        radius: 5

        ColumnLayout {
            id: leftMenu

            anchors.fill: parent
            anchors.margins: 6
            spacing: 7

            Button64 {
                Layout.fillWidth: true
                Layout.preferredHeight: width
                icon.source: "qrc:/icons/icon/restart.svg"
                padding: 1
                backgroundRadius: 4
                backgroundColor: hovered ? Dark64.colorControlDarker : "transparent"

                Tooltip64 {
                    parent: parent
                    visible: parent.hovered
                    text: qsTr("Перезапустить WS сервер")
                    delay: 500
                }

                onClicked: {
                    r.presenter.restartServer()
                }
            }

            Button64 {
                Layout.fillWidth: true
                Layout.preferredHeight: width
                icon.source: "qrc:/icons/icon/restart2.svg"
                padding: 1
                backgroundRadius: 4
                backgroundColor: hovered ? Dark64.colorControlDarker : "transparent"

                Tooltip64 {
                    parent: parent
                    visible: parent.hovered
                    text: qsTr("Переполучить текущую страницу")
                    delay: 500
                }

                onClicked: {
                    r.presenter.resetImage()
                }
            }
        }
    }

    Rectangle {
        id: bottomMenuWrap

        anchors {
            bottom: sep1.top
            horizontalCenter: parent.horizontalCenter
            bottomMargin: 10
        }

        width: bottomMenu.implicitWidth + bottomMenu.anchors.margins * 2
        height: 42
        color: Dark64.colorBackgroundBase
        border.width: Dark64.sizeBorder
        border.color: Dark64.colorBorder
        radius: 5

        RowLayout {
            id: bottomMenu

            anchors.fill: parent
            anchors.margins: 6
            spacing: 7

            Button64 {
                Layout.fillHeight: true
                Layout.preferredWidth: height
                icon.source: "qrc:/icons/icon/save.svg"
                padding: 1
                backgroundRadius: 4
                backgroundColor: hovered ? Dark64.colorControlDarker : "transparent"

                Tooltip64 {
                    parent: parent
                    visible: parent.hovered
                    text: qsTr("Сохранить")
                    delay: 500
                }

                onClicked: {
                    r.presenter.save()
                }
            }

            Button64 {
                Layout.fillHeight: true
                Layout.preferredWidth: height
                icon.source: "qrc:/icons/icon/left.svg"
                padding: 1
                backgroundRadius: 4
                backgroundColor: hovered ? Dark64.colorControlDarker : "transparent"

                Tooltip64 {
                    parent: parent
                    visible: parent.hovered
                    text: qsTr("К предыдущим данным")
                    delay: 500
                }

                onClicked: {
                    r.presenter.back()
                }
            }

            Button64 {
                Layout.fillHeight: true
                Layout.preferredWidth: height
                icon.source: "qrc:/icons/icon/regenerate.svg"
                padding: 1
                backgroundRadius: 4
                backgroundColor: hovered ? Dark64.colorControlDarker : "transparent"

                Tooltip64 {
                    parent: parent
                    visible: parent.hovered
                    text: qsTr("Перегенерировать")
                    delay: 500
                }
            }

            Button64 {
                Layout.fillHeight: true
                Layout.preferredWidth: height
                icon.source: "qrc:/icons/icon/right.svg"
                padding: 1
                backgroundRadius: 4
                backgroundColor: hovered ? Dark64.colorControlDarker : "transparent"

                Tooltip64 {
                    parent: parent
                    visible: parent.hovered
                    text: qsTr("К следующим данным")
                    delay: 500
                }

                onClicked: {
                    r.presenter.next()
                }
            }

            Button64 {
                Layout.fillHeight: true
                Layout.preferredWidth: height
                icon.source: "qrc:/icons/icon/auto_generate.svg"
                padding: 1
                backgroundRadius: 4
                backgroundColor: hovered ? Dark64.colorControlDarker : "transparent"

                Tooltip64 {
                    parent: parent
                    visible: parent.hovered
                    text: qsTr("Запустить автоматическую генерацию")
                    delay: 500
                }

                onClicked: {
                    r.presenter.startAutoGenerate()
                }
            }
        }
    }

    Rectangle {
        id: sep1
        anchors {
            right: r.right
            left: r.left
            bottom: statusBar.top
        }
        color: Dark64.colorBorder
        height: Dark64.sizeBorder
    }

    RowLayout {
        id: statusBar

        anchors {
            right: r.right
            left: r.left
            bottom: r.bottom
            leftMargin: 7
            rightMargin: 7
        }
        spacing: 7
        height: 30

        Text {
            Layout.fillWidth: true
            Layout.fillHeight: true
            text: r.presenter.lastMessage
            horizontalAlignment: Text.AlignLeft
            verticalAlignment: Text.AlignVCenter
            font.family: Dark64.fontMedium.name
            font.pointSize: 9
            font.weight: 500
            color: Dark64.colorControlLighter

            HoverHandler {
                id: hoverStatusBar
            }

            TapHandler {
                onTapped: {
                    statusList.visible = !statusList.visible
                }
            }

            Tooltip64 {
                parent: parent
                visible: hoverStatusBar.hovered
                text: qsTr("Журнал событий")
                delay: 500
            }
        }
    }

    Rectangle {
        id: statusList
        anchors {
            right: r.right
            left: r.left
            bottom: sep1.top
            top: r.top
        }
        color: Dark64.colorBackgroundLighter
        visible: false

        ListView {
            anchors.fill: parent
            anchors.leftMargin: 7
            anchors.rightMargin: 7
            spacing: 0
            clip: true

            model: r.presenter.messages

            delegate: Text {
                width: ListView.view.width
                height: 30
                horizontalAlignment: Text.AlignLeft
                verticalAlignment: Text.AlignVCenter
                font.family: Dark64.fontMedium.name
                font.pointSize: 9
                font.weight: 500
                color: Dark64.colorControlLighter

                text: modelData
            }
        }
    }

    SourceDataMain {
        id: sourceDataMain

        x: rightMenuWrap.x - width - 10
        y: rightMenuWrap.y + 10

        width: 350

        visible: false
    }

    MatchingMain {
        id: matchingMain

        x: rightMenuWrap.x - width - 10
        y: rightMenuWrap.y + 10

        width: 950

        visible: false
    }

    SaveFormatMain {
        id: saveFormatMain

        x: rightMenuWrap.x - width - 10
        y: rightMenuWrap.y + 10

        width: 400

        visible: false
    }

    // CurrentDataMain {
    //     id: currentDataMain

    //     x: rightMenuWrap.x - width - 10
    //     y: rightMenuWrap.y + 10

    //     visible: false
    // }
}
