CREATE TABLE premium_batches (
  id TEXT PRIMARY KEY NOT NULL,
  campaign_id TEXT NOT NULL REFERENCES premium_campaigns(id),
  name TEXT NOT NULL,
  quantity INTEGER NOT NULL CHECK (quantity >= 0),
  lifetime INTEGER NOT NULL CHECK (lifetime IN (0, 1)),
  details TEXT NOT NULL CHECK (json_valid(details))
);

CREATE TABLE premium_batch_codes (
  code_id TEXT PRIMARY KEY NOT NULL REFERENCES premium_codes(id),
  batch_id TEXT NOT NULL REFERENCES premium_batches(id)
);
CREATE INDEX premium_batch_codes_batch ON premium_batch_codes(batch_id);
