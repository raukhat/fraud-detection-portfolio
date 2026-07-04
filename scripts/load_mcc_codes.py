import json
import csv

with open("data/mcc_codes.json", "r", encoding="utf-8") as f:
    data = json.load(f)

with open("data/mcc_codes.csv", "w", newline="", encoding="utf-8") as f:
    writer = csv.writer(f)
    writer.writerow(["mcc", "description"])

    for mcc, desc in data.items():
        writer.writerow([mcc, desc])

print("Done")