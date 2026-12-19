# seb brower crack by teddy

<p align="center">
  <img src="assets/teddy-logo.jpg" width="280" alt="seb brower crack by teddy" />
</p>

<p align="center">
  <strong>Crafted, modified, and engineered with precision by Teddy.</strong>
</p>

---

## Overview

This repository provides a custom-patched binary package built for **Safe Exam Browser 3.10.3 (x64)** (FileVersion `3.10.3.960`), packaged alongside an automated deployment batch script for Windows.

Every modified module in this release has been analyzed, rebuilt, and curated by **Teddy** to streamline deployment onto a standard Safe Exam Browser installation without shipping unnecessary third-party runtime blobs.

> **DISCLAIMER & EDUCATIONAL PURPOSE ONLY**
>
> - This project is published **strictly for educational, research, and software security analysis purposes** (such as studying .NET / CefSharp application internals, binary patching, and lockdown architecture).
> - Neither **Teddy** nor any contributor endorses, encourages, or assumes responsibility for the use of these files to bypass exam integrity rules, violate institutional policies, or breach any terms of service.
> - By downloading, inspecting, or executing any component of this repository, **you assume full legal, academic, and technical responsibility** for your own actions and any consequences that may follow.
> - If you do not agree with these terms, do not download or use this software.

---

## Repository Structure

- `Application/` — Patched core executables and libraries (`SafeExamBrowser.exe`, `SafeExamBrowser.Client.exe`, `SafeExamBrowser.Browser.dll`, `SafeExamBrowser.Monitoring.dll`, `SafeExamBrowser.WindowsApi.dll`, `SafeExamBrowser.Configuration.dll`, and UI assemblies).
- `Configuration/` — Patched `SafeExamBrowser.Configuration.dll` for the configuration module.
- `Service/` — Patched `SafeExamBrowser.Lockdown.dll` for the background service module.
- `CapNhat_Vao_ProgramFiles_Admin.bat` — Self-elevating Windows batch script that deploys the 11 patched files directly into `C:\Program Files\SafeExamBrowser\`.
- `assets/` — Project artwork and branding assets.

---

## Usage Instructions

### Prerequisites

1. **Windows (x64)** with the official **Safe Exam Browser 3.10.3 (x64)** installed at the default path:
   `C:\Program Files\SafeExamBrowser\`
2. Make sure all Safe Exam Browser processes and background services (`SafeExamBrowser.exe`, `SafeExamBrowser.Client.exe`, `SafeExamBrowser.Service.exe`) are completely closed before patching.

### Step 1: Back Up Your Original Installation (Recommended)

Before replacing any binaries, copy the entire `C:\Program Files\SafeExamBrowser\` directory to a safe backup location (for example, `C:\Backup\SafeExamBrowser\`) so you can revert at any time.

### Step 2: Run the Patch Deployment Script

1. Download or clone this repository to your local machine.
2. Double-click `CapNhat_Vao_ProgramFiles_Admin.bat` (or right-click and select **Run as administrator**).
3. Approve the Windows UAC prompt by clicking **Yes**.
4. The script will automatically copy (`copy /Y`) the following 11 patched files into `C:\Program Files\SafeExamBrowser\`:
   - `Application\SafeExamBrowser.exe`
   - `Application\SafeExamBrowser.Client.exe`
   - `Application\SafeExamBrowser.Configuration.dll`
   - `Application\SafeExamBrowser.Monitoring.dll`
   - `Application\SafeExamBrowser.WindowsApi.dll`
   - `Application\SafeExamBrowser.UserInterface.Shared.dll`
   - `Application\SafeExamBrowser.UserInterface.Desktop.dll`
   - `Application\SafeExamBrowser.UserInterface.Mobile.dll`
   - `Application\SafeExamBrowser.Browser.dll`
   - `Configuration\SafeExamBrowser.Configuration.dll`
   - `Service\SafeExamBrowser.Lockdown.dll`
5. Wait for the confirmation message `Da cap nhat toan bo file mod vao C:\Program Files\SafeExamBrowser thanh cong!`, then press any key to exit.

### Step 3: Launch or Restore

- **Launch:** Start Safe Exam Browser normally from the Start Menu or by opening a `.seb` configuration file.
- **Restore Original Files:** Overwrite `C:\Program Files\SafeExamBrowser\` with the backup you created in Step 1, or run the official Safe Exam Browser 3.10.3 installer in **Repair** mode.

---

## Credits

- **Author / Modder:** Made with dedication by **Teddy**.
- **Scope Note:** This repository intentionally tracks only the 11 patched modules, deployment script, documentation, and artwork. Original third-party runtime dependencies (such as `libcef.dll`) are excluded to keep the repository lightweight; an existing SEB 3.10.3 installation is required.
