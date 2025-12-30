# Vim Cheat Sheet 

Leader key: **Space**

---

## Files & Navigation

### Open project

```bash
vim .
```

### NERDTree

| Action                   | Key        |
| ------------------------ | ---------- |
| Toggle tree              | `Space e`  |
| Focus tree               | `Space ef` |
| Open file                | `Enter`    |
| Open in vertical split   | `s`        |
| Open in horizontal split | `i`        |
| Refresh                  | `r`        |
| Close tree               | `q`        |

---

## Windows (Splits)

| Action               | Key        |
| -------------------- | ---------- |
| Move left            | `Ctrl-w h` |
| Move down            | `Ctrl-w j` |
| Move up              | `Ctrl-w k` |
| Move right           | `Ctrl-w l` |
| Cycle windows        | `Ctrl-w w` |
| Close current window | `:q`       |
| Close others         | `:only`    |

---

## Fuzzy Finder (fzf)

| Action         | Key       |
| -------------- | --------- |
| Find files     | `Space f` |
| Switch buffers | `Space b` |
| Ripgrep search | `Space /` |
| Open selection | `Enter`   |
| Close fzf      | `Esc`     |

---

## Search

| Action          | Key        |
| --------------- | ---------- |
| Search in file  | `/pattern` |
| Next match      | `n`        |
| Previous match  | `N`        |
| Clear highlight | `Space h`  |

---

## Git

### Fugitive

| Action     | Command     |
| ---------- | ----------- |
| Git status | `:G`        |
| Commit     | `:G commit` |
| Push       | `:G push`   |
| Pull       | `:G pull`   |
| Blame      | `:G blame`  |

### GitGutter

| Action       | Command                 |
| ------------ | ----------------------- |
| Preview hunk | `:GitGutterPreviewHunk` |
| Stage hunk   | `:GitGutterStageHunk`   |
| Undo hunk    | `:GitGutterUndoHunk`    |
| Toggle signs | `:GitGutterToggle`      |

---

## LSP & Autocomplete (CoC)

| Action                | Key         |
| --------------------- | ----------- |
| Autocomplete next     | `Tab`       |
| Autocomplete previous | `Shift-Tab` |
| Go to definition      | `gd`        |
| Find references       | `gr`        |
| Hover docs            | `K`         |
| Rename symbol         | `Space rn`  |
| Code actions          | `Space ca`  |
| Next diagnostic       | `]g`        |
| Prev diagnostic       | `[g`        |

### CoC Commands

```vim
:CocInfo
:CocList extensions
:CocInstall coc-pyright
:CocUpdate
```

---

## Editing Helpers

### Commenting

| Action            | Key                |
| ----------------- | ------------------ |
| Comment line      | `gcc`              |
| Comment selection | `gc` (visual mode) |

### Surround

| Action          | Key     |
| --------------- | ------- |
| Add surround    | `ysiw"` |
| Change surround | `cs"'`  |
| Delete surround | `ds"`   |

### Auto Pairs

* Automatically inserts `() [] {} ""`

---

## Buffers & Tabs

### Buffers

| Action       | Key       |
| ------------ | --------- |
| List buffers | `Space b` |
| Next buffer  | `:bn`     |
| Prev buffer  | `:bp`     |
| Close buffer | `:bd`     |

### Tabs (rarely needed)

| Action   | Command   |
| -------- | --------- |
| New tab  | `:tabnew` |
| Next tab | `gt`      |
| Prev tab | `gT`      |

---

## Save / Quit

| Action              | Key       |
| ------------------- | --------- |
| Save                | `Space w` |
| Quit                | `Space q` |
| Save & quit         | `:wq`     |
| Quit without saving | `:q!`     |

---

## Plugin Management

```vim
:PlugInstall
:PlugUpdate
:PlugClean
:PlugStatus
```

---

## Daily Workflow (TL;DR)

1. `vim .`
2. `Space e` → browse files
3. `Space f` → open file
4. `Space /` → search project
5. `gd` → jump
6. `Space rn` → rename
7. `:G` → commit

---

## Mental Model

* **Window** = split
* **Buffer** = file
* **Tab** = window layout

Master windows + buffers and Vim becomes predictable.

