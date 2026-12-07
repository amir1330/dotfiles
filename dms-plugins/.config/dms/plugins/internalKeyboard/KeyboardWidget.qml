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

    readonly property string kbdPath: "/usr/local/bin/internal-kbd"
    property bool kbdOn: true
    property bool busy: false

    popoutWidth: 320
    popoutHeight: 170

    function refresh(): void {
        statusProc.running = true;
    }

    function setKbd(on): void {
        if (root.busy)
            return;
        root.busy = true;
        actionProc.command = ["sudo", "-n", root.kbdPath, on ? "on" : "off"];
        actionProc.running = true;
    }

    function toggle(): void {
        root.setKbd(!root.kbdOn);
    }

    Process {
        id: statusProc
        command: ["sh", "-c", "[ -e /sys/bus/serio/devices/serio0/driver ] && echo on || echo off"]
        stdout: StdioCollector {
            onStreamFinished: root.kbdOn = text.trim() === "on"
        }
    }

    Process {
        id: actionProc
        onExited: {
            root.busy = false;
            root.refresh();
        }
    }

    Timer {
        interval: 1500
        running: true
        repeat: true
        onTriggered: {
            if (!root.busy)
                root.refresh();
        }
    }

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
                    ? "Use this before putting an external keyboard on top."
                    : "Mouse and touchpad still work, so you can re-enable it here."
                font.pixelSize: Theme.fontSizeSmall
                color: Theme.surfaceVariantText
            }
        }
    }

    IpcHandler {
        target: "internalKeyboard"

        function toggle(): string {
            root.toggle();
            return "toggle";
        }

        function on(): string {
            root.setKbd(true);
            return "on";
        }

        function off(): string {
            root.setKbd(false);
            return "off";
        }

        function status(): string {
            root.refresh();
            return root.kbdOn ? "on" : "off";
        }
    }
}
