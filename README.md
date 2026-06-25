# json-java-coder

This setup creates a local Ollama custom model named `json-java-coder` for converting JSON workflow/configuration input into Java code output.

This is not fine-tuning. It does not train or modify the base model weights. It creates a custom Ollama model wrapper around `qwen2.5-coder:7b` with fixed system instructions and deterministic generation parameters, so you do not need to repeat the same instructions every time.

The model runs locally through normal Ollama CLI commands. This project does not use the Ollama HTTP API, Python, or `localhost:11434`.

## Files

- `Modelfile` defines the custom Ollama model wrapper.
- `examples/input.json` contains a sample JSON workflow/configuration.
- `scripts/create_model.bat` creates the custom model on Windows.
- `scripts/create_model.sh` creates the custom model on Linux/macOS.
- `scripts/run_sample.bat` opens the custom model chat on Windows.
- `scripts/run_sample.sh` opens the custom model chat on Linux/macOS.

## Prerequisite

Install Ollama, then pull the base model:

```sh
ollama pull qwen2.5-coder:7b
```

## Create the Custom Model

### Windows Command Prompt

```bat
ollama create json-java-coder -f Modelfile
```

Or run:

```bat
scripts\create_model.bat
```

### Linux/macOS

```sh
ollama create json-java-coder -f Modelfile
```

Or run:

```sh
chmod +x scripts/create_model.sh scripts/run_sample.sh
./scripts/create_model.sh
```

## Run the Custom Model

### Interactive CLI

```sh
ollama run json-java-coder
```

Paste a JSON workflow/configuration when prompted. The model should output Java code only.

### Open the Chat With a Script

Windows Command Prompt:

```bat
scripts\run_sample.bat
```

Linux/macOS:

```sh
./scripts/run_sample.sh
```

These scripts do not read from `examples/input.json`. They only open the local Ollama chat for `json-java-coder`, where you can paste your own JSON input.

## Change the Custom Model Name

To use a different custom model name, replace `json-java-coder` in:

- the `ollama create` command
- `scripts/create_model.bat`
- `scripts/create_model.sh`
- `scripts/run_sample.bat`
- `scripts/run_sample.sh`

For example:

```sh
ollama create my-java-generator -f Modelfile
ollama run my-java-generator
```
