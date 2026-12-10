# Kokoro TTS. Model files are not in the repo (~325 MB); keep them in $KOKORO_DIR (default: ~).
kokoro() {
    local dir="${KOKORO_DIR:-$HOME}"
    kokoro-tts "$@" --model "$dir/kokoro-v1.0.onnx" --voices "$dir/voices-v1.0.bin"
}
