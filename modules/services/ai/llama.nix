{ pkgs, inputs, lib, ... }:

{
  services.llama-cpp = {
    enable = true;
    package = inputs.llama-cpp.packages.${pkgs.stdenv.hostPlatform.system}.rocm;
    /*settings = {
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
    };*/
    settings = {
      model = "/local_ai/qwen4-35b-a3b/Qwen4-35B-A3B-Q8_0-00001-of-00002.gguf";
      host = "0.0.0.0";
      port = 8080;
      device = "ROCm0";
      n-gpu-layers = 99;
      fit = "off";
      cpu-moe = true;
      moe-cache-mib = 9216;
      moe-cache-cpu-share = 0;
      load-mode = "mmap";
      lazy-mode = "on";
      override-tensor = "per_layer_token_embd=CPU";
      ctx-size = 65536;
      parallel = 1;
      flash-attn = "on";
      ubatch-size = 2048;
      batch-size = 2048;
      jinja = true;
      spec-type = "draft-mtp";
      spec-draft-n-max = 2;
    };

  };
  systemd.services.llama-cpp = {
    wantedBy = lib.mkForce [ ];
    restartIfChanged = false;
  };
}