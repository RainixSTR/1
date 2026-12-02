#ifndef AppVersion
  #define AppVersion "1.32.1-modified"
#endif

[Setup]
AppId={{8F9D7A51-6B28-4C5A-9E31-2A6E5C3B1D70}
AppName=MultiFunPlayer Modified
AppVersion={#AppVersion}
AppPublisher=MultiFunPlayer community

DefaultDirName={autopf}\MultiFunPlayer
DefaultGroupName=MultiFunPlayer

OutputDir=installer
OutputBaseFilename=MultiFunPlayer-Setup-{#AppVersion}

SetupIconFile=Assets\icon.ico
UninstallDisplayIcon={app}\MultiFunPlayer.exe

ArchitecturesInstallIn64BitMode=x64
MinVersion=10.0

Compression=lzma2
SolidCompression=yes
WizardStyle=modern

[Files]
Source: "publish\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "vc_redist.x64.exe"; DestDir: "{tmp}"; Flags: deleteafterinstall

[Icons]
Name: "{autoprograms}\MultiFunPlayer"; Filename: "{app}\MultiFunPlayer.exe"
Name: "{autodesktop}\MultiFunPlayer"; Filename: "{app}\MultiFunPlayer.exe"

[Run]
Filename: "{tmp}\vc_redist.x64.exe"; Parameters: "/install /quiet /norestart"; Flags: waituntilterminated
Filename: "{app}\MultiFunPlayer.exe"; Description: "Launch MultiFunPlayer"; Flags: postinstall nowait skipifsilent
