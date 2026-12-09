# quick_maths.py - 20 questions, 2 seconds each. Too fast for a human, easy for a loop.
#
# The service sends lines like:   Q7: 382 + 911 = ?
# and waits for the answer:       1293
#
# Run:  python3 quick_maths.py

import socket

HOST = "127.0.0.1"
PORT = 7005

s = socket.socket()
s.connect((HOST, PORT))
f = s.makefile("rw")

print(f.readline().strip())          # the welcome line

while True:
    line = f.readline().strip()
    print(line)
    if not line.startswith("Q"):     # not a question: it is the end (the token, or why we failed)
        break

    parts = line.split()             # "Q7: 382 + 911 = ?" -> ["Q7:", "382", "+", "911", "=", "?"]
    a = int(parts[1])
    op = parts[2]
    b = int(parts[3])

    # TODO 1: calculate result depending on op ("+", "-" or "*")
    #         (hint: if op == "+": result = a + b   elif ...)
    result = 0

    f.write(str(result) + "\n")      # send the answer as text, ending the line
    f.flush()

s.close()
