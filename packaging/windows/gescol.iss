; Inno Setup : fabrique GESCOL-Installation-x.y.z.exe à partir de dist\GESCOL
; Compiler depuis la racine du projet :  iscc /DVersion=1.3.0 packaging\windows\gescol.iss
; Applications jumelles :  iscc /DVersion=2.9.4 /DEdition=publique|cs|ddemp|enseignant|sec_privee|sec_publique|sec_cs|sec_ddestfp|sec_enseignant packaging\windows\gescol.iss
;   -> GESCOL-Public-Installation-x.y.z.exe (dossier, données, port 5001 et raccourcis séparés)

#ifndef Version
  #define Version "2.9.19"
#endif
#ifndef Edition
  #define Edition "privee"
#endif
#if Edition == "publique"
  #define Nom "GESCOL Public"
  #define Fichier "GESCOL-Public-Installation-"
  #define Donnees "GESCOL_Public"
  #define Port "5001"
  #define Id "{{9A4D2C61-3B7E-4E15-8F0B-2C6E9D41A7F3}"
#elif Edition == "cs"
  #define Nom "GESCOL Circonscription"
  #define Fichier "GESCOL-Circonscription-Installation-"
  #define Donnees "GESCOL_CS"
  #define Port "5002"
  #define Id "{{3E7B5A90-61C4-4F2D-9B8E-0A4C7D2F5E16}"
#elif Edition == "ddemp"
  #define Nom "GESCOL DDEMP"
  #define Fichier "GESCOL-DDEMP-Installation-"
  #define Donnees "GESCOL_DDEMP"
  #define Port "5003"
  #define Id "{{C82F4D17-0B9A-4E63-A5D1-7F3E2B6C9A48}"
#elif Edition == "enseignant"
  #define Nom "GESCOL Enseignant"
  #define Fichier "GESCOL-Enseignant-Installation-"
  #define Donnees "GESCOL_Enseignant"
  #define Port "5004"
  #define Id "{{CD3D1924-1EC8-46F6-9A26-D718D26225DE}"
#elif Edition == "sec_privee"
  #define Nom "GESCOL Secondaire"
  #define Fichier "GESCOL-Secondaire-Installation-"
  #define Donnees "GESCOL_Secondaire"
  #define Port "5005"
  #define Id "{{5D5B6746-79F4-5A99-AF60-2ECDB8BA35D2}"
#elif Edition == "sec_publique"
  #define Nom "GESCOL Secondaire Public"
  #define Fichier "GESCOL-Secondaire-Public-Installation-"
  #define Donnees "GESCOL_Secondaire_Public"
  #define Port "5006"
  #define Id "{{43D5A16F-0F03-5763-992B-4F2398EB8819}"
#elif Edition == "sec_cs"
  #define Nom "GESCOL Inspection Secondaire"
  #define Fichier "GESCOL-Inspection-Secondaire-Installation-"
  #define Donnees "GESCOL_Inspection_Secondaire"
  #define Port "5007"
  #define Id "{{0FEBD3F4-8148-5171-BE54-3AEB919B5EF5}"
#elif Edition == "sec_ddestfp"
  #define Nom "GESCOL DDESTFP"
  #define Fichier "GESCOL-DDESTFP-Installation-"
  #define Donnees "GESCOL_DDESTFP"
  #define Port "5008"
  #define Id "{{ADF323A8-D01F-5A07-9A40-1F69CCF1D1F9}"
#elif Edition == "sec_enseignant"
  #define Nom "GESCOL Enseignant Secondaire"
  #define Fichier "GESCOL-Enseignant-Secondaire-Installation-"
  #define Donnees "GESCOL_Enseignant_Secondaire"
  #define Port "5009"
  #define Id "{{19B5ADB6-002D-553C-8B95-D1F6C4A777EC}"
#else
  #define Nom "GESCOL"
  #define Fichier "GESCOL-Installation-"
  #define Donnees "GESCOL"
  #define Port "5000"
  #define Id "{{6C1E2B7A-4F3D-4B7E-9C2A-7D5E3F1A9B20}"
#endif
#if Edition == "enseignant"
  #define Premiere "Premier lancement : renseignez votre profil, votre école et vos classes, puis créez votre compte."
