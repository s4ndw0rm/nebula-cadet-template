# 🛰️ Mission 02 — The Abandoned Server
**Lab 02 · Linux II** · Day 2 · ⏱️ ~60 min · 🏅 1000 pts

---

## 📡 Message from the Commander

> **From:** Cmdr. Amara Okafor, SOC Lead
> **To:** Cadets, Nebula SOC
>
> Good work yesterday. Officer Ruiz told me about the comms gateway **gw-03** waking up
> at 02:00 every night. Nobody on the night shift can explain it.
>
> Dante Moreau, one of our analysts, resigned a month ago. His server,
> **aurora-srv-moreau**, is still powered on. Before we shut it down, I want to know
> **what he left there and who is still using it**.
>
> Treat it like evidence: look, read, and change only what you must.
>
> — A. Okafor

## 🎯 Objectives

By the end of this mission you will be able to:

- Read the list of users in `/etc/passwd` and understand its fields
- Read and change file permissions (`ls -l`, `chmod`)
- Search the whole system for files (`find`) and silence errors (`2>/dev/null`)
- Search inside many files at once (`grep -r`, `-i`, `-v`) and chain commands with pipes (`|`)
- List and stop running processes (`ps`, `kill`)
- Read scheduled tasks (`cron`)

## 🚀 Launch

```bash
ctf update
ctf start lab02
```

Remember: you find flags **inside** the lab (`cadet@aurora-srv-moreau`) and submit them
**outside**, in your Codespace (`ctf submit ...`). A second terminal helps.

## 🧭 Field guide

**Reading permissions** with `ls -l` (CheatSheets Bk 1 · P.136):

```
-rw-r--r--  1  cadet  cadet  530  notes.txt
│└┬┘└┬┘└┬┘      │      │
│ │  │  │       owner  group
│ │  │  └── everyone else: r--  (read only)
│ │  └───── group:         r--  (read only)
│ └──────── owner:         rw-  (read + write)
└────────── - = file, d = folder
```

`r` = read · `w` = write · `x` = execute · `-` = not allowed

| Command | What it does | Example | CheatSheets |
|---|---|---|---|
| `chmod` | Change permissions | `chmod u+r file` (owner can read) · `chmod 644 file` | Bk 1 · P.137 |
| `find` | Search for files by name, owner... | `find / -name "*.log" -user root` | Bk 1 · P.171 |
| `2>/dev/null` | Throw error messages away | `find / -name x 2>/dev/null` | Bk 1 · P.196 |
| `grep` | Search text inside files | `grep -ri "word" folder/` · `grep -v "skip"` | Bk 1 · P.174 |
| `\|` (pipe) | Send one command's output to another | `ps aux \| grep bash` | Bk 1 · P.195 |
| `wc -l` | Count lines | `grep x file \| wc -l` | — |
| `ps aux` | List every running process | `ps aux \| grep sync` | Bk 1 · P.191 |
| `kill` | Stop a process by its PID | `kill 1234` | Bk 1 · P.193 |
| `cat /etc/passwd` | Accounts on the system | `grep root /etc/passwd` | Bk 1 · P.198 |
| `/etc/cron.d/` | Scheduled tasks | `cat /etc/cron.d/*` | Bk 1 · P.200 |

**Useful extras** (no challenge today, but good to know):

- `printenv` shows your **environment variables**; `echo $HOME` prints one (Bk 1 · P.144).
- `history` lists the commands you typed; `Ctrl+R` searches them (Bk 1 · P.155).
- `which ls` tells you where a command lives (Bk 1 · P.175).

**Reading a cron line** (Bk 1 · P.201):

```
 0   2   *   *   *    user    command
 │   │   │   │   └── day of week (0-6, * = every)
 │   │   │   └────── month
 │   │   └────────── day of month
 │   └────────────── hour (2 = 02:00)
 └────────────────── minute
```

## 🏁 Challenges

| ID | Challenge | Pts | Your mission |
|---|---|---|---|
| `lab02-1` | **Who Lived Here?** | 100 | Find out which accounts exist on this server. Moreau's account description hides a flag. |
| `lab02-2` | **Locked Drawer** | 100 | Moreau left you handover notes in `~/handover_from_moreau`, but you can't read them. |
| `lab02-3` | **Needle in the Haystack** | 150 | Somewhere on this server there is a forgotten `.bak` file that belongs to `moreau`. |
| `lab02-4` | **Loose Lips** | 150 | One of the 240 config files in `/srv/moreau/configs` has a real password in plain text. |
| `lab02-5` | **Runaway Process** | 200 | A program Moreau left is still running. Find it and stop it. *(task: see the hints)* |
| `lab02-6` | **Who Wakes the Gateway?** | 300 | Something on this server wakes **gw-03** at 02:00 every night. Find what runs it. |

Submit each flag from your Codespace:

```bash
ctf submit lab02-1 NEBULA{...}
```

> 💡 Stuck? `ctf hint lab02-4`. Hints are free; HQ only keeps count.

## 🧠 Debrief (think about it)

1. Why is a password written in a config file (challenge 4) a serious risk, even on an internal server?
2. When someone leaves the company, what should happen to their accounts, files and processes?
3. In challenge 5 you stopped a process. Why is it dangerous to stop processes you don't understand on a production server?
4. Scheduled tasks run even when nobody is looking. Why do attackers like to hide things in `cron`?

## 🗂️ Case notes

Fill these in as you investigate. You will need them later in the case.

- Which **account** runs the 02:00 job? `______________`
- What **script** does it run, and which **gateway** does it target? `______________`
- When was that account **created**? *(look in `/var/log/nebula/`)* `______________`
- When did Moreau **resign**? *(his home folder has a letter)* `______________`
- Could Moreau have created that account? `______________`

## ✅ When you finish

```bash
ctf list lab02   # check your progress
ctf stop lab02   # destroy the server
```

*Something doesn't add up, Cadet. Bring your notes tomorrow.* 🌌
