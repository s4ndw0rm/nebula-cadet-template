# crew_count.py - How many crew members work on Level 3?
#
# crew.csv looks like this (one person per line, fields separated by commas):
#     name,level,role
#     Emre Xu,2,Fuel tech
#
# Complete the TODOs and run:  python3 crew_count.py

count = 0

with open("crew.csv") as f:
    lines = f.read().splitlines()      # a list with one string per line

for line in lines[1:]:                 # [1:] skips the first line (the header)
    fields = line.split(",")           # "Emre Xu,2,Fuel tech" -> ["Emre Xu", "2", "Fuel tech"]
    level = fields[1]                  # the 2nd field (Python counts from 0!)

    # TODO 1: if the level is "3", add 1 to count
    #         (hint: the level is text, so compare with "3", in quotes)


print("Crew members on Level 3:", count)
