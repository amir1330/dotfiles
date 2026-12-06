import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.Pam
import qs.Common
import qs.Modules.Plugins
import qs.Services

PluginComponent {
    id: root

    pluginId: "faceUnlockHowdy"
    pluginService: PluginService

    readonly property bool autoScan: pluginData.autoScan ?? true
    readonly property int delayMs: Math.max(200, pluginData.delayMs ?? 1200)
    readonly property int maxAttempts: Math.max(1, pluginData.maxAttempts ?? 2)
    readonly property string pamDir: Paths.strip(Paths.state) + "/pam"
    readonly property string pamTemplate: Qt.resolvedUrl("howdy-only.pam").toString().replace(/^file:\/\//, "")

    property int attempt: 0
    property bool busy: false

    function scanNow(): void {
        if (!IdleService.isShellLocked) return;
        if (facePam.active) facePam.abort();
        attempt = 0;
        busy = false;
        startAttempt();
    }

    function startAttempt(): void {
        if (!IdleService.isShellLocked || busy || facePam.active) return;
        if (attempt >= maxAttempts) return;
        attempt++;
        busy = true;
        facePam.start();
    }

    function reset(): void {
        lockDelay.stop();
        retryTimer.stop();
        busy = false;
        attempt = 0;
        if (facePam.active) facePam.abort();
    }

    PamContext {
        id: facePam
        config: "howdy-only"
        configDirectory: root.pamDir

        onCompleted: res => {
            root.busy = false;
            if (res === PamResult.Success) {
                if (IdleService.isShellLocked)
                    Quickshell.execDetached(["dms", "ipc", "call", "lock", "unlock"]);
                return;
            }
            if (root.autoScan && IdleService.isShellLocked && root.attempt < root.maxAttempts)
                retryTimer.restart();
        }

        onPamMessage: {
            if (responseRequired)
                respond("");
        }
    }

    Timer {
        id: lockDelay
        interval: root.delayMs
        onTriggered: root.startAttempt()
    }

    Timer {
        id: retryTimer
        interval: 1000
        onTriggered: root.startAttempt()
    }

    Connections {
        target: IdleService
        function onIsShellLockedChanged() {
            if (IdleService.isShellLocked) {
                if (root.autoScan) {
                    root.attempt = 0;
                    lockDelay.restart();
                }
            } else {
                root.reset();
            }
        }
    }

    Connections {
        target: SessionService
        function onSessionResumed() {
            if (root.autoScan && IdleService.isShellLocked)
                root.scanNow();
        }
        function onLidOpened() {
            if (root.autoScan && IdleService.isShellLocked)
                root.scanNow();
        }
    }

    IpcHandler {
        target: "faceUnlockHowdy"

        function scan(): string {
            root.scanNow();
            return "scan";
        }
    }

    function ensurePamFile(): void {
        Quickshell.execDetached(["sh", "-c",
            'mkdir -p "$1" && ([ -s "$1/howdy-only" ] || cp "$2" "$1/howdy-only") && chmod 600 "$1/howdy-only"',
            "sh", root.pamDir, root.pamTemplate]);
    }

    Component.onCompleted: {
        ensurePamFile();
        console.info("FaceUnlockHowdy: ready (autoScan=" + autoScan + ")");
        if (autoScan && IdleService.isShellLocked)
            lockDelay.restart();
    }
}
