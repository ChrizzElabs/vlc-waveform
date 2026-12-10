#ifndef Payload
  #error Payload directory is required
#endif
#ifndef OutputPath
  #error OutputPath is required
#endif
#ifndef SetupTest
  #define SetupTest "0"
#endif
#ifndef AppRelease
  #define AppRelease "1.0.4"
#endif

[Setup]
#if SetupTest == "1"
AppId={{716CCB26-F499-4D16-A14D-55A690B3EAF4}
AppName=VLC Waveform Installer Test
DefaultDirName={localappdata}\Temp\opencode\waveform-setup-test
OutputBaseFilename=VLC-Waveform-Setup-Test
DefaultGroupName=VLC Waveform Installer Test
#else
AppId={{E04FDC92-B1D7-4941-8A4B-C73EC9594A21}
AppName=VLC Waveform
DefaultDirName={localappdata}\VLCWaveform
OutputBaseFilename=VLC-Waveform-Setup-{#AppRelease}-x64
DefaultGroupName=VLC Waveform
#endif
AppVersion={#AppRelease}
AppVerName=VLC Waveform {#AppRelease}
AppPublisher=VLC Waveform
VersionInfoDescription=VLC Waveform for VLC 3 x64
VersionInfoProductName=VLC Waveform
VersionInfoVersion={#AppRelease}.0
SetupIconFile=waveform.ico
SetupArchitecture=x64
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0
PrivilegesRequired=lowest
DisableDirPage=yes
DisableProgramGroupPage=yes
DisableWelcomePage=no
WizardStyle=modern
LicenseFile={#Payload}\COPYING.txt
OutputDir={#OutputPath}
Compression=lzma2/normal
SolidCompression=yes
CloseApplications=no
RestartApplications=no
ChangesEnvironment=yes
UninstallDisplayName=VLC Waveform
UninstallDisplayIcon={app}\waveform.ico
SetupLogging=yes
UninstallLogging=yes
UsePreviousAppDir=no
UsePreviousGroup=no
LanguageDetectionMethod=uilanguage
ShowLanguageDialog=yes
UsePreviousLanguage=no

[Languages]
Name: english; MessagesFile: compiler:Default.isl
Name: german; MessagesFile: compiler:Languages\German.isl

[Messages]
english.WelcomeLabel2=This wizard installs the native waveform plugin for VLC 3 (64-bit).%n%nClose VLC before installing.
german.WelcomeLabel2=Dieser Assistent installiert die native Wellenform für VLC 3 (64 Bit).%n%nBitte VLC vor der Installation schließen.
english.FinishedLabel=VLC Waveform is ready.%n%nOpen VLC as usual. Audio > Visualizations > Wellenform turns on the waveform.%n%nIf you launch VLC from another program, restart that program if it was already running.
german.FinishedLabel=VLC Waveform wurde eingerichtet.%n%nVLC wie gewohnt starten. Audio > Visualisierungen > Wellenform schaltet die Ansicht ein.%n%nBereits laufende Programme, aus denen VLC gestartet wird, gegebenenfalls neu starten.

[CustomMessages]
english.ChooseVlc=Select VLC
german.ChooseVlc=VLC auswählen
english.VlcLocation=Where is VLC 3 (64-bit) installed?
german.VlcLocation=Wo ist VLC 3 (64 Bit) installiert?
english.VlcPageHint=Select the folder containing vlc.exe. Setup does not replace VLC.
german.VlcPageHint=Der Ordner muss die Datei vlc.exe enthalten. VLC selbst wird nicht ersetzt.
english.VlcFolder=VLC installation folder:
german.VlcFolder=VLC-Programmordner:
english.VlcMissing=The selected folder does not contain vlc.exe.
german.VlcMissing=Im ausgewählten Ordner wurde vlc.exe nicht gefunden.
english.CloseForInstall=Close VLC completely before installing. Setup does not close running applications.
german.CloseForInstall=Bitte VLC vor der Installation vollständig schließen. Setup beendet keine laufenden Programme.
english.CheckFailed=Could not verify VLC 3 x64. Check the VLC folder and close VLC.
german.CheckFailed=VLC 3 x64 konnte nicht bestätigt werden. Bitte den VLC-Ordner prüfen und VLC schließen.
english.InstallFailed=Setup failed. Details: %1
german.InstallFailed=Die Einrichtung ist fehlgeschlagen. Details: %1
english.CloseForUninstall=Close VLC before uninstalling. Setup does not close running applications.
german.CloseForUninstall=Bitte VLC vor der Deinstallation schließen. Laufende Programme werden nicht beendet.
english.UninstallCheckFailed=Uninstall could not start. Close VLC. Details: %1
german.UninstallCheckFailed=Die Deinstallation kann noch nicht starten. Bitte VLC schließen. Details: %1
english.RestoreFailed=Could not restore the VLC settings. Details: %1
german.RestoreFailed=VLC-Einstellungen konnten nicht zurückgesetzt werden. Details: %1
english.Guide=VLC Waveform - Guide
german.Guide=VLC Waveform - Anleitung
english.GuideFile=README-Setup.txt
german.GuideFile=LIESMICH-Setup.txt
english.Sources=VLC Waveform - Sources and licenses
german.Sources=VLC Waveform - Quellen und Lizenzen
english.Remove=Uninstall VLC Waveform
german.Remove=VLC Waveform entfernen

[Files]
Source: "setup-bridge.ps1"; DestName: "preflight.ps1"; Flags: dontcopy
Source: "{#Payload}\SetupLanguage.ps1"; Flags: dontcopy
Source: "{#Payload}\*"; DestDir: "{tmp}\VLCWaveformPayload"; Flags: ignoreversion recursesubdirs createallsubdirs deleteafterinstall
Source: "{#Payload}\source\*"; DestDir: "{app}\source"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "{#Payload}\COPYING.txt"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#Payload}\WEITERGABE.txt"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#Payload}\AENDERUNGEN.txt"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#Payload}\release-manifest.json"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#Payload}\decoder\*"; DestDir: "{app}\decoder"; Flags: ignoreversion recursesubdirs createallsubdirs; Excludes: "ffmpeg.exe"
Source: "LIESMICH-Setup.txt"; DestDir: "{app}"; Flags: ignoreversion
Source: "README-Setup.txt"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#Payload}\SetupLanguage.ps1"; DestDir: "{app}\setup-support"; Flags: ignoreversion
Source: "setup-bridge.ps1"; DestDir: "{app}\setup-support"; Flags: ignoreversion; AfterInstall: ConfigurePlugin
Source: "Deinstallieren.cmd"; DestDir: "{app}"; Flags: ignoreversion
Source: "waveform.ico"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\{cm:Guide}"; Filename: "{app}\{cm:GuideFile}"
Name: "{group}\{cm:Sources}"; Filename: "{app}\WEITERGABE.txt"
Name: "{group}\{cm:Remove}"; Filename: "{uninstallexe}"

[InstallDelete]
Type: files; Name: "{group}\VLC mit Video-Wellenform.lnk"
Type: files; Name: "{group}\VLC Waveform - Anleitung.lnk"; Languages: english
Type: files; Name: "{group}\VLC Waveform - Quellen und Lizenzen.lnk"; Languages: english
Type: files; Name: "{group}\VLC Waveform entfernen.lnk"; Languages: english
Type: files; Name: "{group}\VLC Waveform - Guide.lnk"; Languages: german
Type: files; Name: "{group}\VLC Waveform - Sources and licenses.lnk"; Languages: german
Type: files; Name: "{group}\Uninstall VLC Waveform.lnk"; Languages: german

[UninstallDelete]
Type: files; Name: "{app}\plugins\libwaveform_plugin.dll"
Type: files; Name: "{app}\decoder\ffmpeg.exe"
Type: files; Name: "{app}\decoder\COPYING.GPLv3.txt"
Type: files; Name: "{app}\decoder\ffmpeg-version.txt"
Type: files; Name: "{app}\Deinstallieren.ps1"
Type: files; Name: "{app}\Uninstall.cmd"
Type: files; Name: "{app}\SetupLanguage.ps1"
Type: files; Name: "{app}\LIESMICH.txt"
Type: files; Name: "{app}\README.txt"
Type: files; Name: "{app}\setup-support\last-install.log"
Type: dirifempty; Name: "{app}\plugins"
Type: dirifempty; Name: "{app}\decoder"
Type: dirifempty; Name: "{app}\setup-support"

[Code]
var
  VlcPage: TInputDirWizardPage;

function VlcIsRunning: Boolean;
var
  Locator, Service, Processes: Variant;
begin
  Result := False;
  try
    Locator := CreateOleObject('WbemScripting.SWbemLocator');
    Service := Locator.ConnectServer('', 'root\CIMV2');
    Processes := Service.ExecQuery('SELECT ProcessId FROM Win32_Process WHERE Name="vlc.exe"');
    Result := Processes.Count > 0;
  except
    { PowerShell preflight repeats the check before any payload is changed. }
    Log('WMI process check unavailable; native preflight will check VLC.');
  end;
end;

function DefaultVlcDirectory: String;
begin
  if RegQueryStringValue(HKCU64, 'Software\VideoLAN\VLC', 'InstallDir', Result) and
     FileExists(AddBackslash(Result) + 'vlc.exe') then exit;
  if RegQueryStringValue(HKLM64, 'Software\VideoLAN\VLC', 'InstallDir', Result) and
     FileExists(AddBackslash(Result) + 'vlc.exe') then exit;
  Result := ExpandConstant('{pf64}\VideoLAN\VLC');
end;

procedure InitializeWizard;
begin
  Log('Installer language: ' + ActiveLanguage);
  VlcPage := CreateInputDirPage(wpWelcome, CustomMessage('ChooseVlc'),
    CustomMessage('VlcLocation'), CustomMessage('VlcPageHint'), False, '');
  VlcPage.Add(CustomMessage('VlcFolder'));
  VlcPage.Values[0] := ExpandConstant('{param:VLCDIR|' + DefaultVlcDirectory + '}');
end;

function NextButtonClick(CurPageID: Integer): Boolean;
begin
  Result := True;
  if (CurPageID = VlcPage.ID) and
     not FileExists(AddBackslash(VlcPage.Values[0]) + 'vlc.exe') then begin
    SuppressibleMsgBox(CustomMessage('VlcMissing'), mbError, MB_OK, IDOK);
    Result := False;
  end;
end;

function RunBridge(const Script, Action, LogPath: String): Boolean;
var
  Parameters: String;
  ExitCode: Integer;
begin
  Parameters := '-NoLogo -NoProfile -NonInteractive -ExecutionPolicy Bypass -WindowStyle Hidden -File ' + AddQuotes(Script) +
    ' -Action ' + Action + ' -ApplicationRoot ' + AddQuotes(ExpandConstant('{app}')) +
    ' -LogPath ' + AddQuotes(LogPath) + ' -Language ' + ActiveLanguage;
  if (Action = 'Check') or (Action = 'Install') then
    Parameters := Parameters + ' -VlcDirectory ' + AddQuotes(VlcPage.Values[0]);
  if Action = 'Install' then
    Parameters := Parameters + ' -PayloadDirectory ' + AddQuotes(ExpandConstant('{tmp}\VLCWaveformPayload'));
#if SetupTest == "1"
  Parameters := Parameters + ' -SandboxRoot ' + AddQuotes(ExpandConstant('{app}\test-profile'));
#endif
  Log('Native configuration action: ' + Action);
  Result := Exec(ExpandConstant('{sys}\WindowsPowerShell\v1.0\powershell.exe'), Parameters,
    '', SW_HIDE, ewWaitUntilTerminated, ExitCode);
  Result := Result and (ExitCode = 0);
  Log('Native configuration exit code: ' + IntToStr(ExitCode));
end;

function PrepareToInstall(var NeedsRestart: Boolean): String;
begin
  Result := '';
  if VlcIsRunning then begin
    Result := CustomMessage('CloseForInstall');
    exit;
  end;
  ExtractTemporaryFile('preflight.ps1');
  ExtractTemporaryFile('SetupLanguage.ps1');
  if not RunBridge(ExpandConstant('{tmp}\preflight.ps1'), 'Check', ExpandConstant('{tmp}\vlc-waveform-preflight.log')) then
    Result := CustomMessage('CheckFailed');
end;

procedure ConfigurePlugin;
var
  LogPath: String;
begin
  LogPath := ExpandConstant('{app}\setup-support\last-install.log');
  if not RunBridge(ExpandConstant('{app}\setup-support\setup-bridge.ps1'), 'Install', LogPath) then
    RaiseException(FmtMessage(CustomMessage('InstallFailed'), [LogPath]));
end;

function InitializeUninstall: Boolean;
var
  LogPath: String;
begin
  Log('Uninstaller language: ' + ActiveLanguage);
  Result := not VlcIsRunning;
  if not Result then begin
    SuppressibleMsgBox(CustomMessage('CloseForUninstall'), mbError, MB_OK, IDOK);
    exit;
  end;
  { Check PowerShell and VLC again before the uninstaller can delete files. }
  LogPath := ExpandConstant('{tmp}\vlc-waveform-uninstall-check.log');
  Result := RunBridge(ExpandConstant('{app}\setup-support\setup-bridge.ps1'), 'CheckUninstall', LogPath);
  if not Result then
    SuppressibleMsgBox(FmtMessage(CustomMessage('UninstallCheckFailed'), [LogPath]), mbError, MB_OK, IDOK);
end;

procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
var
  LogPath: String;
begin
  if CurUninstallStep = usUninstall then begin
    LogPath := ExpandConstant('{tmp}\vlc-waveform-uninstall.log');
    if not RunBridge(ExpandConstant('{app}\setup-support\setup-bridge.ps1'), 'Uninstall', LogPath) then
      RaiseException(FmtMessage(CustomMessage('RestoreFailed'), [LogPath]));
  end;
end;
