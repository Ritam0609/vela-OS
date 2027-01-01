// Vela OS: minimal top bar + rounded floating dock with Launchpad app grid

var topBar = new Panel
topBar.location = "top"
topBar.height = Math.round(gridUnit * 1.5)
topBar.floating = true
topBar.addWidget("org.kde.plasma.appmenu")
topBar.addWidget("org.kde.plasma.panelspacer")
topBar.addWidget("org.kde.plasma.digitalclock")
topBar.addWidget("org.kde.plasma.panelspacer")
topBar.addWidget("org.kde.plasma.systemtray")

var dock = new Panel
dock.location = "bottom"
dock.height = Math.round(gridUnit * 3.0)
dock.floating = true
dock.lengthMode = "fit"
dock.alignment = "center"
dock.hiding = "dodgewindows"

// Full-screen App Menu / Launchpad button (click to open app grid)
dock.addWidget("org.kde.plasma.kickerdash")

var tasks = dock.addWidget("org.kde.plasma.icontasks")
tasks.currentConfigGroup = ["General"]
tasks.writeConfig("launchers", [
  "applications:org.mozilla.firefox.desktop",
  "applications:org.kde.dolphin.desktop",
  "applications:org.kde.konsole.desktop",
  "applications:org.kde.kate.desktop",
  "applications:org.kde.kcalc.desktop",
  "applications:org.kde.discover.desktop",
  "applications:systemsettings.desktop"
])
