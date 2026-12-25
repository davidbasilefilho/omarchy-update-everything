import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui

BarWidget {
  id: root
  moduleName: "davidbasilefilho.update-everything"

  readonly property var updateService: bar && bar.shell ? bar.shell.firstPartyServiceFor("omarchy.system-update") : null
  readonly property bool updateAvailable: !!(updateService && updateService.updateAvailable)
  readonly property string screen: decodeURIComponent(String(Qt.resolvedUrl("system/screen")).replace("file://", ""))

  function runUpdate() {
    if (root.bar)
      root.bar.run("omarchy-launch-floating-terminal-with-presentation '" + root.screen + "'");
  }

  visible: updateAvailable
  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  Commons.Translations {
    id: strings
    directory: Qt.resolvedUrl("system/i18n")
  }

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: "\uf021"
    slotSize: Style.bar.statusSlot
    tooltipText: strings.t("bar.tooltip")
    onPressed: root.runUpdate()
  }
}
