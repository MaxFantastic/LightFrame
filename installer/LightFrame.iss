#define MyAppName "LightFrame"
#define MyAppDisplayName "LightFrame（清览）"
#define MyAppExeName "LightFrame.exe"
#define MyAppVersion "0.8.0"
#define MyAppPublisher "MaxFantastic"
#define MyAppURL "https://github.com/MaxFantastic/LightFrame"

[Setup]
AppId={{B39E7C4E-8E94-4A28-9B61-2C6A1D7E9F42}}
AppName={#MyAppDisplayName}
AppVersion={#MyAppVersion}
AppVerName={#MyAppDisplayName} {#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}/issues
AppUpdatesURL={#MyAppURL}/releases
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0.19041
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
DefaultDirName={localappdata}\Programs\LightFrame
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
WizardStyle=modern
SetupIconFile=..\AppIcon.ico
UninstallDisplayIcon={app}\{#MyAppExeName}
UninstallDisplayName={#MyAppDisplayName} {#MyAppVersion}
CloseApplications=yes
RestartApplications=no
Compression=lzma2/max
SolidCompression=yes
OutputDir=..\artifacts\release
OutputBaseFilename=LightFrame-{#MyAppVersion}-win-x64-Setup
VersionInfoVersion={#MyAppVersion}.0
VersionInfoProductName={#MyAppName}
VersionInfoDescription={#MyAppDisplayName} Windows 11 x64 安装程序

[Languages]
Name: "chinesesimp"; MessagesFile: "compiler:Default.isl"

[Messages]
SetupWindowTitle=安装 - {#MyAppDisplayName} {#MyAppVersion}
WelcomeLabel1=欢迎使用 {#MyAppDisplayName} 安装向导
WelcomeLabel2=这将在您的计算机上安装 {#MyAppDisplayName} {#MyAppVersion}（Light 系列本地图片查看器）。%n%n安装程序自带完整运行库、示例图片与说明文档；建议在继续前关闭正在运行的 LightFrame 或旧版清览窗口。
FinishedHeadingLabel=已完成 {#MyAppDisplayName} 安装
FinishedLabelNoIcons=安装程序已将 {#MyAppDisplayName} 安装在您的计算机上。
FinishedLabel=安装程序已将 {#MyAppDisplayName} 安装在您的计算机上。您可以通过快捷方式启动程序。
ClickFinish=单击“完成”退出安装向导。

[CustomMessages]
chinesesimp.AdditionalIcons=附加快捷方式:
chinesesimp.CreateDesktopIcon=创建桌面快捷方式(&D)
chinesesimp.LaunchProgram=立即运行 {#MyAppDisplayName}

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[InstallDelete]
Type: files; Name: "{app}\Qinglan.exe"

[Files]
Source: "..\artifacts\publish\LightFrame.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\README.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\CHANGELOG.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\源码说明.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\docs\*"; DestDir: "{app}\docs"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "..\third-party-licenses\*"; DestDir: "{app}\third-party-licenses"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "..\artifacts\samples\示例图片\*"; DestDir: "{app}\示例图片"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "..\artifacts\samples\动图示例\*"; DestDir: "{app}\动图示例"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\{#MyAppDisplayName}"; Filename: "{app}\{#MyAppExeName}"
Name: "{autodesktop}\{#MyAppDisplayName}"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram}"; Flags: nowait postinstall skipifsilent