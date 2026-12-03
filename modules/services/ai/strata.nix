{ lib, ... }:

let
  strataBin = "/home/niximkopf/.local/bin/strata";

  modelPath = "/local_ai/qwen3.8-Flash-Next/Qwen3.8-Flash-Next-UD-IQ4_XS-00001-of-00004.gguf";
in
{
  environment.localBinInPath = true;

  systemd.services.strata = {
    description = "strata-server";
    wantedBy = lib.mkForce [ ];
    after = [ "network.target" ];
    restartIfChanged = false;

    conflicts = [ "llama-cpp.service" ];

    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      User = "niximkopf";
      TimeoutStartSec = "15min";

      ExecStart = lib.concatStringsSep " " [
        strataBin
        "launch"
        "--model-path"
        modelPath
        "--context 128k"
        "--access local"
        "--port 18500"
        "--restart"
        "--yes"
        "--no-tui"
      ];

      ExecStop = "${strataBin} launch --stop";
    };
  };
}