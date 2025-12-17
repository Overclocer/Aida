pragma Singleton

import QtQuick

QtObject {
    readonly property color colorBackground: "#1C1C1C"
    readonly property color colorPrimaryText: "#E0E0E0"
    readonly property color colorSecondaryText: "#595959"
    readonly property color colorInactiveText: "#595959"
    readonly property color colorBorder: "#292929"
    readonly property color colorIconActive: "#E0E0E0"
    readonly property color colorIconInactive: "#595959"
    readonly property color colorShadow: "#60000000"
    readonly property color colorAccent: "#262626"
    readonly property color colorAccent2: "red"

    readonly property int sizeBorder: 2
    readonly property int sizeBorderRadius: 30

    readonly property int blurShadow: 15

    readonly property int baseAnimationMS: 300

    property FontLoader fontMedium: FontLoader {
        source: "qrc:/fonts/fonts/Inter_18pt-Medium.ttf"
    }

    property FontLoader fontSemiBold: FontLoader {
        source: "qrc:/fonts/fonts/Inter_18pt-SemiBold.ttf"
    }

    property FontLoader fontBold: FontLoader {
        source: "qrc:/fonts/fonts/Inter_18pt-Bold.ttf"
    }

    property FontLoader fontTitle: FontLoader {
        source: "qrc:/fonts/fonts/akira.otf"
    }
}
