[Setup]
AppName=Studentu pazymiu skaiciuokle
AppVersion=3.0
AppPublisher=Mantas Jeznas
DefaultDirName={commonpf}\VU\Mantas-Jeznas
DefaultGroupName=VU\Mantas-Jeznas
OutputBaseFilename=setup
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin

[Files]
Source: "programa.exe"; DestDir: "{app}"
Source: "pagalbiniai.dll"; DestDir: "{app}"
Source: "kursiokai.txt"; DestDir: "{app}"

[Icons]
Name: "{group}\Studentu pazymiu skaiciuokle"; Filename: "{app}\programa.exe"; WorkingDir: "{app}"
Name: "{commondesktop}\Studentu pazymiu skaiciuokle"; Filename: "{app}\programa.exe"; WorkingDir: "{app}"

[Registry]
Root: HKLM; Subkey: "Software\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\Layers"; ValueType: string; ValueName: "{app}\programa.exe"; ValueData: "RUNASADMIN"; Flags: uninsdeletevalue
