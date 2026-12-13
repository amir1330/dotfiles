import QtQuick
import Quickshell
import Quickshell.Io
import qs.Common
import qs.Services
import qs.Modules.Plugins

// Toggles the laptop's internal keyboard. State is refreshed only on real
// events (startup, our own actions, keyboard hotplug) — no timers, no polling.
// Safety: the internal keyboard is never unbound while it is the only keyboard,
// and it comes back by itself when the external keyboard is unplugged.
PluginComponent {
    id: root

    pluginId: "internalKeyboard"
    pluginService: PluginService

    readonly property string kbdPath: "/usr/local/bin/internal-kbd"
    readonly property string statePath: (Quickshell.env("XDG_RUNTIME_DIR") || "/tmp") + "/internal-kbd.state"

    property bool internalOn: true
    property bool externalPresent: false
    property bool busy: false
    property string published: ""
    property int udevRestarts: 0

    function sync(): void {
        statusProc.running = true;
    }

    function runKbd(action: string): void {
        if (root.busy)
            return;
        root.busy = true;
        actionProc.command = ["sudo", "-n", root.kbdPath, action];
        actionProc.running = true;
    }

    function publish(on): void {
        const value = on ? "on" : "off";
        if (root.published === value)
            return;
        root.published = value;
        stateFile.setText(value);
    }

    Process {
        id: statusProc
        command: ["sh", "-c", "[ -e /sys/bus/serio/devices/serio0/driver ] && echo on || echo off"]
        stdout: StdioCollector {
            onStreamFinished: {
                root.internalOn = text.trim() === "on";
                root.publish(root.internalOn);
                extProc.running = true;
            }
        }
    }

    Process {
        id: extProc
        command: [root.kbdPath, "external"]
        stdout: StdioCollector {
            onStreamFinished: {
                root.externalPresent = text.trim() === "1";
                if (!root.internalOn && !root.externalPresent && !root.busy)
                    root.runKbd("on");
            }
        }
    }

    Process {
        id: actionProc
        onExited: {
            root.busy = false;
            root.sync();
        }
    }

    // One udev subscription instead of a poll loop: add/remove of any input
    // device is a real event and the only thing that can change the answer.
    Process {
        id: udevProc
        command: ["udevadm", "monitor", "--udev", "--subsystem-match=input"]
        running: true
        stdout: SplitParser {
            onRead: data => {
                if (data.includes(" add ") || data.includes(" remove "))
                    root.sync();
            }
        }
        onExited: {
            if (root.udevRestarts < 3) {
                root.udevRestarts++;
                udevProc.running = true;
            }
        }
    }

    FileView {
        id: stateFile
        path: root.statePath
        blockLoading: false
        printErrors: false
        watchChanges: false
    }

    Component.onCompleted: {
        // create the state file right away so the widget can watch it;
        // sync() corrects the value a moment later
        root.publish(root.internalOn);
        root.sync();
    }

    IpcHandler {
        target: "internalKeyboard"

        function toggle(): string {
            if (!root.internalOn) {
                root.runKbd("on");
                return "on";
            }
            if (!root.externalPresent)
                return "refused: no external keyboard connected";
            root.runKbd("off");
            return "off";
        }

        function on(): string {
            root.runKbd("on");
            return "on";
        }

        function off(): string {
            if (!root.externalPresent)
                return "refused: no external keyboard connected";
            root.runKbd("off");
            return "off";
        }

        function status(): string {
            return root.internalOn ? "on" : "off";
        }
    }
}
