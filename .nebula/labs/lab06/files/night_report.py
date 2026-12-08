# night_report.py - How much DNS traffic does gw-03 send at each hour of the day?
#
# gw03_traffic.log has a counter every 10 minutes, for 3 kinds of traffic:
#     2387-02-01 00:00 proto=tcp port=443 bytes=600660
#     2387-02-01 00:00 proto=udp port=53 bytes=10659      <- DNS is port 53
#     2387-02-01 00:00 proto=udp port=123 bytes=1240
#
# Goal: create report.txt with 24 lines, one per hour, like this:
#     00 9249209
#     01 8861481
#     ...
#     23 9012345
# (the hour with 2 digits, a space, and the total DNS bytes of that hour across ALL days)
#
# Then run:  ctf check lab06-6

totals = {}
for h in range(24):
    totals[f"{h:02d}"] = 0             # {"00": 0, "01": 0, ..., "23": 0}

with open("gw03_traffic.log") as f:
    for line in f:
        # TODO 1: skip the line unless it is DNS traffic ("port=53 " in line)

        hour = line[11:13]                         # "2387-02-01 00:00 ..." -> "00"
        size = int(line.split("bytes=")[1])        # text -> number

        # TODO 2: add size to totals[hour]


with open("report.txt", "w") as out:
    for hour in sorted(totals):
        # TODO 3: write one line per hour: the hour, a space, the total, and "\n"
        pass

print("report.txt written. Now run: ctf check lab06-6")
