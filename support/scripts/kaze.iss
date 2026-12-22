[Setup]
AppId=com.cedarflake.kaze
AppName=Cedarflake Kaze
AppVersion={#Version}
AppPublisher=Cedarflake
AppPublisherURL=https://github.com/Cedarflake/Cedarflake-Kaze
DefaultDirName={localappdata}\Programs\Cedarflake Kaze
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
DisableProgramGroupPage=yes
OutputDir={#Output}
OutputBaseFilename={#BaseName}-setup
SetupIconFile=..\..\app\windows\runner\resources\app_icon.ico
UninstallDisplayIcon={app}\kaze.exe
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
SignedUninstaller=no

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"
Name: "chinesesimplified"; MessagesFile: "..\build\windows\inno\ChineseSimplified.isl"

[Files]
Source: "{#Payload}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\Cedarflake Kaze"; Filename: "{app}\kaze.exe"
