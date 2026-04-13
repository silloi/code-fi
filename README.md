# code-fi

A Claude Code plugin that auto-plays lofi BGM during AI coding sessions. Music starts when you submit a prompt and stops when the agent completes its task or waits for your input.

Default stream: [Lofi Girl - lofi hip hop radio](https://www.youtube.com/watch?v=jfKfPfyJRdk)

## Prerequisites

```bash
brew install mpv yt-dlp
```

mpv plays audio-only in the background — no browser, no GUI, no authentication required.

## Installation

```
/plugin marketplace add silloi/code-fi
/plugin install lofi@code-fi
```

Once installed, BGM plays automatically. No further configuration needed.

## Configuration

Edit `config.json` to change the stream URL:

```json
{
  "url": "https://www.youtube.com/watch?v=jfKfPfyJRdk"
}
```

Any YouTube URL works — live streams, playlists, or individual videos.

## How it works

| Hook event | Action |
|-----------|--------|
| `UserPromptSubmit` | Start BGM |
| `Stop` | Stop BGM |
| `Notification` | Stop BGM (waiting for permission or plan approval) |

## Supported platforms

- macOS (tested)
- Linux (mpv and yt-dlp are cross-platform)

## License

MIT
