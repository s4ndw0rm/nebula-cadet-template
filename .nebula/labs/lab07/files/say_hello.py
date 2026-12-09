# say_hello.py - some services only talk after you say something
#
# Run:  python3 say_hello.py

import socket

HOST = "127.0.0.1"
PORT = 7002
MY_NAME = "Cadet"      # change it to your name if you like

s = socket.socket()
s.connect((HOST, PORT))

question = s.recv(1024).decode()
print("Service says:", question)

# TODO 1: send the line the service asks for.
#   - send() needs bytes: turn text into bytes with .encode()
#   - finish the line with "\n" (the service waits for the end of the line)
#   (hint: s.sendall(("HELLO " + MY_NAME + "\n").encode()) )

# TODO 2: receive the answer and print it (like in knock_knock.py)


s.close()
