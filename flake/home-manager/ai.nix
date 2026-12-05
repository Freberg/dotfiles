{ pkgsUnstable, ... }:
{
  home.packages = with pkgsUnstable; [
    pi-coding-agent
  ];
  services.ollama = {
    package = pkgsUnstable.ollama;
    enable = true;
    acceleration = "cuda";
    environmentVariables = {
      OLLAMA_KV_CACHE_TYPE = "q8_0";
      OLLAMA_FLASH_ATTENTION = "1";
    };
  };
}
