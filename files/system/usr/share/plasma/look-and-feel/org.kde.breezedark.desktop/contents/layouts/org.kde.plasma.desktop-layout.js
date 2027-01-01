// Vela OS default layout: thin top bar + floating centered dock

var topBar = new Panel
topBar.location = "top"
topBar.height = Math.round(gridUnit * 1.6)
topBar.floating = false
topBar.addWidget("org.kde.plasma.kickoff")
topBar.addWidget("org.kde.plasma.appmenu")
topBar.addWidget("org.kde.plasma.panelspacer")
topBar.addWidget("org.kde.plasma.systemtray")
topBar.addWidget("org.kde.plasma.digitalclock")

var dock = new Panel
dock.location = "bottom"
dock.height = Math.round(gridUnit * 3.2)
dock.floating = true
dock.lengthMode = "fit"
dock.alignment = "center"
dock.hiding = "dodgewindows"

var tasks = dock.addWidget("org.kde.plasma.icontasks")
tasks.currentConfigGroup = ["General"]
tasks.writeConfig("launchers", [
  "applications:org.mozilla.firefox.desktop",
  "applications:org.kde.dolphin.desktop",
  "applications:org.kde.konsole.desktop",
  "applications:org.kde.discover.desktop",
  "applications:systemsettings.desktop"
])
