# Hermes-agent Docker Deployment Guide

This directory contains the configuration for running Hermes-agent using Docker.

## Configuration Files

- `docker-compose.yml`: Docker container configuration.
- `data/`: Persistent data such as settings, memory, and API keys.
- `setup.ps1`: PowerShell script for initial setup (configuring API keys and models).
- `chat.ps1`: PowerShell script to start interactive chat in the terminal.
- `run.ps1`: PowerShell script for background execution in Gateway mode (e.g., for bots).

## Usage

### 1. Setup
Run the following command only for the first time:

```powershell
.\setup.ps1
```

The setup wizard will appear. If you are using local Ollama, enter the following settings:

- **Provider**: `Ollama` or `OpenAI Compatible`
- **Base URL**: `http://host.docker.internal:11434/v1`
- **Model ID**: `gemma4:e4b`
- **API Key**: Leave blank (not required)

Once complete, settings will be saved in `./data/.env` or similar. Press `Ctrl+C` to exit.

> [!TIP]
> `host.docker.internal` is used to access Ollama running on the Windows host from inside the container.

### 2. Run (Gateway Mode)
After setup, start the agent in the background:

```powershell
.\run.ps1
```

The Gateway will listen on port `8642`.

### 3. Other Operations

- **Check Logs**:
  ```bash
  docker-compose logs -f
  ```
- **Stop**:
  ```bash
  docker-compose down
  ```
- **Chat Mode (CLI)**:
  To chat directly in the CLI:
  ```bash
  docker-compose run --rm hermes-agent chat
  ```

## Knowledge Management

Automated design and operational knowledge are managed under the `knowledge/` directory.

- Rules: `knowledge/RULES.md`
- Documentation: `knowledge/README.md`
- Templates: `knowledge/templates/`

## Project Management

Progress and tasks for active projects are managed under the `Projects/` directory.

- Documentation: `Projects/README.md`
- Templates: `Projects/templates/`
- Initial Project Example: `Projects/hermes-adoption/`
