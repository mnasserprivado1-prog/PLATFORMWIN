const { app, BrowserWindow, dialog } = require("electron");
const path = require("path");
const fs = require("fs");

function createWindow() {
  const siteIndex = path.join(__dirname, "site", "index.html");

  const win = new BrowserWindow({
    width: 1280,
    height: 850,
    minWidth: 900,
    minHeight: 650,
    title: "Maternal Platform",
    icon: path.join(__dirname, "assets", "icon.png"),
    autoHideMenuBar: true,
    backgroundColor: "#f1f5f9",
    webPreferences: {
      contextIsolation: true,
      nodeIntegration: false,
      sandbox: true
    }
  });

  if (fs.existsSync(siteIndex)) {
    win.loadFile(siteIndex);
  } else {
    dialog.showErrorBox(
      "Maternal Platform",
      "Application files were not found. Please reinstall Maternal Platform."
    );
  }
}

app.whenReady().then(() => {
  createWindow();

  app.on("activate", () => {
    if (BrowserWindow.getAllWindows().length === 0) createWindow();
  });
});

app.on("window-all-closed", () => {
  if (process.platform !== "darwin") app.quit();
});
