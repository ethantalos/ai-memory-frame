# AI memory

Notes your Claude reads at the start of every session and adds to as you work.
They live in your own private GitHub repo, so every device shares one memory.

Setting up, the first time or on a new device? Have Claude follow [SETUP.md](SETUP.md).

| Path | What it holds |
|---|---|
| AGENTS.md | The rules Claude loads every session |
| shared/ | Notes that apply everywhere (who you are, how you like to work); SHARED.md lists them |
| agents/&lt;project&gt;/ | One folder per project; its MEMORY.md lists the notes |
| sync.sh | Pulls when a session starts, commits and pushes when it ends |
| SETUP.md | One-time setup per device, written for Claude |

Never store passwords, keys, login files or client data here.
