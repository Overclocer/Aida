pragma Singleton

import QtQuick

QtObject {
    // Minimal theme
    readonly property color colorBackgroundBase: "#212121"
    readonly property color colorBackgroundLighter: "#262626"
    readonly property color colorControlBase: "#878787"
    readonly property color colorControlLighter: "#d1d1d1"
    readonly property color colorControlDarker: "#2e2e2e"
    readonly property color colorBorder: "#363636"
    readonly property color colorBackgroundTooltip: "#040404"
    readonly property color colorTextTooltip: "#ffffff"
    readonly property color colorShadow: "#60000000"
    readonly property color colorWhite: "#ffffff"
    readonly property color colorHighlighted: "#8660ba"

    readonly property int blurShadow: 15

    readonly property int sizeBorder: 1
    readonly property int sizeBorderRadius: 10
    //
    readonly property color colorBackground: "#1C1C1C"
    readonly property color colorBackgroundTransparent: "#D91C1C1C"
    readonly property color colorControl: "#1C1C1C"
    readonly property color colorPrimaryText: "#E0E0E0"
    readonly property color colorSecondaryText: "#595959"
    readonly property color colorIcon: "#E0E0E0"

    readonly property color colorAccent: "#212121"

    readonly property int baseAnimationMS: 350

    property FontLoader fontRegular: FontLoader {
        source: "qrc:/fonts/fonts/Inter_18pt-Regular.ttf"
    }

    property FontLoader fontMedium: FontLoader {
        source: "qrc:/fonts/fonts/Inter_18pt-Medium.ttf"
    }

    property FontLoader fontSemiBold: FontLoader {
        source: "qrc:/fonts/fonts/Inter_18pt-SemiBold.ttf"
    }

    property FontLoader fontBold: FontLoader {
        source: "qrc:/fonts/fonts/Inter_18pt-Bold.ttf"
    }
}
