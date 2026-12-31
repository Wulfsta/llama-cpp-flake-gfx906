# Nix flake to build patched llama-cpp with solospec for gfx906

## Instructions

dflash:
```
llama-server --hf-repo unsloth/Muse-Glimmer-1.5-30B-GGUF:UD-IQ3_XXS \
  -b 256 -ub 256 \
  -ctk q4_1 -ctv q4_1 \
  --cache-type-k-swa f16 \
  --cache-type-v-swa f16 \
  -ngl 99 \
  -fa on \
  --spec-type draft-dflash2 \
  --spec-draft-n-max 3 \
  --spec-draft-n-ubatch 128 \
  -fit off \
  -c 327680 \
  -np 2 \
  --kv-unified \
  --port 8000 \
  --image-min-tokens 1024 \
  --no-mmproj-offload \
  --backend-sampling \
  -t 8 -tb 8 \
  -lv 3
```

solospec:
```
llama-server --hf-repo unsloth/Muse-Glimmer-1.5-30B-GGUF:UD-Q4_K_XL \
  -b 256 -ub 256 \
  -ctk q4_1 -ctv q4_1 \
  --cache-type-k-swa f16 \
  --cache-type-v-swa f16 \
  -ngl 99 \
  -fa on \
  --spec-type solospec \
  --spec-draft-model ~/.cache/huggingface/hub/models--oneiron-dev--Muse-Glimmer-1.5-30B-SoloSpec-GGUF/snapshots/0ed8f3d8ac22e8ccd09a7c118a5c1c4825c4f8d7/Muse-Glimmer-1.5-30B-SoloSpec-F16.gguf \
  --spec-draft-n-max 2 \
  --spec-draft-n-ubatch 128 \
  -fit off \
  -c 196608 -np 1 \
  --port 8000 \
  --image-min-tokens 1024 \
  --no-mmproj-offload \
  --backend-sampling \
  -t 8 -tb 8 \
  -lv 3
```

no drafter:
```
llama-server --hf-repo unsloth/Muse-Glimmer-1.5-30B-GGUF:UD-IQ3_XXS \
  -b 256 -ub 256 \
  -ctk q4_1 -ctv q4_1 \
  --cache-type-k-swa f16 \
  --cache-type-v-swa f16 \
  -ngl 99 \
  -fa on \
  -fit off \
  -c 589824 \
  -np 4 \
  --kv-unified \
  --port 8000 \
  --image-min-tokens 1024 \
  --no-mmproj-offload \
  --backend-sampling \
  -t 8 -tb 8 \
  -lv 3
```
