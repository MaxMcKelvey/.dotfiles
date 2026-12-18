# Mac setup

## Required Apps

- Google Chrome
- VS Code

## Install JetBrainsMono Nerd Font

```bash
brew install --cask font-jetbrains-mono-nerd-font
```

## Sleep when the lid is closed

Install and start [noclamshell](https://github.com/pirj/noclamshell) to sleep with the lid closed even when an external display is connected:

```bash
brew install pirj/noclamshell/noclamshell
brew services start pirj/noclamshell/noclamshell
```

## Remap Command-Q in Visual Studio Code

1. In VS Code, press **Shift-Command-P** to open the Command Palette.
2. Run **Preferences: Open Keyboard Shortcuts (JSON)**.
3. Add the following bindings. If the file already has entries, add the objects to the existing array and separate them from other entries with commas. Replace any earlier custom **Command-Q** bindings.

    ```json
    [
        { "key": "cmd+q", "command": "-workbench.action.quit" },
        { "key": "cmd+q", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001bq" }, "when": "terminalFocus" }
    ]
    ```

4. Save the file. With the integrated terminal focused, **Command-Q** sends Escape followed by lowercase `q` (hex `1B 71`), like **Alt-Q** in a Windows VS Code terminal. **Command-Q** no longer quits VS Code; use **Code > Quit Visual Studio Code** instead.

For the default VS Code profile, the file is at `~/Library/Application Support/Code/User/keybindings.json`.

## Make the VS Code interface backgrounds black

1. In VS Code, press **Shift-Command-P** and run **Preferences: Open User Settings (JSON)**.
2. Add the following setting inside the top-level object. If `workbench.colorCustomizations` already exists, add these color entries to that object instead of creating a duplicate. Separate entries with commas.

```json
{
    "terminal.integrated.sendKeybindingsToShell": true,
    "terminal.integrated.allowChords": false,
    "terminal.integrated.defaultProfile.osx": "bash",
    "terminal.integrated.profiles.osx": {
        "bash": {
            "path": "/bin/bash"
        }
    },
    "terminal.integrated.fontFamily": "'JetBrainsMono Nerd Font Mono', Menlo, monospace",

    "workbench.secondarySideBar.defaultVisibility": "visible",
    "workbench.view.alwaysShowHeaderActions": true,
    "workbench.statusBar.visible": false,
    "workbench.activityBar.location": "hidden",
    // "workbench.colorTheme": "Dark Modern",

    "workbench.colorCustomizations": {
        "editor.background": "#000000",
        "terminal.background": "#000000",
        "titleBar.activeBackground": "#000000",
        "titleBar.inactiveBackground": "#000000",
        "editorGroupHeader.tabsBackground": "#000000",
        "editorGroupHeader.noTabsBackground": "#000000",
        "tab.activeBackground": "#000000",
        "tab.inactiveBackground": "#000000",
        "tab.unfocusedActiveBackground": "#000000",
        "tab.unfocusedInactiveBackground": "#000000",
        "sideBar.background": "#000000",
        "sideBarSectionHeader.background": "#000000",
        "activityBar.background": "#000000",
        "panel.background": "#000000",
        "statusBar.background": "#000000",
        "statusBar.noFolderBackground": "#000000",
        "statusBar.debuggingBackground": "#000000",
        "editorGroup.emptyBackground": "#000000",
        "editorWidget.background": "#000000",
        "quickInput.background": "#000000",
        "dropdown.background": "#000000",
        "input.background": "#000000",
        "menu.background": "#000000",
        "notifications.background": "#000000",
        "notificationCenterHeader.background": "#000000"
    },

    "window.titleBarStyle": "custom",

    "git.blame.statusBarItem.enabled": true,
    "git.blame.editorDecoration.enabled": true,

    "update.showReleaseNotes": false,
    "update.mode": "none",

    "diffEditor.ignoreTrimWhitespace": false
}
```

3. Save the file and check that the editor, terminal, tabs, and other interface backgrounds are black.

## Put the Dock on the left

1. Open **Apple menu > System Settings > Desktop & Dock**.
2. Under Dock, set **Position on screen** to **Left**.
3. Set the **Size** slider about 25% of the way from **Small** to **Large**.
4. Turn on **Automatically hide and show the Dock**.
5. To remove the Dock's show/hide animation, open Terminal and run `defaults write com.apple.dock autohide-time-modifier -float 0; killall Dock`.

## Disable the "Disk Not Ejected Properly" warning

Open Terminal and run:

```sh
sudo defaults write /Library/Preferences/SystemConfiguration/com.apple.DiskArbitration.diskarbitrationd.plist DADisableEjectNotification -bool YES && sudo pkill diskarbitrationd
```

Enter your administrator password when prompted, then restart the Mac.

This suppresses the warning, not the risk of data loss. Eject drives before disconnecting them. This undocumented preference may stop working or be reset by macOS updates.

To restore the warning, run the same command with `-bool NO` instead of `-bool YES`, then restart the Mac.

## Disable trackpad Look up

1. Open **Apple menu > System Settings > Trackpad**.
2. Under **Point & Click**, turn off **Look up & data detectors**.

## Make the Terminal background black

1. Open **Terminal > Settings > Profiles** and select your default profile.
2. Under **Text**, click the background color next to **Color & Effects**.
3. Choose **Color Sliders > Grayscale Slider**, set **Brightness** to 0%, and set **Opacity** to 100%.