import QtQuick
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.plasma.components as PC
import org.kde.plasma.plasma5support as P5
import org.kde.kirigami as K

PlasmoidItem {
    id: root
    property var schoolState: ({status: "Unterrichtszeit …"})
    property int nowSec: Math.floor(Date.now()/1000)
    readonly property int remainingSeconds: Math.max(0, (schoolState.deadline || 0) - nowSec)
    readonly property string countdown: (remainingSeconds >= 3600 ? Math.floor(remainingSeconds/3600) + ":" : "") + (remainingSeconds >= 3600 ? String(Math.floor(remainingSeconds/60)%60).padStart(2,"0") : Math.floor(remainingSeconds/60)) + ":" + String(remainingSeconds%60).padStart(2,"0")
    readonly property string command: "/usr/bin/python3 " + "'" + decodeURIComponent(Qt.resolvedUrl("../code/status.py").toString().slice(7)).replace(/'/g, "'\\''") + "'"
    readonly property var settings: Plasmoid.configuration
    readonly property color statusColor: {
        const name = schoolState.status || ""
        if (settings.customColors) {
            if (schoolState.isOff) return settings.offColor
            if (name.endsWith(". Pause")) return settings.pauseColor
            if (name.endsWith(". Stunde")) return settings.lessonColor
            if (name === "Guten Morgen") return settings.beforeColor
            if (name === "Feierabend") return settings.afterColor
        }
        return K.Theme.textColor
    }
    readonly property font panelTypeface: resolvedFont(settings.panelFont, settings.panelSystemFamily)
    readonly property font detailTypeface: resolvedFont(settings.detailFont, settings.detailSystemFamily)
    function resolvedFont(saved, systemFamily) {
        if (!systemFamily) return saved
        return Qt.font({family: K.Theme.defaultFont.family, pointSize: saved.pointSize,
                        weight: saved.weight, italic: saved.italic})
    }
    function titleFor(name) {
        if (!name) return ""
        const match = /^(\d+)\. (Stunde|Pause)$/.exec(name)
        if (match) {
            const template = match[2] === "Pause" ? settings.pause : settings.lesson
            return (template || name).split("{nr}").join(match[1])
        }
        if (name === "Guten Morgen") return settings.before || name
        if (name === "Feierabend") return settings.after || name
        if (name === "Wochenende") return settings.weekend || name
        if (schoolState.isOff) return (settings.holiday || name).split("{name}").join(name)
        return name
    }
    readonly property string titleText: titleFor(schoolState.status)
    readonly property string nextText: (schoolState.note || "").replace(/^Danach: (\d+\. (?:Stunde|Pause))/, (_, name) => "Danach: " + titleFor(name))
    readonly property string panelText: [settings.panelStatus ? titleText : "", settings.panelSpan ? schoolState.span : "", settings.panelTime && schoolState.deadline ? countdown : ""].filter(Boolean).join(" · ")
    function refresh() { if (source.connectedSources.length === 0) source.connectSource(command) }
    preferredRepresentation: compactRepresentation
    toolTipMainText: titleText
    toolTipSubText: [settings.detailSpan && schoolState.span, settings.detailNext && nextText, settings.detailCalendar && schoolState.calendar].filter(Boolean).join("\n")
    P5.DataSource {
        id: source
        engine: "executable"
        onNewData: (name, data) => {
            disconnectSource(name)
            try { root.schoolState = JSON.parse(data.stdout) }
            catch (e) { root.schoolState = {status:"Unterrichtszeit nicht verfügbar",note:"Bitte die lokale BBS-Unterrichtszeit-Installation prüfen."} }
        }
        Component.onCompleted: root.refresh()
    }
    Timer {
        interval: 500; running: true; repeat: true
        onTriggered: {
            const t = Math.floor(Date.now()/1000)
            const prev = root.nowSec
            root.nowSec = t
            if (Math.floor(t/60) !== Math.floor(prev/60) || (root.schoolState.deadline && prev < root.schoolState.deadline && t >= root.schoolState.deadline)) root.refresh()
        }
    }
    compactRepresentation: MouseArea {
        implicitWidth: line.implicitWidth + K.Units.largeSpacing * 2
        implicitHeight: line.implicitHeight
        Layout.minimumWidth: implicitWidth
        onClicked: root.expanded = !root.expanded
        PC.Label { id: line; color: root.statusColor; anchors.centerIn: parent; textFormat: Text.PlainText; text: root.panelText || "◷"; font.features: ({"tnum":1}); Binding on font { when: root.settings.customPanelFont; value: root.panelTypeface } }
    }
    fullRepresentation: ColumnLayout {
        Layout.preferredWidth: K.Units.gridUnit * 21
        Layout.preferredHeight: implicitHeight + K.Units.largeSpacing
        spacing: K.Units.smallSpacing
        PC.Label { Binding on font { when: root.settings.customDetailFont; value: root.detailTypeface }
            Layout.margins: K.Units.smallSpacing; text: "BBS Einbeck · Unterrichtszeit" }
        K.Heading { Binding on font { when: root.settings.customDetailFont; value: root.detailTypeface }
            Layout.leftMargin: K.Units.smallSpacing; color: root.statusColor; text: root.titleText; textFormat: Text.PlainText }
        PC.Label { Binding on font { when: root.settings.customDetailFont; value: root.detailTypeface }
            Layout.leftMargin: K.Units.smallSpacing; visible: text.length > 0; text: [root.settings.detailSpan && root.schoolState.span ? root.schoolState.span + " Uhr" : "", root.settings.detailTime && root.schoolState.deadline ? "Restzeit: " + root.countdown : ""].filter(Boolean).join("\n") }
        Repeater {
            model: [root.settings.detailNext && root.nextText, root.settings.detailCalendar && root.schoolState.calendar].filter(Boolean)
            PC.Label { Binding on font { when: root.settings.customDetailFont; value: root.detailTypeface }
            required property string modelData; Layout.fillWidth: true; Layout.margins: K.Units.smallSpacing; wrapMode: Text.WordWrap; textFormat: Text.PlainText; text: modelData }
        }
    }
}
