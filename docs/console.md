# Console

`` ` `` opens and closes it, `bind <key> toggleconsole` gives it another key. It takes commands and variables, several on a line with `;` between them, and it completes their names.

| Typed | What it does |
|---|---|
| `help`, `help <name>` | all commands and variables, or one |
| `find <text>` | those with the text in their name or description |
| `<variable>` | shows it, an on/off one is switched |
| `<variable> <value>` | sets it |
| `toggle <variable>` | between 0 and 1 |
| `reset <variable>` | back to its default |
| `alias <name> "<commands>"` | a name for a few commands |
| `alias`, `alias <name>`, `unalias <name>` | shows them all or one, removes one |
| `exec <file>` | runs a file's commands |
| `clear` | clears the output |

`bind` and the rest of the keys' commands are in [binds.md](binds.md).

## Files

They are in `GTA San Andreas User Files` in your documents, plain text with a command on each line. A line that starts with `//` is a comment.

| File | What it's for |
|---|---|
| `console.cfg` | the variables, the aliases and the binds. It runs at the start, and the game writes it over at every change, so your own lines don't stay in it |
| `autoexec.cfg` | yours: it runs once, when the game has loaded. The game never writes it |
| any other `.cfg` | runs with `exec <file>` |

Without `console.cfg` everything is at its default, and the keys come from `gta_sa.set` if there is one. The rest of the menu's settings (the volumes, the resolution, the language, the mouse) are still in `gta_sa.set`.

## Variables

The names' beginnings tell what they are about:

| Name | About |
|---|---|
| `cl_` | the client |
| `r_` | graphics |
| `snd_` | sound |
| `vid_` | the window |
| `con_` | the console's window |
| `dbg_` | debugging, most are only in the Debug and Mixed builds |

`find r_` lists the graphics', and so on. `help <name>` shows a variable's values and default.

| Variable | What it does |
|---|---|
| `cl_showfps` | fps counter |
| `cl_multiprocess` | lets several copies of the game run at once |
| `cl_reflex` | NVIDIA Reflex |
| `cl_charset` | the charset of the servers' texts |
| `cl_remote_tickrate` | how often a second the remote players are updated |
| `vid_windowed`, `vid_borderless`, `vid_topmost` | the window |
| `dbg_overlay` | frame times, memory, pools, culling |

The graphics' and the sound's are the ones of the F11 menu.

## Aliases

```
alias quiet "snd_reverb 0; snd_echo 0"
quiet
```

An alias may run others, up to 8 deep. What follows its name goes to the end of its last command. It can't have the name of a command or a variable.

A `+` and a `-` alias make a pair for a key, see [binds.md](binds.md).
