{ pkgs, ... }:

{
    services.speech = {
        enable = true;
        port = 8880;
        model = "qwen3-tts-1.7b";
    };
}