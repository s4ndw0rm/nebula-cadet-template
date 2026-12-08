# tally_up.py - Which event type appears most often in events.log?
#
# A line looks like this:
#     2387-04-10 00:00:27 gw-03 event=cert-check status=ok
#
# A dictionary is perfect to count things:  {"cert-check": 3, "heartbeat": 5, ...}
# Complete the TODOs and run:  python3 tally_up.py

counts = {}

with open("events.log") as f:
    for line in f:
        event = line.split("event=")[1].split()[0]    # -> "cert-check"

        # TODO 1: if the event is not in the dictionary yet, start it at 0
        #         (hint: if event not in counts: ...)

        # TODO 2: add 1 to counts[event]


# Print every event type with its total, the biggest first
for event, total in sorted(counts.items(), key=lambda item: item[1], reverse=True):
    print(f"{event:<15} {total}")
