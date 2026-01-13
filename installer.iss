; Inno Setup script for My Video Download
; Requires: Inno Setup 6+

#define AppName "My Video Download"
#define AppVersion "1.0.0"
#define Publisher "İlyas YEŞİL"
#define AppExeName "MyVideoDownload.exe"

[Setup]
AppId={{4A0B6B7E-30C2-4C20-9B5F-7D7EFA60F7C7}
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher={#Publisher}
AppCopyright=Developed by {#Publisher}
DefaultDirName={autopf}\{#AppName}
DefaultGroupName={#AppName}
DisableDirPage=no
DisableProgramGroupPage=no
Compression=lzma2/ultra64
SolidCompression=yes
ArchitecturesInstallIn64BitMode=x64
SetupIconFile=icon_video.ico
OutputDir=Output
OutputBaseFilename=MyVideoDownload_Setup_v{#AppVersion}
UninstallDisplayIcon={app}\{#AppExeName}

[Languages]
Name: "turkish"; MessagesFile: "compiler:Languages\Turkish.isl"
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "Masaüstü kısayolu oluştur"; GroupDescription: "Kısayollar:"; Flags: unchecked
Name: "quicklaunchicon"; Description: "Hızlı Başlat kısayolu oluştur"; GroupDescription: "Kısayollar:"; Flags: unchecked; OnlyBelowVersion: 6.1; Check: not IsAdminLoggedOn

[Files]
; IMPORTANT: The Source path must match where PyInstaller puts the files relative to this .iss
Source: "dist\MyVideoDownload\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\{#AppName}"; Filename: "{app}\{#AppExeName}"
Name: "{commondesktop}\{#AppName}"; Filename: "{app}\{#AppExeName}"; Tasks: desktopicon
Name: "{userappdata}\Microsoft\Internet Explorer\Quick Launch\{#AppName}"; Filename: "{app}\{#AppExeName}"; Tasks: quicklaunchicon

[Run]
Filename: "{app}\{#AppExeName}"; Description: "{#AppName} uygulamasını başlat"; Flags: nowait postinstall skipifsilent
