; Makes one setup .exe. First publish the app to artifacts\app - see DEVELOPMENT.md.

#define AppName "Taptic Music"
; Raise this for each release.
#define AppVersion "1.3.1"

[Setup]
; Never change AppId. Windows uses it to see an update as the same app.
AppId={{6F0B7C0E-5B0B-4C53-9C1E-0A7D3E2B94F1}
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher=Burhanuddin
AppPublisherURL=https://github.com/Burhanuddin-2001/TapticMusic
DefaultDirName={autopf}\{#AppName}
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0.19041
SetupIconFile=..\TapticMusic.ico
UninstallDisplayIcon={app}\MusicPlayer.exe
WizardStyle=modern
Compression=lzma2/max
SolidCompression=yes
OutputDir=..\artifacts\installer
OutputBaseFilename=TapticMusic-Setup-{#AppVersion}

[Tasks]
Name: desktopicon; Description: "{cm:CreateDesktopIcon}"; Flags: unchecked

[Files]
Source: "..\artifacts\app\*"; DestDir: "{app}"; Excludes: "*.pdb"; Flags: recursesubdirs ignoreversion

[Icons]
Name: "{autoprograms}\{#AppName}"; Filename: "{app}\MusicPlayer.exe"
Name: "{autodesktop}\{#AppName}"; Filename: "{app}\MusicPlayer.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\MusicPlayer.exe"; Description: "{cm:LaunchProgram,{#AppName}}"; Flags: nowait postinstall skipifsilent
