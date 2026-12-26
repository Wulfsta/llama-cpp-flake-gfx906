{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
  };

  outputs =
    inputs@{ flake-parts, ... }:

    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];

      perSystem =
        {
          config,
          self',
          inputs',
          pkgs,
          system,
          ...
        }:
        let
          llama-cpp =
            (pkgs.llama-cpp.override {
              rocmSupport = true;
              rocmGpuTargets = [ "gfx906" ];
            }).overrideAttrs
              (oldAttrs: {
                version = "1.2.0";

                src = pkgs.fetchFromGitHub {
                  owner = "Wulfsta";
                  repo = "llama.cpp";
                  rev = "dc2d8b3fcbc3ca8782a5d83fefb46b479ce40867";
                  hash = "sha256-nj70OhepcEY7edVxGCwI53M9Tw6ntLMni9gYid1VHW0=";
                };

                #npmDepsHash = "sha256-DTRhawes52okfj8z8F5fhrU7KeAOUoxyAcb1xaaRyiw=";

                cmakeFlags = (oldAttrs.cmakeFlags or [ ]) ++ [
                  (pkgs.lib.cmakeFeature "GGML_CUDA_FA_QUANTS" "q4_0-q4_0;q4_1-q4_1;q8_0-q8_0;f16-f16;bf16-bf16;f8_e4m3-f8_e4m3")
                ];
              });
        in
        {
          packages.default = llama-cpp;

          devShells.default = pkgs.mkShell {
            buildInputs = with pkgs; [
              huggingface-cli
              llama-cpp
            ];
          };
        };
    };
}
