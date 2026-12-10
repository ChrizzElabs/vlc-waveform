[CmdletBinding()]
param([string]$Version = '1.0.4', [ValidateSet('english','german')][string]$Language,
      [string]$TempRoot = (Join-Path $env:LOCALAPPDATA 'Temp\opencode'))
$ErrorActionPreference = 'Stop'
$root = Split-Path (Split-Path $PSScriptRoot)
$setupName = if ($Version -eq '1.0.4') { 'VLC-Waveform-Setup-Test.exe' } else { 'VLC-Waveform-Setup-Test-'+$Version+'-x64.exe' }
$setup = Join-Path $root ('dist\'+$setupName)
$base = Join-Path $TempRoot ('waveform-exe-test-'+[guid]::NewGuid().ToString('N'))
$app = Join-Path $base 'Setup'
$config = Join-Path $app 'test-profile\Roaming\vlc\vlcrc'
$runtime = Join-Path $app 'test-profile\Local\VLCWaveform'
$registry = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\{716CCB26-F499-4D16-A14D-55A690B3EAF4}_is1'
$group = Join-Path ([Environment]::GetFolderPath('Programs')) 'VLC Waveform Installer Test'
$videoLink = Join-Path $group 'VLC mit Video-Wellenform.lnk'
$realConfig = Join-Path $env:APPDATA 'vlc\vlcrc'
$configHash = (Get-FileHash $realConfig).Hash
$userPluginPath = [Environment]::GetEnvironmentVariable('VLC_PLUGIN_PATH','User')
$liveRoot = Join-Path $env:LOCALAPPDATA 'VLCWaveform'
$liveFiles = @{}
foreach ($file in @('plugins\libwaveform_plugin.dll','decoder\ffmpeg.exe','waveform-settings.txt','native-install-state.json')) {
  $path = Join-Path $liveRoot $file
  if (Test-Path -LiteralPath $path) { $liveFiles[$path] = (Get-FileHash -LiteralPath $path).Hash }
}
$englishLinks = @('VLC Waveform - Guide','VLC Waveform - Sources and licenses','Uninstall VLC Waveform')
$germanLinks = @('VLC Waveform - Anleitung','VLC Waveform - Quellen und Lizenzen','VLC Waveform entfernen')
$selectedLinks = if ($Language -eq 'english') { $englishLinks } else { $germanLinks }
$otherLinks = if ($Language -eq 'english') { $germanLinks } else { $englishLinks }
$tests = @()
$ok = $false
New-Item -ItemType Directory -Force $base | Out-Null
function RunSetup([string]$Name,[string]$VlcDirectory) {
  $arguments = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /DIR="'+$app+'" /VLCDIR="'+$VlcDirectory+'" /LOG="'+(Join-Path $base ($Name+'.log'))+'"'
  if ($Language) { $arguments += ' /LANG='+$Language }
  $p = Start-Process $setup -ArgumentList $arguments -PassThru -Wait
  return $p.ExitCode
}
function StartPrivateVlc {
  $exe = Join-Path $env:ProgramFiles 'VideoLAN\VLC\vlc.exe'
  $arguments = '--no-crashdump --ignore-config --no-one-instance --intf=dummy --extraintf= --audio-visual= --no-media-library --no-plugins-cache --config="'+(Join-Path $base 'private-vlcrc')+'"'
  $start = [Diagnostics.ProcessStartInfo]::new($exe,$arguments)
  $start.UseShellExecute = $false
  $start.EnvironmentVariables['APPDATA'] = Join-Path $base 'PrivateRoaming'
  $start.EnvironmentVariables['LOCALAPPDATA'] = Join-Path $base 'PrivateLocal'
  $start.EnvironmentVariables['VLC_PLUGIN_PATH'] = ''
  return [Diagnostics.Process]::Start($start)
}
try {
  if (Test-Path $registry) { throw 'Separate test installer already registered; inspect it before testing.' }
  if ((RunSetup 'invalid-vlc' (Join-Path $base 'missing-vlc')) -eq 0) { throw 'Invalid VLC accepted' }
  if (Test-Path $registry) { throw 'Invalid VLC setup changed registration' }
  if (Test-Path $runtime) { throw 'Invalid VLC setup changed runtime' }
  $tests += 'Invalid VLC folder rejected before installation'
  if ($Language) {
    $invalidLog = Get-Content -LiteralPath (Join-Path $base 'invalid-vlc.log') -Raw -Encoding UTF8
    $missingText = if ($Language -eq 'english') { 'The selected folder does not contain vlc.exe.' } else { 'Im ausgewählten Ordner wurde vlc.exe nicht gefunden.' }
    if (!$invalidLog.Contains("Installer language: $Language") -or !$invalidLog.Contains($missingText)) {
      throw "Invalid-folder message was not shown in $Language"
    }
    $tests += "Invalid-folder message verified in $Language"
  }
  New-Item -ItemType Directory -Force (Split-Path $config) | Out-Null
  $original = "[core]`r`nextraintf=gestures`r`n#audio-visual=`r`nvolume=87`r`n[avcodec]`r`navcodec-hw=d3d11va`r`n[qt]`r`n#qt-video-autoresize=1`r`n"
  [IO.File]::WriteAllText($config,$original)
  $vlc = Join-Path $env:ProgramFiles 'VideoLAN\VLC'
  $privateVlc = StartPrivateVlc
  try {
    if ((RunSetup 'running-vlc' $vlc) -eq 0) { throw 'Setup accepted running VLC' }
    $privateVlc.Refresh()
    if ($privateVlc.HasExited) { throw 'Setup closed VLC' }
    if (Test-Path $registry) { throw 'Running VLC setup changed registration' }
  $tests += 'Setup refuses running VLC without terminating it'
  } finally {
    if (-not $privateVlc.HasExited) { Stop-Process -Id $privateVlc.Id; $privateVlc.WaitForExit() }
  }
  if (Test-Path -LiteralPath $group) {
    if (Get-ChildItem -LiteralPath $group -Force | Select-Object -First 1) { throw 'Unexpected pre-existing test shortcuts' }
  }
  New-Item -ItemType Directory -Force $group | Out-Null
  $shell = New-Object -ComObject WScript.Shell
  $legacy = $shell.CreateShortcut($videoLink)
  $legacy.TargetPath = Join-Path $vlc 'vlc.exe'
  $legacy.Arguments = '--no-one-instance --avcodec-hw=none --vout=direct3d11 --waveform-video-auto'
  $legacy.Save()
  if ($Language) {
    foreach ($name in $otherLinks) {
      $shortcut = $shell.CreateShortcut((Join-Path $group ($name+'.lnk')))
      $shortcut.TargetPath = Join-Path $vlc 'vlc.exe'
      $shortcut.Save()
    }
  }
  foreach ($round in 1..2) {
    $code = RunSetup ('install-'+$round) $vlc
    if ($code -ne 0) { throw "Setup failed: $code; logs: $base" }
    if (-not (Test-Path $registry)) { throw 'Windows Apps entry missing' }
    if (-not (Test-Path (Join-Path $app 'unins000.exe'))) { throw 'Native uninstaller missing' }
    if (Test-Path -LiteralPath $videoLink) { throw 'Legacy video shortcut remains after setup' }
    if ($Language) {
      foreach ($link in $selectedLinks) {
        if (!(Test-Path -LiteralPath (Join-Path $group ($link+'.lnk')))) { throw "Localized shortcut missing: $link" }
      }
      foreach ($link in $otherLinks) {
        if (Test-Path -LiteralPath (Join-Path $group ($link+'.lnk'))) { throw "Obsolete language shortcut remains: $link" }
      }
      $guide = if ($Language -eq 'english') { 'README-Setup.txt' } else { 'LIESMICH-Setup.txt' }
      $shortcut = $shell.CreateShortcut((Join-Path $group ($selectedLinks[0]+'.lnk')))
      if ($shortcut.TargetPath -ne (Join-Path $app $guide) -or !(Test-Path -LiteralPath $shortcut.TargetPath)) {
        throw 'Guide shortcut does not open the selected language'
      }
      $bridgeLog = Get-Content -LiteralPath (Join-Path $app 'setup-support\last-install.log') -Raw
      $tag = if ($Language -eq 'english') { 'en' } else { 'de' }
      $installText = if ($Language -eq 'english') { 'VLC Waveform was installed.' } else { 'VLC Waveform wurde installiert.' }
      if (!$bridgeLog.Contains("Language: $tag") -or !$bridgeLog.Contains($installText)) { throw 'Bridge did not use the setup language' }
    }
    $dll = Join-Path $runtime 'plugins\libwaveform_plugin.dll'
    if ((Get-FileHash $dll).Hash -ne (Get-FileHash (Join-Path $root 'native\bin-release\libwaveform_plugin.dll')).Hash) { throw 'Installed DLL differs' }
    $release = Get-Content (Join-Path $root ('dist\VLC-Waveform-'+$Version+'-x64\release-manifest.json')) -Raw | ConvertFrom-Json
    if ((Get-FileHash (Join-Path $runtime 'decoder\ffmpeg.exe')).Hash -ne $release.decoder_sha256) { throw 'Decoder differs from source-complete release' }
    if (-not (Test-Path (Join-Path $app 'source\ffmpeg\ffmpeg-9.0.2.tar.xz'))) { throw 'Corresponding FFmpeg source missing' }
    if (-not (Test-Path (Join-Path $runtime 'source\ffmpeg\ffmpeg-9.0.2.tar.xz'))) { throw 'Runtime corresponding source missing' }
    $payload = Join-Path $root ('dist\VLC-Waveform-'+$Version+'-x64')
    foreach ($item in (Get-Content (Join-Path $payload 'SHA256.json') -Raw | ConvertFrom-Json)) {
      if ($item.file.StartsWith('source/') -or $item.file.StartsWith('decoder/')) {
        if ((Get-FileHash (Join-Path $runtime $item.file)).Hash -ne $item.sha256) { throw "Installed source/license/runtime differs: $($item.file)" }
      }
    }
    $text = [IO.File]::ReadAllText($config)
    if (-not $text.Contains('extraintf=gestures:waveformintf') -or -not $text.Contains('volume=87') -or
        -not $text.Contains('avcodec-hw=d3d11va')) { throw 'Configuration incorrect' }
    if ($round -eq 1) { $first = $text } elseif ($first -ne $text) { throw 'Reinstall changed configuration unexpectedly' }
  }
  $tests += 'Offline EXE installation and reinstall; payload hashes and Windows Apps registration correct'
  $tests += 'Legacy video shortcut removed; existing hardware decoder setting preserved'
  $tests += 'All installed source, license and decoder files match release manifest byte for byte'
  if ($Language) { $tests += "Setup, PowerShell messages and shortcuts use $Language; stale language shortcuts removed" }
  $privateVlc = StartPrivateVlc
  try {
    $p = Start-Process (Join-Path $app 'unins000.exe') -ArgumentList '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART' -PassThru -Wait
    if ($p.ExitCode -eq 0) { throw 'Uninstaller accepted running VLC' }
    $privateVlc.Refresh()
    if ($privateVlc.HasExited) { throw 'Uninstaller closed VLC' }
    if (-not (Test-Path $registry)) { throw 'Blocked uninstall removed registration' }
    if ([IO.File]::ReadAllText($config) -ne $first) { throw 'Blocked uninstall changed configuration' }
    $tests += 'Uninstaller refuses running VLC without changing installation'
  } finally {
    if (-not $privateVlc.HasExited) { Stop-Process -Id $privateVlc.Id; $privateVlc.WaitForExit() }
  }
  [IO.File]::WriteAllText($config,$text.Replace('volume=87','volume=89'))
  $p = Start-Process (Join-Path $app 'unins000.exe') -ArgumentList ('/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /LOG="'+(Join-Path $base 'uninstall.log')+'"') -PassThru -Wait
  if ($p.ExitCode -ne 0) { throw "Uninstall failed: $($p.ExitCode)" }
  if (Test-Path $registry) { throw 'Windows Apps entry not removed' }
  if (Test-Path -LiteralPath $videoLink) { throw 'Video Start menu shortcut not removed' }
  if (Test-Path (Join-Path $runtime 'plugins\libwaveform_plugin.dll')) { throw 'DLL not removed' }
  if (Test-Path (Join-Path $runtime 'decoder\ffmpeg.exe')) { throw 'Decoder not removed' }
  if ($Language) {
    $uninstallLog = Get-Content -LiteralPath (Join-Path $base 'uninstall.log') -Raw
    if (!$uninstallLog.Contains("Uninstaller language: $Language")) { throw 'Native uninstall did not retain the setup language' }
    foreach ($link in $selectedLinks) {
      if (Test-Path -LiteralPath (Join-Path $group ($link+'.lnk'))) { throw "Localized shortcut remains after uninstall: $link" }
    }
    $tests += "Native uninstall retained $Language and removed the localized shortcuts"
  }
  $text = [IO.File]::ReadAllText($config)
  foreach ($line in @('extraintf=gestures','#audio-visual=','volume=89','#qt-video-autoresize=1')) {
    if (-not $text.Contains($line)) { throw "Uninstall rollback missing: $line" }
  }
  $tests += 'Native EXE uninstall restores settings, preserves user edits, removes payload and Apps entry'
  $ok = $true
} finally {
  if ((Get-FileHash $realConfig).Hash -ne $configHash) { throw 'Real VLC configuration changed by sandbox test!' }
  if ([Environment]::GetEnvironmentVariable('VLC_PLUGIN_PATH','User') -ne $userPluginPath) { throw 'Real user plugin path changed by sandbox test!' }
  foreach ($path in $liveFiles.Keys) {
    if ((Get-FileHash -LiteralPath $path).Hash -ne $liveFiles[$path]) { throw "Live installation changed: $path" }
  }
  $tests += 'Real VLC configuration, plugin, decoder, settings, install state and user plugin path unchanged'
  $result = [pscustomobject]@{ ok=$ok; language=$Language; sandbox=$base; tests=$tests; realConfigSha256=$configHash; setupSha256=(Get-FileHash $setup).Hash }
  $reportDir = Join-Path $root 'native\test-results'
  if ($Version -ne '1.0.4') { $reportDir = Join-Path $reportDir ('release-'+$Version) }
  New-Item -ItemType Directory -Force $reportDir | Out-Null
  $filename = if ($Language) { 'setup-exe-test-'+$Language+'.json' } else { 'setup-exe-test.json' }
  $result | ConvertTo-Json -Depth 5 | Set-Content (Join-Path $reportDir $filename) -Encoding UTF8
  $result | ConvertTo-Json -Depth 5
}
