import QtQuick
import Quickshell
import Quickshell.Io
import qs.Common
import qs.Services
import qs.DCommon.Widgets
import qs.Modules.Plugins

PluginComponent {
    id: root

    layerNamespacePlugin: "vpn-switch"

    property string mode: "off"
    readonly property bool active: mode === "hysteria"

    popoutWidth: 320
    popoutHeight: 210

    function refresh(): void {
        statusProc.running = true;
    }

    function setMode(m): void {
        mode = m;
        Quickshell.execDetached(["/usr/local/bin/vpn-mode", m]);
    }

    function toggle(): void {
        setMode(active ? "off" : "hysteria");
    }

    Process {
        id: statusProc
        command: ["/usr/local/bin/vpn-mode", "status"]
        stdout: StdioCollector {
            onStreamFinished: {
                const t = text.trim();
                if (t === "hysteria" || t === "off")
                    root.mode = t;
            }
        }
    }

    onCcWidgetExpanded: refresh()

    ccWidgetIcon: root.active ? "bolt" : "vpn_key_off"
    ccWidgetPrimaryText: "Hysteria"
    ccWidgetSecondaryText: root.active ? "On" : "Off"
    ccWidgetIsActive: root.active

    onCcWidgetToggled: root.toggle()

    Component.onCompleted: refresh()

    horizontalBarPill: Component {
        Row {
            spacing: Theme.spacingXXS

            DIcon {
                name: root.active ? "bolt" : "vpn_key_off"
                size: root.iconSize
                color: root.active ? Theme.primary : Theme.surfaceVariantText
            }
        }
    }

    popoutContent: Component {
        Column {
            width: parent.width
            spacing: Theme.spacingM

            Component.onCompleted: root.refresh()

            StyledText {
                width: parent.width
                text: root.active ? "Hysteria2: On" : "Hysteria2: Off"
                font.pixelSize: Theme.fontSizeLarge
                font.weight: Theme.fontWeightMedium
                color: Theme.surfaceText
            }

            Rectangle {
                width: parent.width
                height: 46
                radius: 0
                color: root.active ? Theme.primary : Theme.surfaceContainerHigh

                StyledText {
                    anchors.centerIn: parent
                    text: root.active ? "Turn Hysteria2 off" : "Turn Hysteria2 on"
                    font.pixelSize: Theme.fontSizeMedium
                    font.weight: Theme.fontWeightMedium
                    color: root.active ? Theme.onPrimary : Theme.surfaceText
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
                text: "Toggles Hysteria2 (sing-box) on this machine."
                font.pixelSize: Theme.fontSizeSmall
                color: Theme.surfaceVariantText
            }
        }
    }
}
