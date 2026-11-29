{ pkgs, inputs, lib, ... }:

{
  services.llama-cpp = {
    enable = true;
    package = inputs.llama-cpp.packages.${pkgs.stdenv.hostPlatform.system}.vulkan;
    settings = {
      model = "/local_ai/inkling-2-mini/Inkling-2-Mini-UD-Q8_K_XL.gguf";
      host = "0.0.0.0";
      port = 8080;
      #fit = "on";
      n-cpu-moe = 20;
      ctx-size = 65536;
      cache-type-k = "q8_0";
      cache-type-v = "q8_0";
      jinja = true;
      flash-attn = "on";
    };
  };
  systemd.services.llama-cpp = {
    wantedBy = lib.mkForce [ ];
    restartIfChanged = false;
  };
}