{ pkgs, inputs, lib, ... }:

{
  services.llama-cpp = {
    enable = true;
    package = inputs.llama-cpp.packages.${pkgs.stdenv.hostPlatform.system}.vulkan;
    settings = {
      model = "/local_ai/qwen4-35b-a3b/Q3/Qwen4-35B-A3B-GSQ-RCO-IQ3_XXS-00001-of-00002.gguf";
      host = "0.0.0.0";
      port = 8080;
      fit = "off";
      n-gpu-layers = 99;
      ctx-size = 131072;
      #cache-type-k = "q8_0";
      #cache-type-v = "q8_0";
      jinja = true;
      flash-attn = "on";
      temperature = 1.0;
      spec-type = "draft-mtp";
      spec-draft-n-max = 1;
      reasoning-effort = "xhigh";
    };
  };
  systemd.services.llama-cpp = {
    wantedBy = lib.mkForce [ ];
    restartIfChanged = false;
  };
}