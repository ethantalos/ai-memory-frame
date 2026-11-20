# Setup

Written for Claude. Work through it top to bottom on this device. It is safe to
run again: skip any step that is already done, and look at anything before you
change it. Before each step, tell the user in plain words what it will change.
The user does every sign-in themselves; never type a password for them.

What the user tells Claude to start:

- **First time:** "Clone Talos-Operations-LLC/ai-memory-frame from GitHub to a
  temp folder and follow its SETUP.md."
- **New device:** "Run `gh repo clone ai-memory ~/ai-memory`, then follow
  ~/ai-memory/SETUP.md."

## 1. Which case is this?

- **First time:** the user has no `ai-memory` repo of their own on GitHub yet.
- **New device:** they already have one. `gh repo view ai-memory` succeeds.

## 2. Check the tools

- `git --version` works.
- `git config --global user.name` and `git config --global user.email` both
  print something. If either is empty, ask the user what to use and set it;
  without them sync.sh cannot commit, and it fails silently.
- `gh auth status` shows the user signed in. If not, ask them to run
  `gh auth login` themselves and wait for them.
- On Windows, Git for Windows must be installed. Its Git Bash runs the
  `bash` commands below, and `~` means their user folder (C:\Users\<name>).

## 3. Get the repo to ~/ai-memory

If `~/ai-memory` already exists, check `git -C ~/ai-memory remote get-url origin`.
If it is their own `ai-memory` repo, run `git -C ~/ai-memory pull` and go to
step 4. If it is anything else, stop and ask.

- **First time:** confirm with the user that a private repo named `ai-memory`
  will be made in their GitHub account. Then, from their home folder:
  `gh repo create ai-memory --private --template Talos-Operations-LLC/ai-memory-frame --clone`
  Delete the temp copy of the frame afterwards.
- **New device:** `gh repo clone ai-memory ~/ai-memory`. With no owner given,
  gh uses the signed-in account.

## 4. Load the memory in every session

Open `~/.claude/CLAUDE.md`, creating it if missing. Make sure its first line is
this, and that it appears only once. Leave the rest of the file alone for now
(step 7 deals with it):

    @~/ai-memory/AGENTS.md

## 5. Sync hooks

Open `~/.claude/settings.json`, creating it as `{}` if missing. Add these two
hooks and keep every other setting and every hook already there. Skip either
one if a hook with the same command is already present.

```json
{
  "hooks": {
    "SessionStart": [
      { "hooks": [ { "type": "command", "shell": "bash", "command": "bash ~/ai-memory/sync.sh pull", "timeout": 15 } ] }
    ],
    "SessionEnd": [
      { "hooks": [ { "type": "command", "shell": "bash", "command": "bash ~/ai-memory/sync.sh push", "timeout": 30 } ] }
    ]
  }
}
```

The end hook needs its own timeout: without one, Claude Code gives it 1.5
seconds, too short for a push. Check the file is still valid JSON afterwards.

## 6. Projects

Each project gets a folder, `agents/<name>/`, with a `MEMORY.md` index.

- **First time:** ask which projects they work in. Use short lowercase folder
  names. For each, create `agents/<name>/MEMORY.md` with the same two lines
  as `agents/example/MEMORY.md`, with the project's name in the heading. Add
  a row to the "Where to save" table in AGENTS.md, like
  `| <Project> work | agents/<name>/ |`. Then delete `agents/example/` and its
  table row.
- **New device:** the folders already exist. Ask where each project's folder
  is on this device.

For each project folder on this device, add this key to
`<project folder>/.claude/settings.local.json`, keeping anything else in it.
If the file is new, its whole content is
`{ "autoMemoryDirectory": "~/ai-memory/agents/<name>" }`.

This points Claude's built-in memory for that project at the repo, instead of
a hidden folder that only this device has. `settings.local.json` belongs to
this device. If the project is a git repo, run
`git check-ignore -v .claude/settings.local.json` from inside the project
folder. If that prints nothing, add the line `.claude/settings.local.json` to
the project's `.git/info/exclude` and tell the user.

## 7. Move old memory in, then remove it

Claude may already have memory on this device outside the repo. Look in:

- `~/.claude/projects/*/memory/`: Claude's built-in memory, one folder per
  project. The folder name is the project's path with `/` and `.` turned into
  dashes. If you can't tell which project a folder belongs to, ask.
- `~/.claude/CLAUDE.md`: anything besides the line from step 4.
- `CLAUDE.local.md` in each project folder. A project's checked-in `CLAUDE.md`
  is that project's own rules; leave it alone.

Show the user a list of every old note and where it will go. Facts about them
and how they like to work go in `shared/about-me.md`, or their own note in
`shared/` if long. A project's facts go in `agents/<name>/`. Mark duplicates
and anything stale to drop. Never copy passwords, keys or client data into the
repo; point those out instead, and ask when unsure.

After the user says yes:

1. Copy each note into the repo and add it to the right index: a pointer line
   in that folder's MEMORY.md, or in SHARED.md (as an `@` line only if Claude
   needs it every session).
2. Run `bash ~/ai-memory/sync.sh push`, then check that
   `git -C ~/ai-memory status -sb` shows a clean tree not ahead of origin.
3. Only then delete what you moved: the old notes, that folder's old
   MEMORY.md, and the `memory/` folder if it is now empty. Keep everything
   else in `~/.claude/projects/`; it holds their chat history. Cut the moved
   lines from `~/.claude/CLAUDE.md`, keeping the line from step 4.

If nothing was found, say so.

## 8. About them (first time only)

Fill in `shared/about-me.md`: their name, their role, and how they like
answers. Ask only what step 7 didn't already answer.

## 9. Push and check

1. Run `bash ~/ai-memory/sync.sh push`. Then `git -C ~/ai-memory status -sb`
   should show a clean tree that is not ahead of origin. If it isn't, find out
   why (sync.sh hides its errors on purpose) and fix it.
2. Give the user a short list of every file you changed outside ~/ai-memory.
3. Tell them to start a new session and ask "what do you know about me?" The
   answer should come from `shared/about-me.md`.
