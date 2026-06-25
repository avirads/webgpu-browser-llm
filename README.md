# Gemma 4 E2B WebGPU + Three.js

A fully in-browser AI chat interface powered by **Gemma 4 E2B**, running entirely client-side via **WebGPU**, with a 3D, glassmorphic UI built with **Three.js** (`CSS3DRenderer` for the chat panel + a `WebGLRenderer` particle background).

No server, no API key, no data leaving the browser — model weights download once and run locally on your GPU.

> **⚠️ Model provenance notice**
> This project was built per request to target `google/gemma-4-E2B` /
> `onnx-community/gemma-4-E2B-it-ONNX`. At the time of writing, this model
> could **not** be independently verified against reliable sources — there is
> no well-known "Gemma 4" family, the listed benchmark ("AIME 2026") is
> oddly future-dated, and its specs closely mirror the real, verified
> **Gemma 3n E2B**. It's possible this is a legitimate but very new/obscure
> release, a community re-upload, or a fabricated/mislabeled model card.
> If `onnx-community/gemma-4-E2B-it-ONNX` fails to load for you, the most
> likely working substitute is the verified model
> [`onnx-community/gemma-3n-E2B-it-ONNX`](https://huggingface.co/onnx-community/gemma-3n-E2B-it-ONNX) —
> swap the `MODEL_ID` in `src/worker.ts` to switch.

## Features

- **100% client-side inference** — powered by [Transformers.js](https://huggingface.co/docs/transformers.js) v4 + WebGPU, no backend required
- **3D glass UI** — chat panel rendered as a `CSS3DObject` inside a Three.js scene, layered over an animated particle field
- **Streaming responses** — token-by-token output with live tokens/sec readout
- **Thinking-mode aware** — parses both Gemma's `<|channel>thought ... <channel|>` and Qwen-style `<think>...</think>` reasoning blocks (thinking mode is off by default; flip `enable_thinking` in `src/worker.ts` to turn it back on)
- **Persistent local cache** — model weights are cached via the browser's Cache API after first load
- **Copy / download / clear chat** controls built into the interface
- **GitHub Pages deploy workflow** included out of the box

## Requirements

- A browser with WebGPU support (recent Chrome/Edge on desktop; check [caniuse.com/webgpu](https://caniuse.com/webgpu))
- A GPU with enough VRAM for a ~2B-class multimodal model in 4-bit/q4f16 (4GB+ recommended)
- Node.js 20+ for local development

## Getting Started

```bash
# Install dependencies
npm install

# (Optional) Pre-download model weights for local dev instead of fetching from the Hub
./download_model.ps1

# Start the dev server
npm run dev

# Build for production
npm run build
```

On first run in production mode, the app streams the model weights directly from the Hugging Face Hub (`onnx-community/gemma-4-E2B-it-ONNX`) and caches them in the browser. In development mode it looks for weights under `public/models/` (see `download_model.ps1`).

## Tech Stack

- [Transformers.js](https://huggingface.co/docs/transformers.js) `^4.2.0` — in-browser model loading & inference (`AutoModelForImageTextToText` text path, WebGPU backend, q4f16 quantization)
- [Three.js](https://threejs.org/) `^0.184.0` — 3D scene, particle background, `CSS3DRenderer`/`CSS3DObject` for the chat panel
- [Vite](https://vitejs.dev/) `^8.1.0` + [TypeScript](https://www.typescriptlang.org/) `^6.0.3` — build tooling
- [onnx-community/gemma-4-E2B-it-ONNX](https://huggingface.co/onnx-community/gemma-4-E2B-it-ONNX) — ONNX export used for in-browser inference (text-only path; vision/audio encoder shards are skipped)

## Model Notes

This demo only exercises the **text** path of Gemma 4 E2B, which is reported as a multimodal ("any-to-any") model. The vision/audio encoder weight files are intentionally excluded from `download_model.ps1` to keep the download size reasonable — only `decoder_model_merged_q4f16` and `embed_tokens_q4f16` (plus their `.onnx_data` shards) are fetched. Gemma's large (262K) vocabulary makes `embed_tokens` multi-GB even at q4f16, so expect a larger first-load download than typical smaller-vocab models.

## License

ISC
