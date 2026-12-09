# port_sweep.py - which ports between 7000 and 7100 are open?
#
# connect_ex() tries to connect and returns a number:
#   0          -> the port answered (open)
#   any other  -> nobody there (closed)
#
# Run:  python3 port_sweep.py

import socket

HOST = "127.0.0.1"
open_ports = []

for port in range(7000, 7101):           # 7000, 7001, ..., 7100
    s = socket.socket()
    s.settimeout(0.2)                     # do not wait more than 0.2 seconds per port
    result = s.connect_ex((HOST, port))
    s.close()

    # TODO 1: if result is 0, add port to the list open_ports
    #         (hint: open_ports.append(port))


print("Open ports:", open_ports)

# Compare with the documented ports in README.md. Which one is extra?
# Then read its greeting: change PORT in knock_knock.py and run it.
