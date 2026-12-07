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
    readonly property var options: [
        { id: "awg", label: "AmneziaWG", icon: "vpn_lock", hint: "Full tunnel via 10.8.0.2, DNS filter 10.8.0.1" },
        { id: "hysteria", label: "Hysteria2", icon: "bolt", hint: "sing-box tun0, DNS via AdGuard Family" },
        { id: "off", label: "Off", icon: "vpn_key_off", hint: "No tunnel, direct connection" }
    ]

    popoutWidth: 320
    popoutHeight: 250

    function refresh(): void {
        statusProc.running = true;
    }

    function setMode(m): void {
        mode = m;
        Quickshell.execDetached(["sh", "-c", "sudo -n /usr/local/bin/vpn-mode " + m]);
        refreshTimer.restart();
    }

    function cycle(): void {
        if (mode === "awg")
            setMode("hysteria");
        else if (mode === "hysteria")
            setMode("off");
        else
            setMode("awg");
    }

    function labelFor(m): string {
        if (m === "awg")
            return "AmneziaWG";
        if (m === "hysteria")
            return "Hysteria2";
        return "Off";
    }

    Process {
        id: statusProc
        command: ["sudo", "-n", "/usr/local/bin/vpn-mode", "status"]
        stdout: StdioCollector {
            onStreamFinished: {
                const t = text.trim();
                if (t === "awg" || t === "hysteria" || t === "off")
                    root.mode = t;
            }
        }
    }

    Timer {
        id: refreshTimer
        interval: 1200
        onTriggered: root.refresh()
    }

    Timer {
        interval: 3000
        running: true
        repeat: true
        onTriggered: root.refresh()
    }

    ccWidgetIcon: root.mode === "awg" ? "vpn_lock" : (root.mode === "hysteria" ? "bolt" : "vpn_key_off")
    ccWidgetPrimaryText: "VPN"
    ccWidgetSecondaryText: root.labelFor(root.mode)
    ccWidgetIsActive: root.mode !== "off"

    onCcWidgetToggled: root.cycle()

    Component.onCompleted: refresh()

    horizontalBarPill: Component {
        Row {
            spacing: Theme.spacingXXS

            DIcon {
                name: root.mode === "awg" ? "vpn_lock" : (root.mode === "hysteria" ? "bolt" : "vpn_key_off")
                size: root.iconSize
                color: root.mode !== "off" ? Theme.primary : Theme.surfaceVariantText
            }
        }
    }

    popoutContent: Component {
        Column {
            width: parent.width
            spacing: Theme.spacingS

            StyledText {
                width: parent.width
                text: "VPN: " + root.labelFor(root.mode)
                font.pixelSize: Theme.fontSizeLarge
                font.weight: Theme.fontWeightMedium
                color: Theme.surfaceText
            }

            Repeater {
                model: root.options

                Rectangle {
                    width: parent.width
                    height: 44
                    radius: 0
                    color: root.mode === modelData.id ? Theme.primary : Theme.surfaceContainerHigh

                    Row {
                        anchors.fill: parent
                        anchors.leftMargin: Theme.spacingM
                        anchors.rightMargin: Theme.spacingM
                        spacing: Theme.spacingS

                        DIcon {
                            anchors.verticalCenter: parent.verticalCenter
                            name: modelData.icon
                            size: 18
                            color: root.mode === modelData.id ? Theme.onPrimary : Theme.surfaceText
                        }

                        StyledText {
                            anchors.verticalCenter: parent.verticalCenter
                            text: modelData.label
                            font.pixelSize: Theme.fontSizeMedium
                            font.weight: Theme.fontWeightMedium
                            color: root.mode === modelData.id ? Theme.onPrimary : Theme.surfaceText
                        }
                    }

                    MouseArea {
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: root.setMode(modelData.id)
                    }
                }
            }

            StyledText {
                width: parent.width
                wrapMode: Text.WordWrap
                text: "Only one tunnel at a time. AmneziaWG filters adult/malware domains through the server resolver; Hysteria2 uses AdGuard Family."
                font.pixelSize: Theme.fontSizeSmall
                color: Theme.surfaceVariantText
            }
        }
    }
}
