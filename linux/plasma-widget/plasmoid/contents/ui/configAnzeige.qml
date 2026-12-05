import QtQuick
import QtQuick.Layouts
import QtQuick.Controls as QQC
import org.kde.kirigami as K
import org.kde.kcmutils as KCM

KCM.SimpleKCM {
    property alias cfg_panelStatus: field_panelStatus.checked
    property alias cfg_panelTime: field_panelTime.checked
    property alias cfg_panelSpan: field_panelSpan.checked
    property alias cfg_detailTime: field_detailTime.checked
    property alias cfg_detailSpan: field_detailSpan.checked
    property alias cfg_detailNext: field_detailNext.checked
    property alias cfg_detailCalendar: field_detailCalendar.checked
    K.FormLayout {
        Image {
            readonly property color background: K.Theme.backgroundColor
            readonly property bool dark: background.hslLightness < 0.5
            source: dark ? "../images/bbs-logo-dark.png" : "../images/bbs-logo.png"
            sourceSize.width: 480
            Layout.preferredWidth: 200
            Layout.preferredHeight: 55
            fillMode: Image.PreserveAspectFit
            horizontalAlignment: Image.AlignLeft
            Accessible.name: "Logo der BBS Einbeck"
        }
        QQC.Label { text: "Marc Schulz" }

        QQC.CheckBox { id: field_panelStatus; text: "Bezeichnung in der Kontrollleiste" }
        QQC.CheckBox { id: field_panelTime; text: "Restzeit in der Kontrollleiste" }
        QQC.CheckBox { id: field_panelSpan; text: "Uhrzeit von–bis in der Kontrollleiste" }
        QQC.CheckBox { id: field_detailTime; text: "Restzeit im Detailfenster" }
        QQC.CheckBox { id: field_detailSpan; text: "Uhrzeit von–bis in den Details" }
        QQC.CheckBox { id: field_detailNext; text: "Hinweis zum nächsten Abschnitt" }
        QQC.CheckBox { id: field_detailCalendar; text: "Ferienkalender" }
    }
}
