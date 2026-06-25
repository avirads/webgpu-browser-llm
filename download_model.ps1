$baseUrl = "https://huggingface.co/onnx-community/gemma-4-E2B-it-ONNX/resolve/main"
$destDir = "public/models/gemma-4-e2b-it"

# Top-level config / tokenizer files
$files = @(
    "config.json",
    "generation_config.json",
    "tokenizer.json",
    "tokenizer_config.json",
    "preprocessor_config.json",
    "processor_config.json",
    "chat_template.jinja"
)

# Text-only decoder + token embedding weights (q4f16).
# NOTE: this model is multimodal ("any-to-any"). We intentionally skip
# vision_encoder*/audio_encoder* files since this demo only exercises text chat.
$onnxFiles = @(
    "decoder_model_merged_q4f16.onnx",
    "decoder_model_merged_q4f16.onnx_data",
    "embed_tokens_q4f16.onnx",
    "embed_tokens_q4f16.onnx_data"
)

New-Item -ItemType Directory -Force -Path $destDir | Out-Null
New-Item -ItemType Directory -Force -Path "$destDir/onnx" | Out-Null

foreach ($file in $files) {
    echo "Downloading $file..."
    Invoke-WebRequest -Uri "$baseUrl/$file" -OutFile "$destDir/$file"
}

foreach ($file in $onnxFiles) {
    echo "Downloading onnx/$file..."
    Invoke-WebRequest -Uri "$baseUrl/onnx/$file" -OutFile "$destDir/onnx/$file"
}

echo "All downloads complete!"
echo "NOTE: Gemma 4 E2B uses a large (262K) vocabulary, so embed_tokens_q4f16.onnx_data"
echo "is multiple GB even quantized - expect a larger download than the previous Qwen model."
