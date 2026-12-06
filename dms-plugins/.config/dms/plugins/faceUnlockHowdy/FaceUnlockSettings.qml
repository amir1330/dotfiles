import QtQuick
import qs.Common
import qs.Modules.Plugins

PluginSettings {
    id: root
    pluginId: "faceUnlockHowdy"

    StyledText {
        width: parent.width
        text: "Howdy face unlock"
        font.pixelSize: Theme.fontSizeLarge
        font.weight: Theme.fontWeightMedium
        color: Theme.surfaceText
    }

    StyledText {
        width: parent.width
        text: "When the shell lock screen appears, Howdy scans the camera. A match unlocks the session; if the face is not recognised, the normal password field stays."
        wrapMode: Text.WordWrap
        font.pixelSize: Theme.fontSizeSmall
        color: Theme.surfaceVariantText
    }

    ToggleSetting {
        settingKey: "autoScan"
        label: "Scan automatically"
        description: "Start a face scan whenever the DMS lock screen appears (including after opening the lid)"
        defaultValue: true
    }

    SliderSetting {
        settingKey: "delayMs"
        label: "Scan delay"
        description: "Wait before the first scan so the lock surface can appear"
        defaultValue: 1200
        minimum: 200
        maximum: 5000
        unit: "ms"
        startIcon: "timer"
    }

    SliderSetting {
        settingKey: "maxAttempts"
        label: "Attempts"
        description: "How many times to try before leaving the password field"
        defaultValue: 2
        minimum: 1
        maximum: 5
    }
}
