; http://www.jrsoftware.org/ishelp/index.php

[Setup]
AppName="PyWinSecure"
AppVerName="PyWinSecure 0.3.1"
DefaultDirName="{autopf}\PyWinSecure"
DefaultGroupName="PyWinSecure"
AppVersion="0.3.1"
AppCopyright="Taehong Kim"
AppPublisher="Taehong Kim"
UninstallDisplayIcon="{app}\PyWinSecure.exe"
Compression=lzma2/max
SolidCompression=yes
OutputDir=".dist"
OutputBaseFilename="PyWinSecure-0.3.1-Setup"
; VersionInfoVersion="0.3.1"
VersionInfoProductVersion="0.3.1"
VersionInfoCompany="Taehong Kim"
VersionInfoCopyright="Taehong Kim"
ArchitecturesInstallIn64BitMode="x64compatible"
CloseApplications=force
RestartApplications=no

[Files]
Source: ".dist\*"; DestDir: "{app}"; Flags: recursesubdirs

[Icons]
Name: "{group}\PyWinSecure"; Filename: "{app}\PyWinSecure.exe"
Name: "{commondesktop}\PyWinSecure"; Filename: "{app}\PyWinSecure.exe"

[Run]
; Explorer starts it with a clean environment. After an in-app update Setup has the one of the
; old copy, and a onefile exe would look for that copy's files. makebuild.py renames {win}\name.exe
Filename: "{%WINDIR}\explorer.exe"; Parameters: """{app}\PyWinSecure.exe"""; Description: "Launch PyWinSecure"; Flags: nowait postinstall skipifsilent
