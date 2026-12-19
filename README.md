# Torlink, made easy

Torlink is a free app that searches for torrents and downloads them for you. This page gets it running on your laptop with a couple of clicks. You don't need to type anything.

## Step 1: download this

Click the green **Code** button near the top of this page, then **Download ZIP**. Open the ZIP and drag the folder out onto your Desktop.

## Step 2: run the installer

**Windows:** double-click **Install-Windows.bat**.
If a blue "Windows protected your PC" box appears, click **More info**, then **Run anyway**. That box shows for any file that isn't from a big company.

**Mac:** double-click **Install-Mac.command**.
If a Mac message says it can't be opened, right-click the file, choose **Open**, then **Open** again.

**Linux:** open a terminal in the folder and run `./install-linux.sh`.

The installer sets up what Torlink needs and puts a **Torlink** icon on your Desktop. Then Torlink opens by itself.

Prefer to do it by hand, or the installer didn't work? Follow the [manual step-by-step guide](MANUAL-INSTALL.md).

## Step 3: use it

Next time, double-click the **Torlink** icon on your Desktop.

| Do this | To get this |
| --- | --- |
| Type a name, press **Enter** | Search |
| Arrow keys **Up/Down** | Move through results |
| **d** | Download the highlighted result |
| **?** | Show every key |
| **q** or **Ctrl+C** | Quit |

Downloads go to your normal Downloads folder. Press **o** inside Torlink to change that.

## If something goes wrong

- **Black window closes straight away:** check your internet is on and double-click the icon again.
- **Installer didn't work:** use the [manual guide](MANUAL-INSTALL.md).
- **Installer says it couldn't install Node.js:** a website opens. Click the big green button, install it, then run the installer again.
- Still stuck? Send a photo of the screen to whoever sent you this.

## Good to know

- Torlink is a tool, not a library of content. Only download things you have the right to download. Laws differ by country.
- Torlink keeps sharing finished downloads ("seeding") so others can get them. You can pause that in the Seeding tab.
- Torlink itself is made by [baairon](https://github.com/baairon/torlink). This repo only adds the easy installers.
