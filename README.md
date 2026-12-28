<div align="center">

# 🎮 Game Boy Shader for Batocera

![Batocera v44](https://img.shields.io/badge/Batocera-v44-17698f?style=flat-square)
![Gambatte Core](https://img.shields.io/badge/Core-Gambatte-596b2f?style=flat-square)
![OpenGL and GLSL](https://img.shields.io/badge/OpenGL-GLSL-35546b?style=flat-square&logo=opengl&logoColor=white)

---

[![Download Windows installer](https://img.shields.io/badge/Windows-Download%20installer-1666ae?style=for-the-badge)](./Instalador-GB-CorujaGames.exe?raw=true)
[![Download manual installation package](https://img.shields.io/badge/Batocera-Manual%20installation-48652f?style=for-the-badge&logo=linux&logoColor=white)](./GB-Batocera-CorujaGames.zip?raw=true)

---

[![Português Brasil](https://img.shields.io/badge/Idioma-Portugu%C3%AAs%20BR-009739?style=for-the-badge&logo=googletranslate&logoColor=white)](./README.pt-BR.md)

---

</div>

The **gb-corujagames** shader was built from scratch for Game Boy games running on Batocera on the Raspberry Pi. It recreates the handheld's original look as realistically as possible. Hundreds of color tests were carried out against the original hardware to achieve this version. The dynamic border. I hope you enjoy it!

---

**NEW!** <br>
**Dynamic Borders** <br>
Real-time gameplay images with subtle transparency are displayed in place of the yellow border surrounding the game.

---

**Original Game Boy / Screenshot in Batocera's RetroArch** <br>
(Brightness will depend on the TV or display being used)

<img width="550" height="243" alt="Shader" src="https://github.com/user-attachments/assets/6d5cfe89-4380-4c24-8e4d-c22457572c99" />

---


> **First-time installation?** If you use Windows, [download the installer](./Instalador-GB-CorujaGames.exe?raw=true), extract the ZIP file, and follow the [Windows installation guide](#windows). The program already includes the shader. You can do everything using the buttons without opening the terminal.

---

## 🧭 Table of Contents

[Downloads](#downloads) · [Requirements](#requisitos) · [Windows Installation](#windows) · [Manual Installation](#manual) · [Restore](#restaurar)

---

<a id="downloads"></a>

## 📦 How to Install

Choose **one method**. Both install the same version of the shader and set **GB Colorization → Off** in Gambatte.

| Method | Download | What You Will Need |
|---|---|---|
| 🖱️ Graphical installer | [Instalador-GB-CorujaGames.exe](./Instalador-GB-CorujaGames.exe?raw=true) | 64-bit Windows 10 or 11 and access to the shared folder |
| ⌨️ Manual installation | [GB-CorujaGames.zip](./GB-CorujaGames.zip?raw=true) | The shader folder and a command in the Batocera terminal |

If you downloaded the entire repository using the **Code → Download ZIP** button, extract the repository archive first. Then extract the ZIP file for your chosen method.

---

<a id="requisitos"></a>

## 📋 Before You Begin

- [ ] Close the game and leave Batocera at the main menu.
- [ ] Make sure **Game Boy** games use the **Gambatte** core and **OpenGL** video driver.
- [ ] To install over the network, connect both devices to the same trusted network and verify access to the `SHARE` folder.
- [ ] If you have already customized the `gb-corujagames` files, save a backup copy before updating.

The shader was designed to run on **Batocera v44** with a Raspberry Pi 3.

---

<a id="windows"></a>

## 🖱️ Method 1 · Windows Installer

### 1. Open the Installer

Click and run the [installer](./Instalador-GB-CorujaGames.exe?raw=true).

### 2. Select the Batocera Folder

| Option | What to Select |
|---|---|
| Network name | Keep `BATOCERA` if that is the name displayed on the network. |
| IP address | Replace it with the IP address displayed in Batocera's network settings. Example format — `192.168.1.50`. |
| Choose folder | Select the `SHARE` folder containing `system` and `roms`. If you are already inside `system`, go back one level. |

### 3. Install and Restart

1. Click **Install shader**.
2. Review the message and confirm the installation.
3. Wait for the **Shader installed successfully!** message before closing the program.
4. Restart Batocera from the menu and launch any Game Boy game.

---

<a id="manual"></a>

## ⌨️ Method 2 · Manual Installation

### 1. Copy the Entire Folder

Extract the [GB-CorujaGames.zip](./GB-CorujaGames.zip?raw=true) archive. Copy the entire **`gb-corujagames`** folder to the corresponding destination.

| Where You Are | Destination |
|---|---|
| Windows File Explorer | `\\BATOCERA\share\system\` |
| Batocera file manager | `/userdata/system/` |

Once finished, make sure the script is located at `/userdata/system/gb-corujagames/install.sh`. The folder name should appear only once in the path.

### 2. Access the Terminal

If you are already in the Batocera terminal, proceed to step 3. To connect using Windows PowerShell, run the command below with **your device's IP address**. SSH access must be available.

```powershell
ssh root@192.168.1.50
```

Use the password configured on your Batocera system. It is normal for password characters not to appear as you type.

### 3. Run the Script on Batocera

```sh
sh /userdata/system/gb-corujagames/install.sh
```

Wait for the **Shader installed successfully!** message and restart Batocera from the menu.

---

<a id="restaurar"></a>

## ↩️ Restore the Previous Configuration

**Using Windows** — Open the installer and click **Restore configuration**.

**Using the Batocera terminal** — Run the command below if the manual installation folder is located in `/userdata/system/`.

```sh
sh /userdata/system/gb-corujagames/install.sh restore
```

---

> Restoring the configuration restores the Game Boy settings changed by the installer. The shader remains available in the menu. The backup is removed after restoration and does not include copies of the shader files.

