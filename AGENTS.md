# My memory

This repository is my memory for Claude. It lives at ~/ai-memory on every device.
Read it at the start of each session and keep it current as we work.

## At session start

1. The startup hook runs `bash ~/ai-memory/sync.sh pull`. If it did not, run it.
2. Read shared/SHARED.md and every note it lists with @.
3. Read the MEMORY.md for this project (table below), then the notes it lists
   that fit the task. Skip archive/ folders unless the task needs them.
4. Notes can be stale. Check a saved fact against the files before acting on it.

@shared/SHARED.md

## Where to save

| Context | Folder |
|---|---|
| About me, how I like to work, anything that applies everywhere | shared/ |
| Example project | agents/example/ |

Save a note when I correct you, state a preference or make a decision, or when
you learn something that will matter next time. One fact per file, plus a
one-line pointer in that folder's index (SHARED.md or MEMORY.md). Update an
existing note instead of writing a second one, and delete notes that turn out
wrong. If you can't tell which folder a note belongs in, ask me.

Never save passwords, API keys, login files, chat transcripts or client data.

## Sync

After changing anything here, run `bash ~/ai-memory/sync.sh push` in the same
turn. You don't need to ask first. This covers this repository only; every
other repository keeps its own commit and push rules.
