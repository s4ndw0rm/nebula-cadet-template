# 🚀 NEBULA — Cadet Program

> **Aurora Station · Nebula SOC · Level 3**
> Welcome aboard, cadet. This is your workstation for the
> *101 Introduction to Applied Cybersecurity* course.

Everything runs in your browser. You don't install anything, and you don't need admin rights.
Each lab starts a small, **disposable** world made of containers: virtual servers,
networks and evidence that exist only while you work and vanish when you are done.

---

## 1 · Setup (once, ~5 minutes)

1. On this page, click **`Code` → `Codespaces` → `Create codespace on main`**.
   Wait for the environment to load. The first time takes a few minutes; after that it opens in seconds.
2. In the terminal at the bottom, run:
   ```bash
   ctf register
   ```
   Choose an **agent alias**. It is the name the leaderboard shows.

That's it. Your progress is stored at **Nebula HQ**, not in the Codespace.

> 💡 **Use always the same Codespace.** To come back, go to [github.com/codespaces](https://github.com/codespaces)
> and open the one you already have, instead of creating a new one.

## 2 · Every lab

```bash
ctf update               # download today's mission
ctf list                 # missions and progress
ctf mission lab01        # open the briefing
ctf start lab01          # launch the lab and enter it
# ... explore, investigate, find NEBULA{...} flags ...
exit                     # come back to your Codespace
ctf submit lab01-1 NEBULA{...}
ctf hint lab01-2         # stuck? hints are free (HQ only keeps count)
ctf stop lab01           # destroy the lab when you finish
```

Every correct flag goes straight to Nebula HQ and appears on the leaderboard (`ctf board`).

📄 **Missions and solutions.** Each mission is published in [`missions/`](missions/) on the day of the session,
and its step-by-step solution in [`solutions/`](solutions/) after it. You can read them right here in the browser.

## 3 · All commands

| Command | What it does |
|---|---|
| `ctf register` | Join the crew (once) |
| `ctf update` | Download the newest missions and solutions |
| `ctf list [lab]` | Labs, challenges and your progress |
| `ctf mission <lab>` | Open a lab's mission briefing |
| `ctf start <lab>` | Launch a lab environment and enter it |
| `ctf connect <lab>` | Re-enter a running lab |
| `ctf reset <lab>` | Destroy the lab and start it again from scratch |
| `ctf stop <lab\|all>` | Destroy lab environments |
| `ctf hint <challenge>` | Next hint for a challenge |
| `ctf submit <challenge> <flag>` | Submit a flag to HQ |
| `ctf answer <challenge> <answer>` | Exchange a correct answer for its flag (*answer* challenges). The flag is sent to HQ automatically: no `ctf submit` needed |
| `ctf check <challenge>` | Run the automatic check of a *task* challenge. If it passes, the flag is sent to HQ automatically |
| `ctf status` | Your points and rank |
| `ctf board` | Link to the leaderboard |
| `ctf sync` | Deliver reports that could not reach HQ |

## 4 · Station rules

- 🛰️ **Only attack what the labs give you.** All targets are simulated and live inside
  your Codespace. Testing real systems without written permission is illegal
  (see *The Law* in the CheatSheets).
- 🔑 **Flags are personal.** Each cadet gets different flags, so sharing them does not work.
  Share ideas, not answers.
- 🧰 **Don't edit the `.nebula/` folder.** It is the station's machinery.
- ⏱️ **Save your free hours.** Close the browser tab when you finish; the Codespace stops by
  itself after 30 minutes of inactivity. When the course ends, delete it at
  [github.com/codespaces](https://github.com/codespaces).

## 5 · Troubleshooting

| Problem | Fix |
|---|---|
| `ctf: command not found` | Open a new terminal (`+` icon), or run `.nebula/bin/ctf` |
| "Waiting for the Docker engine..." for a long time | `Ctrl+Shift+P` → **Codespaces: Rebuild Container** |
| "HQ is not reachable right now" | Your flag is saved; it is delivered automatically later, or run `ctf sync` |
| "Unknown lab" | Run `ctf update` to download the newest labs |
| I broke the lab | `ctf reset lab01`: it comes back brand new (your points stay) |
| I deleted my Codespace | Create a new one and run `ctf register`; press Enter to keep your alias and points |

*Clear skies, cadet.* ✨
