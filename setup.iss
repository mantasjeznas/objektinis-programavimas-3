[Setup]
AppName=Studentu pazymiu skaiciuokle
AppVersion=3.0
AppPublisher=Mantas Jeznas
DefaultDirName={commonpf}\VU\Mantas-Jeznas
DefaultGroupName=VU\Mantas-Jeznas
OutputBaseFilename=setup
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible

[Files]
Source: "programa.exe"; DestDir: "{app}"

[Icons]
Name: "{group}\Studentu pazymiu skaiciuokle"; Filename: "{app}\programa.exe"
Name: "{commondesktop}\Studentu pazymiu skaiciuokle"; Filename: "{app}\programa.exe"