{ pkgs, inputs, lib, ... }:

{
  services.llama-cpp = {
    enable = true;
    package = inputs.llama-cpp.packages.${pkgs.stdenv.hostPlatform.system}.vulkan;
    settings = {
      model = "/local_ai/qwen4-35b-a3b/Qwen4-35B-A3B-Q8_0-00001-of-00002.gguf";
      host = "0.0.0.0";
      port = 8080;
      fit = "on";
      ctx-size = 65536;
      cache-type-k = "q8_0";
      cache-type-v = "q8_0";
      jinja = true;
      flash-attn = "on";
      temperature = 1.0;
      spec-type = "draft-mtp";
      spec-draft-n-max = 1;
    };
  };
  systemd.services.llama-cpp = {
    wantedBy = lib.mkForce [ ];
    restartIfChanged = false;
  };
}