#else
  #define Premiere "Première connexion : admin / admin123."
#endif

#ifdef Pobe
  ; 3118 : « CS Pobe » = edition Circonscription avec les donnees de Pobe deja chargees (cs_pobe.txt)
  #undef Nom
  #undef Fichier
  #undef Id
  #define Nom "GESCOL CS Pobe"
  #define Fichier "GESCOL-CS-Pobe-Installation-"
  #define Id "{{C5A83F12-8D40-4B7E-9E61-2F0D6A1B7C39}"
#endif

[Setup]
AppId={#Id}
AppName={#Nom}
AppVersion={#Version}
AppPublisher=GESCOL – Conception : Maître Aimé FACHOLA
AppCopyright=Conception : Maître Aimé FACHOLA
DefaultDirName={autopf}\{#Nom}
DefaultGroupName={#Nom}
DisableProgramGroupPage=yes
OutputDir=..\..\dist
OutputBaseFilename={#Fichier}{#Version}
SetupIconFile=..\..\static\icons\insignes\{#Edition}.ico
UninstallDisplayIcon={app}\GESCOL.exe
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible

[Languages]
Name: "french"; MessagesFile: "compiler:Languages\French.isl"

[Tasks]
Name: "bureau"; Description: "Créer une icône sur le bureau"; GroupDescription: "Raccourcis :"
Name: "demarrage"; Description: "Lancer {#Nom} au démarrage de Windows (recommandé pour le PC serveur de l'école)"; GroupDescription: "Démarrage :"
Name: "parefeu"; Description: "Autoriser les tablettes et téléphones du Wi-Fi à se connecter (pare-feu Windows)"; GroupDescription: "Réseau :"

[Files]
Source: "..\..\dist\GESCOL\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "..\..\LISEZMOI.md"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\{#Nom}"; Filename: "{app}\GESCOL.exe"; IconFilename: "{app}\_internal\static\icons\insignes\{#Edition}.ico"
Name: "{group}\Dossier des données {#Nom}"; Filename: "{userappdata}\{#Donnees}"
Name: "{group}\Désinstaller {#Nom}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#Nom}"; Filename: "{app}\GESCOL.exe"; IconFilename: "{app}\_internal\static\icons\insignes\{#Edition}.ico"; Tasks: bureau
Name: "{userstartup}\{#Nom}"; Filename: "{app}\GESCOL.exe"; IconFilename: "{app}\_internal\static\icons\insignes\{#Edition}.ico"; Parameters: "--sans-navigateur"; Tasks: demarrage

[Run]
Filename: "{sys}\netsh.exe"; Parameters: "advfirewall firewall delete rule name=""{#Nom}"""; Flags: runhidden; Tasks: parefeu
Filename: "{sys}\netsh.exe"; Parameters: "advfirewall firewall add rule name=""{#Nom}"" dir=in action=allow protocol=TCP localport={#Port} profile=any"; Flags: runhidden; Tasks: parefeu
Filename: "{app}\GESCOL.exe"; Description: "Lancer {#Nom} maintenant"; Flags: nowait postinstall skipifsilent

[UninstallRun]
Filename: "{sys}\netsh.exe"; Parameters: "advfirewall firewall delete rule name=""{#Nom}"""; Flags: runhidden; RunOnceId: "SupprRegleParefeu"

[UninstallDelete]
Type: files; Name: "{app}\edition.txt"
Type: files; Name: "{app}\cs_pobe.txt"

[Messages]
french.FinishedLabel={#Nom} est installé.%n%nVos données sont enregistrées dans le dossier « {#Donnees} » de votre profil Windows : elles sont conservées si vous désinstallez ou mettez à jour {#Nom}.%n%n{#Premiere}

#if Edition != "privee"
[Code]
// Édition imposée par l'installateur : edition.txt à côté de GESCOL.exe (lu par config.py)
procedure CurStepChanged(CurStep: TSetupStep);
begin
  if CurStep = ssPostInstall then
    SaveStringToFile(ExpandConstant('{app}\edition.txt'), '{#Edition}', False);
#ifdef Pobe
    SaveStringToFile(ExpandConstant('{app}\cs_pobe.txt'), '1', False);
#endif
end;
#endif
