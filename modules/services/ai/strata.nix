/*{ appimageTools, fetchurl }:

let
  version = "0.2.23";
  src = fetchurl {
    url = "https://github.com/Niko1221/Strata/releases/download/v${version}/Strata-${version}-linux-x86_64.AppImage";
    hash = "sha256-M1yaJCzImye6jHbpqM7rvHpPqISpn4cBJl5leaFnBAk=";
  };
in
appimageTools.wrapType2 {
  pname = "strata";
  inherit version src;
  extraPkgs = pkgs: [ pkgs.libgpg-error ];
}*/

{ lib, ... }:

let
  # ANNAHME: Pfad zum Terminal-Programm "strata" (nicht zur Desktop-App!).
  # Nach der Installation prüfen mit:  type -a strata
  strataBin = "/home/niximkopf/.local/bin/strata";

  # ANNAHME: Ordner mit deinen vorhandenen Modelldateien (ein Ordner mit
  # Teilen oder eine einzelne .gguf). Anpassen.
  modelPath = "/local_ai/inkling-2-mini/Inkling-2-Mini-UD-Q8_K_XL.gguf";
in
{
  systemd.services.strata = {
    description = "strata-server";
    wantedBy = [ "multi-user.target" ];
    after = [ "network.target" ];

    conflicts = [ "llama-cpp.service" ];

    serviceConfig = {
      # "strata launch --no-tui" startet den Server im Hintergrund und kehrt
      # sofort zurück. Darum oneshot + RemainAfterExit: der Dienst gilt als
      # aktiv, solange Strata läuft, und beim Stoppen ruft systemd --stop auf.
      Type = "oneshot";
      RemainAfterExit = true;
      User = "niximkopf";
      TimeoutStartSec = "15min"; # beim allerersten Start lädt Strata evtl. die Engine nach

      ExecStart = lib.concatStringsSep " " [
        strataBin
        "launch"
        "--model-path"
        modelPath
        "--context"
        "128k"
        "--access"
        "local"
        "--port"
        "18500"
        "--restart"
        "--yes"
        "--no-tui"
      ];

      ExecStop = "${strataBin} launch --stop";
    };

    # Optional, falls du später einen API-Key willst (z. B. bei --access lan):
    # 1. Datei /etc/strata.env mit der Zeile  STRATA_API_KEY=...  anlegen
    #    (Besitzer root, Gruppe users, Rechte 0640)
    # 2. serviceConfig.EnvironmentFile = "/etc/strata.env";
    # 3. in ExecStart zusätzlich "--api-key-env" "STRATA_API_KEY" ergänzen.
  };
}