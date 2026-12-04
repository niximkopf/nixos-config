{ lib, ... }:

let
  strataBin = "/home/niximkopf/.local/bin/strata";

  qwen    = "/local_ai/qwen3.8-Flash-Next/Qwen3.8-Flash-Next-UD-IQ4_XS-00001-of-00004.gguf";
  hy4     = "/local_ai/hy4-flash/Hy4-Flash-SQ-64.strata";
  inkling = "/local_ai/inkling-2-mini/Inkling-2-Mini-SQv2-20.strata";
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
        qwen
        "--context 128k"
        "--access lan"
        "--no-api-key"
        "--port 18500"
        "--restart"
        "--yes"
        "--no-tui"
      ];

      ExecStop = "${strataBin} launch --stop";
    };
  };
}
