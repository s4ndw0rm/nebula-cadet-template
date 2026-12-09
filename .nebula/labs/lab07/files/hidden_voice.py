# hidden_voice.py - talk to the hidden port you found in challenge 3
#
# This service answers with SEVERAL lines, and the last line is always: END
#
# Run:  python3 hidden_voice.py

import socket

HOST = "127.0.0.1"
PORT = 0             # TODO 1: the hidden port you found with port_sweep.py

s = socket.socket()
s.connect((HOST, PORT))
f = s.makefile("rw")

for _ in range(3):                   # the greeting has 3 lines
    print(f.readline().rstrip())


def send(command):
    f.write(command + "\n")
    f.flush()


def read_until_end():
    """Read and print lines until the line END arrives."""
    while True:
        line = f.readline().rstrip()
        # TODO 2: if line is "END", stop the loop (hint: break). Otherwise print it.
        print(line)
        break                        # delete this line once your TODO 2 works


send("HELP")
read_until_end()

# TODO 3: ask for the sync report of the station's comms gateway (you know its name since Lab 01)
#         (hint: send("SYNC ...") and then read_until_end())


send("QUIT")
s.close()
