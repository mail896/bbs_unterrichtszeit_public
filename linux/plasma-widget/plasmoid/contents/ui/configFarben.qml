import QtQuick
import QtQuick.Controls as QQC
import org.kde.kirigami as K
import org.kde.kcmutils as KCM
import org.kde.kquickcontrols as KQuick

KCM.SimpleKCM {
    property alias cfg_customColors: useColors.checked
    property alias cfg_lessonColor: lessonColorButton.color
    property alias cfg_pauseColor: pauseColorButton.color
    property alias cfg_beforeColor: beforeColorButton.color
    property alias cfg_afterColor: afterColorButton.color
    property alias cfg_offColor: offColorButton.color
    K.FormLayout {
        QQC.CheckBox { id: useColors; text: "Eigene Statusfarben verwenden" }
        KQuick.ColorButton { id: lessonColorButton; enabled: useColors.checked; K.FormData.label: "Unterricht" }
        KQuick.ColorButton { id: pauseColorButton; enabled: useColors.checked; K.FormData.label: "Pause" }
        KQuick.ColorButton { id: beforeColorButton; enabled: useColors.checked; K.FormData.label: "Vor Schulbeginn" }
        KQuick.ColorButton { id: afterColorButton; enabled: useColors.checked; K.FormData.label: "Feierabend" }
        KQuick.ColorButton { id: offColorButton; enabled: useColors.checked; K.FormData.label: "Wochenende, Ferien und Feiertage" }
    }
}
