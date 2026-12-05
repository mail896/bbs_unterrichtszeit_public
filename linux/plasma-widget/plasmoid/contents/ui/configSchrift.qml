import QtQuick
import QtQuick.Layouts
import org.kde.kcmutils as KCM
import org.kde.kirigami as K

KCM.SimpleKCM {
    property alias cfg_customPanelFont: panel.useCustom
    property alias cfg_panelSystemFamily: panel.followSystemFamily
    property alias cfg_panelFont: panel.chosen
    property alias cfg_customDetailFont: detail.useCustom
    property alias cfg_detailSystemFamily: detail.followSystemFamily
    property alias cfg_detailFont: detail.chosen

    ColumnLayout {
        spacing: K.Units.largeSpacing
        FontChoice { id: panel; sectionName: "Kontrollleiste" }
        FontChoice { id: detail; sectionName: "Detailfenster" }
    }
}
