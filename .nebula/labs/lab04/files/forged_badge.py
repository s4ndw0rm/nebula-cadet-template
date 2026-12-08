# forged_badge.py - One badge used on the gw-03 room door breaks the rules.
#
# A valid badge looks like  NEB-3-0472 :
#   rule 1: it starts with "NEB-"
#   rule 2: the level (middle part) is a number from 1 to 5
#   rule 3: it ends with exactly 4 digits
#
# Complete the function, then run:  python3 forged_badge.py


def is_valid_badge(code):
    parts = code.split("-")            # "NEB-3-0472" -> ["NEB", "3", "0472"]
    if len(parts) != 3:
        return False

    # Rule 1 (done for you as an example)
    if not code.startswith("NEB-"):
        return False

    # TODO 2: the level must be one of "1", "2", "3", "4", "5"
    #         (hint: if parts[1] not in ["1", "2", "3", "4", "5"]: return False)

    # TODO 3: the last part must have length 4 AND contain only digits
    #         (hint: len(parts[2]) and parts[2].isdigit())

    return True


with open("badge_access.log") as f:
    for line in f:
        badge = line.split("badge=")[1].split()[0]
        if not is_valid_badge(badge):
            print("Suspicious badge:", badge, "->", line.strip())
