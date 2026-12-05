import QtQuick
import QtQuick.Controls as QQC
import QtQuick.Layouts
import org.kde.kirigami as K

ColumnLayout {
    id: choice
    required property string sectionName
    property bool useCustom: false
    property bool followSystemFamily: false
    property font chosen: K.Theme.defaultFont
    readonly property font activeFont: useCustom ? chosen : K.Theme.defaultFont
    readonly property bool systemFamily: !useCustom || followSystemFamily
    readonly property var families: ["KDE-Standardschrift"].concat(Qt.fontFamilies())

    function edit(changes, system) {
        const f = {
            family: system ? K.Theme.defaultFont.family : activeFont.family,
            pointSize: activeFont.pointSize,
            weight: activeFont.weight,
            italic: activeFont.italic
        }
        Object.assign(f, changes)
        chosen = Qt.font(f)
        followSystemFamily = system
        useCustom = true
    }

    K.Heading { level: 3; text: choice.sectionName }
    RowLayout {
        QQC.Label { text: "Schriftart" }
        QQC.ComboBox {
            Layout.preferredWidth: K.Units.gridUnit * 13
            model: choice.families
            currentIndex: choice.systemFamily ? 0 : model.indexOf(choice.activeFont.family)
            onActivated: index => choice.edit({family: index ? model[index] : K.Theme.defaultFont.family}, index === 0)
        }
    }
    RowLayout {
        QQC.Label { text: "Größe (pt)" }
        QQC.SpinBox {
            from: 6
            to: 96
            editable: true
            value: Math.round(choice.activeFont.pointSize)
            onValueModified: choice.edit({pointSize: value}, choice.systemFamily)
        }
        QQC.CheckBox {
            text: "Fett"
            checked: choice.activeFont.bold
            onClicked: choice.edit({weight: checked ? Font.Bold : Font.Normal}, choice.systemFamily)
        }
        QQC.CheckBox {
            text: "Kursiv"
            checked: choice.activeFont.italic
            onClicked: choice.edit({italic: checked}, choice.systemFamily)
        }
    }
    QQC.Label {
        text: "3. Stunde · 12:45"
        font.family: choice.systemFamily ? K.Theme.defaultFont.family : choice.activeFont.family
        font.pointSize: choice.activeFont.pointSize
        font.weight: choice.activeFont.weight
        font.italic: choice.activeFont.italic
    }
    QQC.Button {
        text: "Auf KDE-Standard zurücksetzen"
        enabled: choice.useCustom
        onClicked: choice.useCustom = false
    }
}
