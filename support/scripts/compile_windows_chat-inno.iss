; Installer for the unofficial chat-enabled Windows build.
; Compile with /DPayloadDir=<folder containing the release bundle and logo.ico>
; and /DResultDir=<folder for the setup executable>.

#ifndef PayloadDir
  #error PayloadDir must be defined
#endif
#ifndef ResultDir
  #error ResultDir must be defined
#endif

#define MyAppName "LocalSend Chat"
#define MyAppVersion "1.18.2.64"
#define MyAppExeName "localsend_app.exe"

[Setup]
; Keep this identity separate from the official LocalSend installer.
AppId={{01A2B15F-C26D-703D-8F90-1373FDCCFDC4}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher=obaolajide (unofficial build)
AppComments=Chat-enabled LocalSend fork
DefaultDirName={localappdata}\Programs\{#MyAppName}
DefaultGroupName={#MyAppName}
DisableWelcomePage=yes
DisableDirPage=yes
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
OutputDir={#ResultDir}
OutputBaseFilename=LocalSend-Chat-Setup-Windows-x64-v2
SetupIconFile={#PayloadDir}\logo.ico
UninstallDisplayIcon={app}\{#MyAppExeName}
Compression=lzma
SolidCompression=yes
WizardStyle=modern

[Files]
Source: "{#PayloadDir}\{#MyAppExeName}"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#PayloadDir}\*.dll"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#PayloadDir}\data\*"; DestDir: "{app}\data"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "{#PayloadDir}\README.txt"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "Launch {#MyAppName}"; Flags: nowait postinstall skipifsilent
