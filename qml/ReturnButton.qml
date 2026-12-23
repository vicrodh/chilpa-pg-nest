import QtQuick
import QtQuick.Controls.Basic as Controls

// The way back to Chilpa's own pages. It acts on release, so a swipe that
// starts on it does nothing.
Controls.AbstractButton {
    id: button
    required property var colors
    property string glyph: ""
    property string glyphFamily: ""
    property string tip: ""
    implicitWidth: label.implicitWidth + 24
    implicitHeight: 36
    hoverEnabled: true
    focusPolicy: Qt.TabFocus
    Accessible.name: tip
    Controls.ToolTip.visible: hovered
    Controls.ToolTip.text: tip
    Controls.ToolTip.delay: 650
    HoverHandler { cursorShape: Qt.PointingHandCursor }
    contentItem: Item {
        Row {
            id: label
            anchors.centerIn: parent
            spacing: 4
            Text { anchors.verticalCenter: parent.verticalCenter; text: button.glyph; font.family: button.glyphFamily || button.font.family; font.pixelSize: 16; color: word.color }
            Text { id: word; anchors.verticalCenter: parent.verticalCenter; text: "Chilpa"; font.pixelSize: 12; font.weight: Font.Medium; color: button.hovered || button.down || button.visualFocus ? button.colors.text : button.colors.muted }
        }
    }
    background: Rectangle {
        radius: height / 2
        color: button.hovered || button.down ? button.colors.panel : "transparent"
        border.width: button.visualFocus ? 2 : 0
        border.color: button.colors.accent
    }
}
