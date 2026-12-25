#define AppName "PROJECT 365"
#define AppVersion "2.4.0"
#define AppPublisher "PROJECT 365"
#define AppExeName "Project365.exe"

[Setup]
AppId={{9B9B39D3-1E2B-4C2F-9C42-9FE8A2A65271}
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher={#AppPublisher}
DefaultDirName={localappdata}\Programs\PROJECT 365
DefaultGroupName={#AppName}
DisableProgramGroupPage=yes
DisableDirPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64
ArchitecturesInstallIn64BitMode=x64
OutputDir={#OutputDir}
OutputBaseFilename=PROJECT-365-v2.4.0-Desktop-Setup
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
Uninstallable=yes
CloseApplications=yes
RestartApplications=no
UninstallDisplayIcon={app}\{#AppExeName}
SetupIconFile={#DesktopPayloadDir}\app.ico

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional shortcuts:"; Flags: unchecked

[Files]
Source: "{#DesktopPayloadDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\PROJECT 365"; Filename: "{app}\{#AppExeName}"; WorkingDir: "{app}"
Name: "{autodesktop}\PROJECT 365"; Filename: "{app}\{#AppExeName}"; WorkingDir: "{app}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#AppExeName}"; Description: "Launch PROJECT 365"; Flags: postinstall nowait skipifsilent

[Code]
const
  WebView2ClientId = '{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}';

function IsWebView2RuntimeInstalled: Boolean;
var
  Version: string;
begin
  Result := False;
  Version := '';
  if RegQueryStringValue(HKLM32,
    'SOFTWARE\Microsoft\EdgeUpdate\Clients\' + WebView2ClientId,
    'pv', Version) then
    Result := (Version <> '') and (Version <> '0.0.0.0');

  if not Result then begin
    Version := '';
    if RegQueryStringValue(HKCU,
      'Software\Microsoft\EdgeUpdate\Clients\' + WebView2ClientId,
      'pv', Version) then
      Result := (Version <> '') and (Version <> '0.0.0.0');
  end;
end;

function PrepareToInstall(var NeedsRestart: Boolean): string;
var
  RuntimePath: string;
  ResultCode: Integer;
begin
  Result := '';
  if IsWebView2RuntimeInstalled then
    Exit;

  try
    DownloadTemporaryFile(
      'https://go.microsoft.com/fwlink/p/?LinkId=2124703',
      'MicrosoftEdgeWebView2Setup.exe', '', nil);
  except
    Result := 'Microsoft Edge WebView2 Runtime is required. Connect to the internet and run Setup again.';
    Exit;
  end;

  RuntimePath := ExpandConstant('{tmp}\MicrosoftEdgeWebView2Setup.exe');
  if not Exec(RuntimePath, '/silent /install', '', SW_HIDE,
      ewWaitUntilTerminated, ResultCode) then begin
    Result := 'The Microsoft Edge WebView2 Runtime installer could not be started.';
    Exit;
  end;

  if not IsWebView2RuntimeInstalled then begin
    Result := 'The Microsoft Edge WebView2 Runtime could not be installed. Please install it from Microsoft and run Setup again.';
    Exit;
  end;
end;
