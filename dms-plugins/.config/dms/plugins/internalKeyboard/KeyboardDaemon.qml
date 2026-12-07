import QtQuick
import Quickshell
import Quickshell.Io
import qs.Common
import qs.Services
import qs.Modules.Plugins

PluginComponent {
    id: root

    pluginId: "internalKeyboard"
    pluginService: PluginService

    readonly property string kbdPath: "/usr/local/bin/internal-kbd"

    property bool internalOn: true
    property bool externalPresent: false
    property bool locked: false
    property bool lidClosed: false
    property bool busy: false

    function refresh(): void {
        statusProc.running = true;
        extProc.running = true;
        lidProc.running = true;
        root.locked = IdleService.isShellLocked;
    }

    function evaluate(): void {
        if (root.internalOn || root.busy)
            return;
        // Safety: never leave the machine without a usable keyboard.
        if (root.locked || root.lidClosed || !root.externalPresent)
            root.enableInternal();
    }

    function enableInternal(): void {
        if (root.busy)
            return;
        root.busy = true;
        enableProc.running = true;
    }

    function setInternal(on): void {
        if (root.busy)
            return;
        root.busy = true;
        actionProc.command = ["sudo", "-n", root.kbdPath, on ? "on" : "off"];
        actionProc.running = true;
    }

    function toggle(): void {
        root.setInternal(!root.internalOn);
    }

    Process {
        id: statusProc
        command: ["sh", "-c", "[ -e /sys/bus/serio/devices/serio0/driver ] && echo on || echo off"]
        stdout: StdioCollector {
            onStreamFinished: {
                root.internalOn = text.trim() === "on";
                root.evaluate();
            }
        }
    }

    Process {
        id: extProc
        command: ["sh", Qt.resolvedUrl("external-kbd.sh").toString().replace(/^file:\/\//, "")]
        stdout: StdioCollector {
            onStreamFinished: {
                root.externalPresent = text.trim() === "1";
                root.evaluate();
            }
        }
    }

    Process {
        id: lidProc
        command: ["sh", "-c", "awk '/state:/{print $2}' /proc/acpi/button/lid/*/state 2>/dev/null | head -1"]
        stdout: StdioCollector {
            onStreamFinished: {
                root.lidClosed = text.trim() === "closed";
                root.evaluate();
            }
        }
    }

    Process {
        id: enableProc
        command: ["sudo", "-n", root.kbdPath, "on"]
        onExited: {
            root.busy = false;
            root.refresh();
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
        interval: 2500
        running: true
        repeat: true
        onTriggered: root.refresh()
    }

    Connections {
        target: IdleService
        function onIsShellLockedChanged() {
            root.locked = IdleService.isShellLocked;
            root.evaluate();
        }
    }

    Component.onCompleted: refresh()

    IpcHandler {
        target: "internalKeyboard"

        function toggle(): string {
            root.toggle();
            return "toggle";
        }

        function on(): string {
            root.setInternal(true);
            return "on";
        }

        function off(): string {
            root.setInternal(false);
            return "off";
        }

        function status(): string {
            root.refresh();
            return root.internalOn ? "on" : "off";
        }
    }
}
