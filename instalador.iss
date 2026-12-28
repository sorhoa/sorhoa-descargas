; Instalador de Sorhoa App (Inno Setup 6.5.1 o superior)
[Setup]
AppId=SorhoaApp
AppName=Sorhoa App
AppVersion=1.9.0
AppPublisher=Sorhoa
VersionInfoVersion=1.9.0.0
VersionInfoCompany=Sorhoa
VersionInfoDescription=Instalador de Sorhoa App
VersionInfoProductName=Sorhoa App
DefaultDirName={localappdata}\SorhoaApp
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
SetupIconFile=sorhoa.ico
UninstallDisplayIcon={app}\sorhoa.ico
ArchiveExtraction=full
OutputDir=salida
OutputBaseFilename=instalar-SorhoaApp-v1.9.0
Compression=lzma2
SolidCompression=yes
WizardStyle=modern

[Languages]
Name: "es"; MessagesFile: "compiler:Languages\Spanish.isl"

[Files]
; Electron oficial: se descarga, se verifica y se extrae en la carpeta de la app
Source: "https://github.com/electron/electron/releases/download/v45.6.1/electron-v45.6.1-win32-x64.zip"; DestName: "electron.zip"; DestDir: "{app}"; ExternalSize: 158652403; Hash: "e7677a96d51a3c6f4eb6b3d9fc68600f50720e31b9d9ce2f5afab1bbe091348d"; Flags: external download extractarchive ignoreversion recursesubdirs createallsubdirs
Source: "app.asar"; DestDir: "{app}\resources"; Flags: ignoreversion
Source: "sorhoa.ico"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autodesktop}\Sorhoa App"; Filename: "{app}\electron.exe"; IconFilename: "{app}\sorhoa.ico"

[Run]
Filename: "{app}\electron.exe"; Description: "Abrir Sorhoa App"; Flags: nowait postinstall skipifsilent

[Code]
procedure CurStepChanged(CurStep: TSetupStep);
begin
  if CurStep = ssPostInstall then
    DeleteFile(ExpandConstant('{app}\resources\default_app.asar'));
end;
