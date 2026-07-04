CREATE INDEX idx_transactions_client
ON transactions(client_id);

CREATE INDEX idx_transactions_card
ON transactions(card_id);

CREATE INDEX idx_transactions_date
ON transactions(transaction_date);

CREATE INDEX idx_transactions_mcc
ON transactions(mcc);