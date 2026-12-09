# knock_knock.py - read the greeting of a service
#
# A socket works like a phone call:
#   1. create the socket       (pick up the phone)
#   2. connect to HOST:PORT    (dial the number)
#   3. recv / send             (listen / talk)
#   4. close                   (hang up)
#
# Run:  python3 knock_knock.py

import socket

HOST = "127.0.0.1"     # this Codespace
PORT = 7001

s = socket.socket()
s.connect((HOST, PORT))

# TODO 1: receive up to 1024 bytes from the service and save them in a variable called data
#         (hint: data = s.recv(1024))

# TODO 2: data are bytes (b'...'). Turn them into text with .decode() and print them


s.close()
