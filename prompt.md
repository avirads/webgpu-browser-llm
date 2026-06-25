# Project Notes

This project upgrades and rebrands the original [qwen3.5-webgpu-threejs-demo](https://github.com/avirads/qwen3.5-webgpu-threejs-demo) from Qwen 3.5 0.8B to **Gemma 4 E2B**.

## Implementation inspiration

Same as the original project:

- [transformers.js-examples/qwen3-webgpu](https://github.com/huggingface/transformers.js-examples/tree/main/qwen3-webgpu)
- [webml-community/qwen3-webgpu](https://huggingface.co/spaces/webml-community/qwen3-webgpu)

The Three.js/CSS3D scene scaffolding, worker message protocol, and progress-tracking UI are carried over unchanged from that base; only the model loading (`src/worker.ts`) and model-specific UI copy (`index.html`, `src/main.ts`) were adapted for Gemma 4 E2B.

## What changed from the Qwen version

- **Model**: `onnx-community/Qwen3.5-0.8B-ONNX` (`AutoModelForCausalLM`) → `onnx-community/gemma-4-E2B-it-ONNX` (`AutoModelForImageTextToText`, text-only path)
- **Dependencies**: bumped `@huggingface/transformers` to `^4.2.0`, `three`/`@types/three` to `^0.184.0`, `vite` to `^8.1.0`, `typescript` to `^6.0.3`
- **Thinking tags**: UI now recognizes both Qwen's `<think>...</think>` and Gemma's `<|channel>thought ... <channel|>` formats
- **Branding**: title, header, and download filenames updated from Qwen → Gemma 4 E2B
- **Weight manifest**: `download_model.ps1` updated for Gemma's file layout (added `preprocessor_config.json`, `processor_config.json`, `chat_template.jinja`; vision/audio encoder shards explicitly excluded)
- **Bug fix**: corrected a pre-existing typo (`node-node-version` → `node-version`) in `.github/workflows/deploy.yml`

## Open question: model authenticity

`google/gemma-4-E2B` / `onnx-community/gemma-4-E2B-it-ONNX` could not be independently verified at build time. See the provenance notice at the top of `README.md` for details and a fallback suggestion (`onnx-community/gemma-3n-E2B-it-ONNX`, which is verified/real) if the targeted model turns out not to load.
