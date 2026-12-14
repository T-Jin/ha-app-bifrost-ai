# Bifrost AI Gateway for Home Assistant

A Home Assistant app (formerly called an add-on) repository that runs [Bifrost](https://github.com/maximhq/bifrost), an open-source LLM gateway. Bifrost gives you one OpenAI-compatible API in front of many model providers (OpenAI, Anthropic, Gemini, Ollama and others), with a web UI for keys, routing, fallbacks and request logs.

The main target is a Raspberry Pi 4B running Home Assistant OS, but any 64-bit Home Assistant OS or Supervised install works.

> This is a community packaging of Bifrost. It is not affiliated with or endorsed by Maxim, the makers of Bifrost.

## Apps in this repository

| App | Description |
| --- | --- |
| [Bifrost AI Gateway](bifrost) | Bifrost LLM gateway: web UI and API on port 8080 |

## Requirements

- Home Assistant OS or Supervised on **aarch64** (64-bit ARM, such as a Raspberry Pi 4 or 5) or **amd64**. The 32-bit ARM image of Home Assistant OS is not supported, because Bifrost publishes no 32-bit build.
- Port 8080 free on the host, or another host port chosen in the app's Network settings.

## Installation

1. In Home Assistant, go to **Settings → Apps → Install app**.
2. Open the **⋮** menu (top right), choose **Repositories**, and add:
   ```
   https://github.com/T-Jin/ha-app-bifrost-ai
   ```
3. Find **Bifrost AI Gateway** in the store and click **Install**. The first install builds the image on your device, which takes a few minutes on a Pi.
4. Optionally set the options below, then click **Start**.
5. Click **Open web UI**, or browse to `http://<home-assistant-host>:8080`.

## Configuration

| Option | Default | Description |
| --- | --- | --- |
| `log_level` | `info` | One of `debug`, `info`, `warn`, `error`. |
| `log_style` | `pretty` | `pretty` reads best in the app's Log tab; `json` suits log collectors. |
| `setup_token` | *(unset)* | Needed to put a login on the web UI. Bifrost asks for this token when you create the first admin account (Workspace → Config → Security). Without a login, anyone who can reach port 8080 can open the UI. |

Changes to options take effect after restarting the app.

### Data and backups

Bifrost keeps its data (`config.db`, `logs.db` and an optional `config.json`) in the app's own config folder. That folder is included in Home Assistant backups, and you can open it with the File editor or Samba apps (look for a folder ending in `_bifrost`). To manage the gateway from a file instead of the web UI, place a `config.json` there and restart the app. See the [Bifrost documentation](https://docs.getbifrost.ai) for its format.

## Using the gateway

Add your provider API keys in the web UI, then send requests to the gateway. Models are named `provider/model`:

```bash
curl -X POST http://<home-assistant-host>:8080/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{"model": "openai/gpt-4o-mini", "messages": [{"role": "user", "content": "Hello, Bifrost!"}]}'
```

For a drop-in replacement in apps that use an official SDK, point the SDK at the matching Bifrost path. For the OpenAI SDK that is `http://<home-assistant-host>:8080/openai`. The [integrations docs](https://docs.getbifrost.ai/integrations/openai-sdk) cover the other SDKs.

## How the app is built

Nothing is compiled on your device. The [Dockerfile](bifrost/Dockerfile) copies the prebuilt binary (web UI included) from the official multi-arch `maximhq/bifrost` image onto the Home Assistant Alpine base image. The [run.sh](bifrost/run.sh) start script reads the app options and launches Bifrost.

```
repository.yaml       Repository metadata read by the Supervisor
LICENSE               Apache-2.0 license for this repository's packaging
bifrost/
  config.yaml         App definition: version, ports, options, folder mapping
  Dockerfile          Image build
  run.sh              Start script
  icon.png            App store icon (official Bifrost website favicon)
```

### Updating to a new Bifrost release

Change the version in two places, keeping them in step, then push:

- `version` in [bifrost/config.yaml](bifrost/config.yaml), for example `"2.9.1"`
- `BIFROST_VERSION` in [bifrost/Dockerfile](bifrost/Dockerfile), for example `v2.9.1`

Home Assistant then offers the update on the app's page.

## License

The packaging in this repository (app definition, Dockerfile, start script) is
licensed under the [Apache License 2.0](LICENSE), Copyright 2026 TJ. Bifrost
itself, which the app packages, is developed by Maxim and also licensed under
Apache-2.0.

## Credits

[Bifrost](https://github.com/maximhq/bifrost) is developed by Maxim and licensed under Apache-2.0.

The app icon (`bifrost/icon.png`) is the official favicon from the Bifrost
website (getbifrost.ai), used here only to identify the software this app
packages. Bifrost and its logo are trademarks of Maxim; this repository is
not affiliated with or endorsed by Maxim.
