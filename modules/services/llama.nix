{ pkgs, ... }:

{
  services.llama-cpp = {
    enable = true;
    package = pkgs.llama-cpp.override { vulkanSupport = true; };
    settings = {
      model = "/local_ai/qwen3.6/Qwen3.6-35B-A3B-UD-Q8_K_XL.gguf";
      host = "0.0.0.0";
      port = 8080;
      fit = "on";
      n-cpu-moe = 30;
      ctx-size = 131072;
      cache-type-k = "q8_0";
      cache-type-v = "q8_0";
      jinja = true;
      flash-attn = "on";
    };
  };
}