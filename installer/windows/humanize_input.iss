; Inno Setup script for the humanize_input Windows app (x64, per-user install).
; Build: see installer/windows/README.md. Override defines with /DAppVersion=... /DPublishDir=...
#ifndef AppVersion
  #define AppVersion "1.1.5"
#endif
#ifndef PublishDir
  #define PublishDir "..\..\dist\publish-win-x64"
#endif
#define AppName "humanize_input"
#define AppExe "HumanizeInput.App.exe"

[Setup]
AppId={{37269681-1144-491F-A236-A029CEB35274}
AppName={#AppName}
AppVersion={#AppVersion}
AppVerName={#AppName} {#AppVersion}
AppPublisher=Eric Zhao
AppPublisherURL=https://github.com/Eric-1029/humanize_input
AppSupportURL=https://github.com/Eric-1029/humanize_input/issues
AppUpdatesURL=https://github.com/Eric-1029/humanize_input/releases
VersionInfoVersion={#AppVersion}.0
; Per-user install: settings.ini lives next to the exe, so the folder must be user-writable.
; Do not allow an all-users (Program Files) install for the same reason.
PrivilegesRequired=lowest
DefaultDirName={autopf}\{#AppName}
DefaultGroupName={#AppName}
DisableProgramGroupPage=yes
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0
LicenseFile=..\..\LICENSE
SetupIconFile=..\..\humanized_input_logo.ico
UninstallDisplayIcon={app}\{#AppExe}
UninstallDisplayName={#AppName} {#AppVersion}
OutputDir=..\..\dist
OutputBaseFilename=humanize_input-v{#AppVersion}-win-x64-setup
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
CloseApplications=yes

[Languages]
Name: "en"; MessagesFile: "compiler:Default.isl"
; Unofficial translation from jrsoftware/issrc (Files/Languages/Unofficial), tag is-6_7_4.
Name: "zh"; MessagesFile: "ChineseSimplified.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "{#PublishDir}\*"; DestDir: "{app}"; Excludes: "*.pdb"; Flags: ignoreversion
Source: "..\..\LICENSE"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\..\NOTICE"; DestDir: "{app}"; Flags: ignoreversion skipifsourcedoesntexist

[Icons]
Name: "{autoprograms}\{#AppName}"; Filename: "{app}\{#AppExe}"
Name: "{autodesktop}\{#AppName}"; Filename: "{app}\{#AppExe}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#AppExe}"; Description: "{cm:LaunchProgram,{#AppName}}"; Flags: nowait postinstall skipifsilent

[UninstallDelete]
Type: files; Name: "{app}\settings.ini"
