import json
import csv

# Читаем JSON
with open("data/train_fraud_labels.json", "r", encoding="utf-8") as f:
    data = json.load(f)["target"]

# Создаем CSV
with open("data/fraud_labels.csv", "w", newline="", encoding="utf-8") as f:
    writer = csv.writer(f)

    # Заголовок
    writer.writerow(["transaction_id", "is_fraud"])

    # Данные
    for transaction_id, value in data.items():
        writer.writerow([
            int(transaction_id),
            value.lower() == "yes"
        ])

print("✅ fraud_labels.csv успешно создан!")