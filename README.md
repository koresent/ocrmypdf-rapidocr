# ocrmypdf-rapidocr

Custom `jbarlow83/ocrmypdf` container image with the built-in RapidOCR (ONNX Runtime) engine and pre-downloaded Russian/Cyrillic models.

## Usage

```bash
podman run --rm -i ghcr.io/koresent/ocrmypdf-rapidocr:latest \
  --ocr-engine rapidocr -l rus - - < input.pdf > output.pdf
```

The image is rebuilt weekly via GitHub Actions to track upstream `jbarlow83/ocrmypdf:latest`.
