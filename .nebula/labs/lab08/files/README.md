# Lab 08 · Your C workspace

C programs must be **compiled** before they run:

```bash
gcc program.c -o program     # compile: program.c -> program
./program                    # run it
```

| Challenge | File | How you get the flag |
|---|---|---|
| lab08-1 | `hello.c` | Fix the compile error, compile, run: it prints the flag |
| lab08-2 | `fuel.c` | Fix the types, then `ctf answer lab08-2 <number>` |
| lab08-3 | `sensors.c` | Complete the loop, then `ctf answer lab08-3 <hour>` |
| lab08-4 | `backwards.c` | Complete the loop, then `ctf answer lab08-4 <code>` |
| lab08-5 | `badge.c` | Compile it **as shown inside the file**, then overflow it |
| lab08-6 | `legacy/gw03-sync` | No source code. Find what it hides, then `ctf answer lab08-6 <password>` |

`ctf answer` sends the flag to HQ automatically. Submit the flags of 1 and 5 with `ctf submit`.
Broke a file? `ctf reset lab08` gives you fresh copies (your old folder is kept as a backup).
