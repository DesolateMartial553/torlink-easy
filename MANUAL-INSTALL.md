# Manual install, step by step

Use this if the one-click installer didn't work, or you'd rather do it yourself. It takes about 5 minutes and you only do it once.

Torlink needs one other program called **Node.js**. Steps 1 to 3 install it, and step 4 runs Torlink.

## Step 1: Download Node.js

1. Open your web browser and go to **https://nodejs.org**
2. Click the big green button marked **LTS**. A file downloads.
3. Open the downloaded file (it's in your Downloads folder).

## Step 2: Install Node.js

- **Windows:** click **Next** on every screen, tick **I accept** when asked, then click **Install**. If Windows asks "Do you want to allow this app to make changes?", click **Yes**. Click **Finish** at the end.
- **Mac:** click **Continue** on every screen, then **Install**. Type your Mac password if it asks. Click **Close** at the end.
- **Linux:** open your software manager and install `nodejs` and `npm`. It must be version 22 or newer. If yours is older, use the download from nodejs.org instead.

## Step 3: Check it worked

1. Open a terminal. That's a window where you type commands.
   - **Windows:** press the **Windows key**, type `cmd`, press **Enter**. A black window opens.
   - **Mac:** press **Command + Space**, type `Terminal`, press **Enter**.
2. Type this exactly, then press **Enter**:

   ```
   node -v
   ```
3. You should see something like `v24.1.0`. **The number after the "v" must be 22 or higher.**
   - If it says "not recognized" or "command not found": close the window, open a new one, and try again. This fixes it most of the time.
   - If the number is below 22: go back to Step 1 and install again.

## Step 4: Run Torlink

In the same window, type this and press **Enter**:

```
npx torlnk
```

The first time, it may ask `Ok to proceed? (y)`. Type **y** and press **Enter**. It then downloads Torlink, which takes under a minute, and a search bar appears.

## Step 5: Use it

| Do this | To get this |
| --- | --- |
| Type a name, press **Enter** | Search |
| **Up/Down** arrows | Move through the results |
| **d** | Download the highlighted result |
| **Space**, then **d** | Mark several results and download them together |
| **o** | Change where downloads are saved |
| **?** | Show every key |
| **q** or **Ctrl + C** | Quit |

Downloads go into your normal Downloads folder.

## Opening it next time

Do Step 3's "open a terminal", type `npx torlnk`, press **Enter**. That's all.

## Optional: a Desktop icon

- **Windows:**
  1. Right-click an empty bit of the Desktop, choose **New → Shortcut**.
  2. For the location, paste: `cmd /k npx torlnk`
  3. Click **Next**, name it `Torlink`, click **Finish**.
- **Mac:**
  1. Open the **TextEdit** app, choose **Format → Make Plain Text**.
  2. Type: `npx torlnk`
  3. Save it to the Desktop as `Torlink.command`. If it asks, don't add `.txt`.
  4. Open Terminal, type `chmod +x ` (with a space after it), drag the file onto the window, press **Enter**.

## If something goes wrong

- **Windows says "running scripts is disabled" (red text):** you opened PowerShell. Close it, and use **Command Prompt** instead (press the Windows key, type `cmd`, press Enter).
- **"npx is not recognized" / "command not found":** Node isn't installed properly. Close the window, open a new one and try again. If it still fails, restart the laptop, or redo Steps 1 to 2.
- **Weird boxes or squares instead of lines:** use **Windows Terminal** (search for it in the Start menu) rather than the old black window.
- **It starts but nothing finds results:** check your internet. If a source is down, Torlink tells you and uses the others.
- Still stuck? Send a photo of the screen to whoever sent you this.
