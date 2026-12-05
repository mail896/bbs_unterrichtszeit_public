import QtQuick
import QtQuick.Controls as QQC
import org.kde.kirigami as K
import org.kde.kcmutils as KCM

KCM.SimpleKCM {
    property alias cfg_lesson: field_lesson.text
    property alias cfg_pause: field_pause.text
    property alias cfg_before: field_before.text
    property alias cfg_after: field_after.text
    property alias cfg_weekend: field_weekend.text
    property alias cfg_holiday: field_holiday.text
    K.FormLayout {
        QQC.Label { text: "{nr} steht für die Nummer, {name} für den Namen des freien Tages." ; wrapMode: Text.WordWrap }
        QQC.TextField { id: field_lesson; K.FormData.label: "Unterrichtsstunde"; placeholderText: "{nr}. Stunde" }
        QQC.TextField { id: field_pause; K.FormData.label: "Pause"; placeholderText: "{nr}. Pause" }
        QQC.TextField { id: field_before; K.FormData.label: "Vor Schulbeginn"; placeholderText: "Guten Morgen" }
        QQC.TextField { id: field_after; K.FormData.label: "Nach Schulschluss"; placeholderText: "Feierabend" }
        QQC.TextField { id: field_weekend; K.FormData.label: "Wochenende"; placeholderText: "Wochenende" }
        QQC.TextField { id: field_holiday; K.FormData.label: "Ferien und Feiertage"; placeholderText: "{name}" }
    }
}
