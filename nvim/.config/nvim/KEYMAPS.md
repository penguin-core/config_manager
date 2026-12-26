# Neovim keymaps

Quick reference for the keymaps I use the most. Forgot one? `Space s k` searches all of them.

**How to remember them**

- `g` + key: work on code
- `]` / `[` + key: go to the next / previous thing
- `Space` + key: everything else

**Start with these six**

| Key           | What it does                   |
| ------------- | ------------------------------ |
| `Space s f`   | search files                   |
| `Space s g`   | search text in the project     |
| `Space Space` | open buffers                   |
| `gd`          | go to definition               |
| `K`           | show documentation             |
| `gl`          | jump to any text on the screen |

## Space: the second key is the topic

```text
Space
├─ Space  open buffers           ├─ e  full error message
├─ /      search in this file    ├─ f  format file or selection
├─ -      file explorer
│
├─ s  SEARCH                     ├─ g  GIT
│  ├─ f  files                   │  ├─ p  preview change
│  ├─ g  text in project (grep)  │  ├─ s  stage / unstage
│  ├─ w  word under cursor       │  ├─ r  reset change
│  ├─ o  old (recent) files      │  ├─ b  blame this line
│  ├─ s  symbols in this file    │  ├─ B  blame every line
│  ├─ S  symbols in project      │  └─ d  show deleted lines
│  ├─ d  diagnostics (errors)    │
│  ├─ t  todo comments           ├─ d  DEBUG
│  ├─ k  keymaps                 │  ├─ b  breakpoint
│  ├─ h  help                    │  ├─ c  start / continue
│  ├─ c  all search commands     │  ├─ r  restart
│  └─ r  resume last search      │  ├─ q  quit
│                                │  └─ v  show / hide view
└─ t  TOGGLE                     │
   ├─ d  diagnostics             └─ while debugging:
   ├─ f  format on save             ↓  next line
   ├─ c  code context               →  into function
   ├─ m  markdown view              ←  out of function
   └─ q  quickfix list
```

## g: work on code

**Go to**

| Key   | What it does                             |
| ----- | ---------------------------------------- |
| `gd`  | **d**efinition                           |
| `grr` | **r**eferences                           |
| `gri` | **i**mplementations                      |
| `grt` | **t**ype definition                      |
| `gl`  | any text on the screen (go to **l**abel) |
| `K`   | documentation (press again to go inside) |

**Change**

| Key      | What it does                            |
| -------- | --------------------------------------- |
| `grn`    | re**n**ame                              |
| `gra`    | code **a**ction (quick fixes)           |
| `gcc`    | **c**omment the line                    |
| `gc`     | **c**omment the selection               |
| `gsaiw"` | **s**urround: **a**dd `"` around a word |
| `gsd"`   | **s**urround: **d**elete `"`            |
| `gsr"'`  | **s**urround: **r**eplace `"` with `'`  |

## ] next, [ previous

| Key         | Next / previous                 |
| ----------- | ------------------------------- |
| `]f` / `[f` | **f**unction                    |
| `]c` / `[c` | git **c**hange                  |
| `]d` / `[d` | **d**iagnostic (error, warning) |
| `]q` / `[q` | **q**uickfix item               |
| `]b` / `[b` | **b**uffer                      |

## Select code

| Key                   | What it does                    |
| --------------------- | ------------------------------- |
| `Enter`               | select, press again to grow     |
| `Backspace`           | shrink the selection            |
| `af` / `if`           | around / inside a **f**unction  |
| `ac` / `ic`           | around / inside a **c**lass     |
| `aa` / `ia`           | around / inside an **a**rgument |
| `J` / `K` (selection) | move the lines down / up        |

Combine the `a` and `i` ones with `d`, `c`, `y` or `v`: `daf` deletes a function, `cia` changes an
argument.

## Windows

| Key                  | What it does                                  |
| -------------------- | --------------------------------------------- |
| `Ctrl-h` `j` `k` `l` | go to the left / lower / upper / right window |
| `Esc`                | close popups and clear the search highlight   |

## While typing

| Key                 | What it does                                     |
| ------------------- | ------------------------------------------------ |
| `Ctrl-n` / `Ctrl-p` | next / previous suggestion                       |
| `Ctrl-y`            | accept the suggestion (**y**es)                  |
| `Ctrl-e`            | close the suggestions                            |
| `Ctrl-s`            | show the arguments of a function (**s**ignature) |
| `Tab` / `Shift-Tab` | next / previous field of a snippet               |

## Inside plugins

| Where         | Key      | What it does                                   |
| ------------- | -------- | ---------------------------------------------- |
| Search window | `Ctrl-q` | send all results to the quickfix list          |
| Search window | `F1`     | show all the keys                              |
| File explorer | `Enter`  | open the file or folder                        |
| File explorer | `-`      | go to the parent folder                        |
| File explorer | `:w`     | apply the changes (names are edited like text) |
| File explorer | `q`      | close                                          |
| File explorer | `g?`     | show all the keys                              |

`:Wnf` saves a file once without formatting it.

## Easy to mix up

| Key         | What it does                    |
| ----------- | ------------------------------- |
| `gd`        | go to definition                |
| `Space g d` | show the lines deleted in git   |
| `gs`        | surround (add, delete, replace) |
| `Space g s` | stage a git change              |
| `Space s s` | search symbols in this file     |
