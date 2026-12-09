# speak_json.py - talk to the inventory API in JSON
#
# JSON is text that looks like a Python dictionary: {"action": "list"}
#   json.dumps(dictionary) -> JSON text   (to send)
#   json.loads(text)       -> dictionary  (to read)
#
# Run:  python3 speak_json.py

import json
import socket

HOST = "127.0.0.1"
PORT = 7004

s = socket.socket()
s.connect((HOST, PORT))
f = s.makefile("rw")                  # lets us read and write whole lines, like a file

print("API says:", f.readline().strip())


def ask(request):
    """Send a dictionary as one line of JSON and return the answer as a dictionary."""
    f.write(json.dumps(request) + "\n")
    f.flush()
    return json.loads(f.readline())


# TODO 1: ask for the list of crates and print it
#         (hint: answer = ask({"action": "list"}) and then print(answer))


# TODO 2: one crate is "sealed". Ask for that crate and print its seal
#         (hint: ask({"action": "crate", "id": <its number>}) gives a dictionary)


s.close()
