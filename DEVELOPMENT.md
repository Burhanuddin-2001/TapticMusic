# Developing Taptic Music

Just want to install and use the app? Go back to the [README](README.md).

This file is for building the app from source, and for making your own
installer.

## What you need first

- Visual Studio 2026, with the **Windows App SDK** (WinUI 3) workload installed.
- The .NET SDK version listed in `global.json` at the repo root.
- Windows 10 or 11.

## Build and run

1. Clone the repo:
   ```
   git clone https://github.com/YOUR-USERNAME/TapticMusic.git
   ```
2. Open `MusicPlayer.sln` in Visual Studio.
3. Press **F5** to run it, or use **Build > Build Solution**.

## Creating the installer

This makes one `.exe` file. It has .NET and the Windows App SDK inside, so
the user installs nothing else.

1. Install [Inno Setup 6](https://jrsoftware.org/isinfo.php):
   ```
   winget install JRSoftware.InnoSetup
   ```
2. Raise `AppVersion` in `installer/TapticMusic.iss` for each new release.
3. Delete the old `artifacts\app` folder, if there is one.
4. At the repo root, publish the app:
   ```
   dotnet publish MusicPlayer/MusicPlayer.csproj -c Release -r win-x64 -p:Platform=x64 -o artifacts/app
   ```
5. Open `installer/TapticMusic.iss` in Inno Setup. Choose **Build > Compile**.

The result is `artifacts\installer\TapticMusic-Setup-<version>.exe`. Attach
that one file to the GitHub Release.

The file has no paid signature, so Windows can show "Windows protected your
PC". Choose **More info**, then **Run anyway**.

The app keeps its library and settings in `%LOCALAPPDATA%\TapticMusic`.
Uninstalling does not delete that folder.

## Contributing

This project is open-source, and open to real collaboration, not just bug
reports.

- **Found a bug?** Open an issue. Say what you did, what you expected, and
  what happened instead.
- **Have an idea?** Open an issue for it too, even a rough one. New feature
  ideas are welcome.
- **Want to build something yourself?** Fork the repo, make your change, and
  open a pull request. Small fixes and big features are both welcome.
- **Want to go bigger?** This project does not have to stay Windows-only.
  A Linux version, a Mac version, an Android version — any of these would be
  a great direction for someone to take this project in. If that interests
  you, open an issue to start the conversation, or just start building and
  reach out.

Reach out any time — through an issue, a pull request, or a direct message
on Linkedin. This project grows through people who want to shape it, not just
use it.

## Like it?

If this project or its code helped you, please consider giving the repo a
star. It costs nothing and it helps a lot.
