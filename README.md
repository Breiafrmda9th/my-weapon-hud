# my-weapon-hud
# FiveM No-Weapon-Wheel & Equip Pop-Up HUD

A lightweight FiveM server resource that hides the weapon wheel only for authorized players, adds Controller D-Pad weapon cycling, and displays an **EQUIPPED / HOLSTERED** pop-up box on screen.

> **⚠️ Important Note:** This is a **FiveM Server Resource**, NOT a Script Hook V (`.asi` / `.dll`) mod. Do not place this inside a GTA V `scripts` folder—it must go inside your FiveM server's `resources` folder.

---

## Features
* **Owner-Only Lock:** Only players listed in `server.lua` get the custom HUD; everyone else keeps the normal GTA V weapon wheel.
* **No Weapon Wheel:** Permanently blocks `Tab` and `LB / L1` from opening the weapon wheel.
* **Controller D-Pad Cycling:** Press **D-Pad Left** or **D-Pad Right** on your controller to cycle through your weapons.
* **Pop-Up Equip Box:** Shows a sleek card in the bottom-right corner with a 3-second countdown bar whenever you equip or holster a gun.

---

## Installation (FiveM Server)

1. **Get Your License ID:**
   * Open your server's **txAdmin** panel or console, find your player profile, and copy your `license:` ID (e.g., `license:a1b2c3d4e5f6...`).
2. **Add Your ID:**
   * Open `server.lua` and replace `PASTE_YOUR_LICENSE_HERE` with your actual `license:` ID.
3. **Upload to Server:**
   * Download this repository as a ZIP, extract it, and rename the folder to `my-weapon-hud`.
   * Upload `my-weapon-hud` into your FiveM server's `resources/` directory.
4. **Enable in `server.cfg`:**
   * Open your `server.cfg` file and add:
     ```cfg
     ensure my-weapon-hud
     ```
5. **Restart Server:**
   * Restart your FiveM server (or run `refresh` and `ensure my-weapon-hud` in your server console).

---

## How to Change the Pop-Up Timer
1. Open `html/index.html`.
2. Find `3s` (line 32) and `3000` (line 37).
3. Change both numbers to match the seconds you want (for example, `5s` and `5000` for 5 seconds).
