# Segment 5: Treasure Hunt Alignment Brief (15:50 – 16:20 · Khemin)

**Duration:** 30 minutes (attendee hands-on capstone)  
**Format:** Self-contained file workspace / puzzle where attendees use Linux commands to find clues or flags.

This checklist documents **exactly what attendees were taught in Segments 1–3** before the Treasure Hunt begins so Khemin's clues match their skill set without dead-ends.

---

## Skills Covered Before 15:50 (Safe to Require)

- **Navigation & Listing:**
  - `pwd`, `cd` (including `~`, `..`, relative/absolute paths)
  - `ls`, `ls -la` (spotting hidden `.dotfiles` and `.hidden_dirs`)
- **Reading & Searching:**
  - `cat`, `head`, `tail`, `less` (`/` search, `q` quit)
  - `grep "pattern" file` (and `grep -r` if hinted, or `cat file | grep ...`)
  - `find <dir> -name "*.ext"`
  - Pipes `|` (e.g. chaining `cat` / `find` / `grep`)
- **File Manipulation & Editing:**
  - `mkdir -p`, `touch`, `cp`, `mv`
  - `nano` (`Ctrl+O` save, `Ctrl+X` exit)
- **Permissions & Execution:**
  - `ls -l` (spotting missing `x` permission)
  - `chmod +x <script>` and running `./script.sh`
- **Process & Environment Basics:**
  - `Ctrl+C`, `echo $VAR` / `env`, `source`

---

## Commands NOT Covered (Avoid Requiring Without a Hint)

- `awk`, `sed`, `jq`, advanced regex (`grep -P` / extended capture groups)
- Octal permissions (`chmod 754`) — stick to `chmod +x`
- `tar` / `unzip` flags (unless pre-extracted or exact flag is given in the clue)
- `vim` / `emacs` (attendees only know `nano`)
- `git log` / `git checkout` (unless explicitly stated as a Session 1 callback)

---

## Suggested Walkie-Flavored Puzzle Ideas (Optional)

1. **Hidden dotfile:** Clue hidden inside a `.hidden_sensor.yaml` file (requires `ls -la` or `find`).
2. **Noisy log:** A 500-line `robot.log` with one `[FLAG]` or `[CRITICAL]` line (requires `grep`).
3. **Locked script:** A `unlock_next.sh` script without execute permission (requires `chmod +x` + `./unlock_next.sh`).
4. **Workspace jump:** Deep nested directory (`sector_a/sub_3/...`) found via `find` rather than manual `cd` guessing.
