import QtQuick
import Quickshell
import Quickshell.Io
import qs.Common
import qs.Services
import qs.DCommon.Widgets
import qs.Modules.Plugins

PluginComponent {
    id: root

    layerNamespacePlugin: "internal-keyboard"

    property bool kbdOn: true

    popoutWidth: 320
    popoutHeight: 190

    function refresh(): void {
        statusProc.running = true;
    }

    function toggle(): void {
        Quickshell.execDetached(["dms", "ipc", "call", "internalKeyboard", "toggle"]);
        refreshTimer.restart();
    }

    Process {
        id: statusProc
        command: ["sh", "-c", "[ -e /sys/bus/serio/devices/serio0/driver ] && echo on || echo off"]
        stdout: StdioCollector {
            onStreamFinished: root.kbdOn = text.trim() === "on"
        }
    }

    Timer {
        id: refreshTimer
        interval: 600
        onTriggered: root.refresh()
    }

    Timer {
        interval: 2000
        running: true
        repeat: true
        onTriggered: root.refresh()
    }

    ccWidgetIcon: root.kbdOn ? "keyboard" : "keyboard_hide"
    ccWidgetPrimaryText: "Internal keyboard"
    ccWidgetSecondaryText: root.kbdOn ? "Enabled" : "Disabled"
    ccWidgetIsActive: root.kbdOn

    onCcWidgetToggled: root.toggle()

    Component.onCompleted: refresh()

    horizontalBarPill: Component {
        Row {
            spacing: Theme.spacingXXS

            DIcon {
                name: root.kbdOn ? "keyboard" : "keyboard_hide"
                size: root.iconSize
                color: root.kbdOn ? Theme.surfaceText : Theme.error
            }
        }
    }

    popoutContent: Component {
        Column {
            width: parent.width
            spacing: Theme.spacingM

            StyledText {
                width: parent.width
                text: root.kbdOn ? "Internal keyboard is ON" : "Internal keyboard is OFF"
                font.pixelSize: Theme.fontSizeLarge
                font.weight: Theme.fontWeightMedium
                color: Theme.surfaceText
            }

            Rectangle {
                width: parent.width
                height: 46
                radius: 0
                color: root.kbdOn ? Theme.primary : Theme.surfaceContainerHigh

                StyledText {
                    anchors.centerIn: parent
                    text: root.kbdOn ? "Disable internal keyboard" : "Enable internal keyboard"
                    font.pixelSize: Theme.fontSizeMedium
                    font.weight: Theme.fontWeightMedium
                    color: root.kbdOn ? Theme.onPrimary : Theme.surfaceText
                }

                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: root.toggle()
                }
            }

            StyledText {
                width: parent.width
                wrapMode: Text.WordWrap
                text: root.kbdOn
                    ? "Put an external keyboard on top first. The internal one re-enables automatically when the screen locks, the lid closes, or the external keyboard disappears."
                    : "Safety is active: it will turn back on by itself if the lid closes, the screen locks, or no external keyboard is connected."
                font.pixelSize: Theme.fontSizeSmall
                color: Theme.surfaceVariantText
            }
        }
    }
}
