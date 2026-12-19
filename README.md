# Alt-Robo-Macro [Check Releases to Install or Click Below]
[![Download](https://img.shields.io/github/v/release/spctrl1/Alt-Robo-Macro?label=Download&style=for-the-badge)](https://github.com/spctrl1/Alt-Robo-Macro/releases/latest)

# Alt-Robo-Macro

Macro for running fuzzy alts for RBC (can also be used for boosting).

![Menu Preview](menu.png)

## Requirements

- Windows
- [AutoHotkey v2.0+](https://www.autohotkey.com/) (make sure you download **v2**, not v1.1)

## Setup

1. Go to **Releases** on the right side of this page and download the latest `.zip` file.
2. Right-click the `.zip` file and choose **Extract All**.
3. Open the extracted folder. Keep `RoboAltMacro.ahk` and `ImagePut.ahk` together in the same folder.
4. Double-click `RoboAltMacro.ahk` to open the menu.

## How to Use

<img width="609" height="414" alt="image" src="https://github.com/user-attachments/assets/0945ae39-36ce-480c-a315-6ee0f3878250" /> 

1. **(Optional) Private Server Link:** Paste your private server link and press `Launch` (or the Link hotkey) to open it. Check `Close browser after launch` if you want your browser closed automatically after 8 seconds.
2. **Place your alt:** Move your alt onto your sprinkler in the field. Zoom out and align your camera so you can see as much of the field as possible.
3. **Pick your settings:**
   - **Pattern:** `Default` runs the fixed movement loop. `Randomize` sends random WASD taps that stay centered.
   - **Size:** `Normal` is standard movement. `Large` moves 50% farther per step.
   - **Drift Check (ms):** How often the macro checks if your alt drifted off the sprinkler. Default is `3000`.
   - **Adaptive interval:** Checks more frequently right after a drift, then relaxes back to your set time.
4. **Controls:**
   - **Start (default `F2`):** Starts the macro.
   - **Pause (default `F3`):** Pauses the macro so you can reposition your alt. Press it again to resume.
   - **Stop (default `F4`):** Stops the macro and closes the program.
   - Click any hotkey box in the menu to change the key. All settings save automatically to `settings.ini`.

## Recommended Settings

- **Normal size:** `2000-5000 ms` drift check.
- **Large size:** `2000-4000 ms` drift check. Using Large may cause your alt to drift out of view of the sprinkler.
- **High haste:** If you have multiple haste producers, use a lower drift check time or turn on `Adaptive interval`.

## Troubleshooting

- **Script will not open / syntax error:** You have AutoHotkey v1 installed. Install AutoHotkey v2.
- **Browser does not close automatically:** Open `RoboAltMacro.ahk` in Notepad, find the `OpenServerLink` section, and add your browser's `.exe` name to the list (`chrome.exe`, `msedge.exe`, `firefox.exe`, `brave.exe`).
- **Drift correction does not trigger:** Make sure Roblox is the active window and your sprinkler is visible on screen.


