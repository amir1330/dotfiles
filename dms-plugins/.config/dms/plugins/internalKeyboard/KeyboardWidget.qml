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

    readonly property string statePath: (Quickshell.env("XDG_RUNTIME_DIR") || "/tmp") + "/internal-kbd.state"

    property bool kbdOn: true
    property string warning: ""

    popoutWidth: 320
    popoutHeight: 190

    function toggle(): void {
        ipcProc.running = true;
    }

    Process {
        id: ipcProc
        command: ["dms", "ipc", "call", "internalKeyboard", "toggle"]
        stdout: StdioCollector {
            onStreamFinished: {
                const reply = text.trim();
                if (reply.startsWith("refused")) {
                    root.warning = reply;
                    if (typeof ToastService !== "undefined")
                        ToastService.showError(reply);
                } else {
                    root.warning = "";
                }
            }
        }
    }

    // Fallback for the very first paint, before the daemon has published state.
    Process {
        id: statusProc
        command: ["sh", "-c", "[ -e /sys/bus/serio/devices/serio0/driver ] && echo on || echo off"]
        stdout: StdioCollector {
            onStreamFinished: {
                root.kbdOn = text.trim() === "on";
                // the daemon may have created its state file meanwhile
                if (!stateFile.loaded)
                    stateFile.reload();
            }
        }
    }

    // The daemon owns the state; this file is its single publish point.
    FileView {
        id: stateFile
        path: root.statePath
        blockLoading: false
        watchChanges: true
        printErrors: false
        onLoaded: root.kbdOn = text().trim() === "on"
        onLoadFailed: statusProc.running = true
        onFileChanged: reload()
    }

    ccWidgetIcon: root.kbdOn ? "keyboard" : "keyboard_hide"
    ccWidgetPrimaryText: "Internal keyboard"
    ccWidgetSecondaryText: root.kbdOn ? "Enabled" : "Disabled"
    ccWidgetIsActive: root.kbdOn

    onCcWidgetToggled: root.toggle()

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
                text: "Needs an external keyboard: without one the internal keyboard cannot be turned off, and it turns back on by itself when the external one is unplugged."
                font.pixelSize: Theme.fontSizeSmall
                color: root.warning !== "" ? Theme.error : Theme.surfaceVariantText
            }
        }
    }
}
