{ lib, ... }:

let
  strataBin = "/home/niximkopf/.local/bin/strata";

  qwen    = "/local_ai/qwen4-35b-a3b/Q3/Qwen4-35B-A3B-GSQ-RCO-IQ3_XXS-00001-of-00002.gguf";
  hy4     = "/local_ai/hy4-flash/Hy4-Flash-SQ-64.strata";
  inkling = "/local_ai/inkling-2-mini/Inkling-2-Mini-SQ-10.strata";
in
{
  environment.localBinInPath = true;

  systemd.services.qwen = {
    description = "qwen-server";
    wantedBy = lib.mkForce [ ];
    after = [ "network.target" ];
    restartIfChanged = false;

    conflicts = [ 
      "llama-cpp.service" 
      "hy4.service" 
      "inkling.service" 
      ];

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

  systemd.services.hy4 = {
    description = "hy4-server";
    wantedBy = lib.mkForce [ ];
    after = [ "network.target" ];
    restartIfChanged = false;

    conflicts = [ 
      "llama-cpp.service" 
      "qwen.service" 
      "inkling.service" 
      ];

    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      User = "niximkopf";
      TimeoutStartSec = "15min";

      ExecStart = lib.concatStringsSep " " [
        strataBin
        "launch"
        "--model-path"
        hy4
        "--context 128k"
        "--access lan"
        "--no-api-key"
        "--port 18500"
        "--restart"
        "--yes"
        "--no-tui"
        "--family hy4-flash"
        "--model SQ-64"
      ];

      ExecStop = "${strataBin} launch --stop";
    };
  };

  systemd.services.inkling = {
    description = "inkling-server";
    wantedBy = lib.mkForce [ ];
    after = [ "network.target" ];
    restartIfChanged = false;

    conflicts = [ 
      "llama-cpp.service" 
      "hy4.service" 
      "qwen.service" 
      ];

    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      User = "niximkopf";
      TimeoutStartSec = "15min";

      ExecStart = lib.concatStringsSep " " [
        strataBin
        "launch"
        "--model-path"
        inkling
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
