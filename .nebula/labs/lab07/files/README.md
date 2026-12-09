# Lab 07 · Your network workspace

The gw-03 maintenance services are running on this Codespace, on `127.0.0.1` (only you can reach them).
Network Engineering documented these ports:

| Port | Service |
|---|---|
| 7001 | Welcome banner |
| 7002 | Identification desk |
| 7004 | Inventory API (JSON) |
| 7005 | Quick Maths (robots only) |

| Challenge | File | How you get the flag |
|---|---|---|
| lab07-1 | `knock_knock.py` | Read the greeting of port 7001 |
| lab07-2 | `say_hello.py` | Identify yourself on port 7002 |
| lab07-3 | `port_sweep.py` | Find the open port that is NOT in the table above, and read its greeting |
| lab07-4 | `speak_json.py` | Open the sealed crate of the inventory API |
| lab07-5 | `quick_maths.py` | Answer 20 questions in time |
| lab07-6 | `hidden_voice.py` | Talk to the hidden port |

Submit every flag with `ctf submit lab07-N NEBULA{...}`.
Broke a file? `ctf reset lab07` gives you fresh copies (your old folder is kept as a backup).
