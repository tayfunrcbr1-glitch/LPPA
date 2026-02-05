# Windows EXE Build Instructions - Kumas Stok Takip

## Prerequisites

Before building, ensure you have the following installed on your Windows computer:

1. **Node.js** (v18 or later) - Download from https://nodejs.org/
2. **Git** (optional but recommended) - Download from https://git-scm.com/

## Step-by-Step Build Guide

### Step 1: Download and Extract the Project

1. Download the project ZIP from v0.ai (click the three dots → "Download ZIP")
2. Extract the ZIP to a folder, e.g., `C:\Projects\kumas-stok-takip`

### Step 2: Open Command Prompt

1. Press `Win + R`, type `cmd`, and press Enter
2. Navigate to your project folder:
   ```cmd
   cd C:\Projects\kumas-stok-takip
   ```

### Step 3: Install Dependencies

Run the following command to install all required packages:

```cmd
npm install
```

This may take a few minutes. Wait until it completes.

### Step 4: Create the Application Icon

1. Create a folder called `build-resources` in your project directory
2. Place your application icon as `icon.ico` (256x256 pixels recommended)
3. If you don't have an icon, you can use any .ico file or create one at https://convertico.com/

```cmd
mkdir build-resources
```

Then copy your icon.ico file to the `build-resources` folder.

### Step 5: Build the Application

#### Option A: Build Installer (.exe with setup wizard)

```cmd
npm run electron:build
```

This creates:
- `dist-electron\Kumas Stok Takip-1.0.0-x64.exe` - Installer with setup wizard

#### Option B: Build Portable Version (no installation required)

```cmd
npm run electron:build:portable
```

This creates:
- `dist-electron\Kumas Stok Takip-Portable-1.0.0.exe` - Single portable executable

### Step 6: Locate Your EXE

After build completes, find your executable in:
```
[project-folder]\dist-electron\
```

## Troubleshooting Common Issues

### Issue: "npm is not recognized"
**Solution:** Reinstall Node.js and make sure to check "Add to PATH" during installation.

### Issue: Build fails with "electron-builder" error
**Solution:** Run these commands:
```cmd
npm cache clean --force
rm -rf node_modules
npm install
```

### Issue: Windows Defender blocks the EXE
**Solution:** 
1. This is normal for unsigned executables
2. Click "More info" → "Run anyway"
3. To permanently fix, you can:
   - Add the exe to Windows Defender exclusions
   - Sign the application with a code signing certificate (costs money)

### Issue: "ENOENT: no such file or directory, open 'build-resources/icon.ico'"
**Solution:** Create the `build-resources` folder and add an `icon.ico` file. You can use any 256x256 .ico file.

### Issue: Application shows blank screen
**Solution:** The Next.js server needs time to start. Wait a few seconds. If it persists:
1. Check if port 3847 is available
2. Try restarting the application

## Distribution Checklist

Before sharing the .exe with others:

- [ ] Test the .exe on a clean Windows machine (or VM)
- [ ] Verify the application opens and all features work
- [ ] Test data backup and restore functionality
- [ ] Verify the application works without internet
- [ ] Include any additional instructions for end users

## Post-Installation Notes

1. **Data Storage**: All data is stored locally in the browser's IndexedDB
2. **Backups**: Regularly use the "Yedekleme" (Backup) feature to export your data
3. **Moving to Another PC**: Export your data, install the app on the new PC, then import
4. **Updates**: To update, simply install the new version over the old one

## Technical Details

- **Framework**: Next.js 16 with Electron 31
- **Database**: IndexedDB (local browser storage)
- **Build Tool**: electron-builder
- **Target**: Windows 10/11 x64

## File Structure After Build

```
dist-electron/
├── Kumas Stok Takip-1.0.0-x64.exe     # Installer version
├── Kumas Stok Takip-Portable-1.0.0.exe # Portable version
├── win-unpacked/                       # Unpacked application files
└── builder-effective-config.yaml       # Build configuration
```

## Support

If you encounter any issues not covered here:
1. Make sure all prerequisites are installed correctly
2. Try building on a fresh copy of the project
3. Check that your antivirus isn't blocking the build process
