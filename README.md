<div align="center">

# //ULTRAWX//
### Ultra Tool for Windows Diagnostics & System Tests

![Platform](https://img.shields.io/badge/Platform-Windows%2010%20%7C%20Windows%2011-0078D6?style=for-the-badge&logo=windows&logoColor=white)
![Language](https://img.shields.io/badge/Built%20With-Batch%20%26%20PowerShell-5391FE?style=for-the-badge)
![License](https://img.shields.io/badge/License-MIT-22C55E?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Active-A855F7?style=for-the-badge)

A lightweight, centered command-line utility for Windows testing, quick diagnostics, and built-in session logging (`ultrawx_log.txt`).

[Features](#-features) • [Quick Start](#-quick-start) • [Logging](#-logging) • [Safety Notice](#️-safety-notice)

</div>

---

## ✨ Features

| Option | Module | Description |
| :---: | :--- | :--- |
| **1** | **Test UAC** | Checks for `prog.exe` in the script directory and requests elevation (`RunAs`) via PowerShell. |
| **2** | **Test Kill Process** | Terminates a specified process by image name (`taskkill /F /IM`). |
| **3** | **Test Sound** | Converts entered text to speech using Windows `System.Speech.Synthesis.SpeechSynthesizer`. |
| **4** | **Test Network Connection** | Sends ICMP ping packets to a target domain or IP and reports reachability. |
| **5** | **Restart Explorer** | Restarts `explorer.exe` to refresh the Windows shell and taskbar. |
| **6** | **Check Junk Files** | Counts files in `%TEMP%` and `C:\Windows\Temp` with an optional cleanup for user temp files. |
| **7** | **Test Blocks** | Inspects registry policy keys commonly modified to block Task Manager, CMD, or Regedit. |
| **8** | **Exit** | Closes the session cleanly and writes a session-end entry to the log file. |

---

## 🚀 Quick Start

1. Download or clone the repository containing `start.bat`.
2. *(Optional)* Place a test executable named `prog.exe` in the same folder if you plan to test **Option 1 (Test UAC)**.
3. Double-click `start.bat` (or run it from Command Prompt).
4. Enter a number from `1` to `8` in the menu prompt and follow the on-screen instructions.

> **Tip:** Some actions—such as terminating protected processes or cleaning system files—may require running `start.bat` **As Administrator**.

---

## 📝 Logging

Every run automatically creates or appends to `ultrawx_log.txt` in the same directory as `start.bat`.

* Records timestamps (`%date% %time%`), selected menu options, command output/errors, and check results.
* Uses clear status tags in console and log output: `[LOG]`, `[SUCCESS]`, `[FAILED]`, `[ALERT]`, `[INFO]`, and `[ERROR]`.

---

## ⚠️ Safety Notice

* **Process Termination (Option 2):** Force-killing critical Windows processes can cause unsaved data loss or a system crash (BSOD). Test with safe processes like `notepad.exe` first.
* **Temporary File Cleanup (Option 6):** Deleting files inside `%TEMP%` is permanent; review running apps before confirming cleanup.
* **Authorized Use Only:** Use this tool only on systems you own or have explicit permission to test.

---

## 📄 License

This project is released under the **MIT License**. See the `LICENSE` file for more details.
