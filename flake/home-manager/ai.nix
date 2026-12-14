{ pkgsUnstable, ... }:
let
  llama-cpp-cuda = pkgsUnstable.llama-cpp.override {
    cudaSupport = true;
  };
in
{
  home.packages = [
    llama-cpp-cuda
    pkgsUnstable.llama-swap
    pkgsUnstable.huggingface-cli
    pkgsUnstable.pi-coding-agent
  ];
}
