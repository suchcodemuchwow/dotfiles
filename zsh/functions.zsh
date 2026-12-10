# Kokoro TTS. Model files are not in the repo (~325 MB); they live in $KOKORO_DIR (default: ~/AI/models).
kokoro() {
    local dir="${KOKORO_DIR:-$HOME/AI/models}"
    kokoro-tts "$@" --model "$dir/kokoro-v1.0.onnx" --voices "$dir/voices-v1.0.bin"
}
