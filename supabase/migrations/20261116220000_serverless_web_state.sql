CREATE TABLE thesis_ledger.chat_messages (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    workspace text NOT NULL,
    session text NOT NULL,
    role text NOT NULL CHECK (role IN ('user', 'assistant')),
    content text NOT NULL
);
CREATE INDEX chat_messages_by_session
    ON thesis_ledger.chat_messages (workspace, session, id DESC);

CREATE TABLE thesis_ledger.public_usage (
    day date NOT NULL,
    scope text NOT NULL,
    category text NOT NULL,
    used integer NOT NULL,
    PRIMARY KEY (day, scope, category)
);

ALTER TABLE thesis_ledger.chat_messages ENABLE ROW LEVEL SECURITY;
ALTER TABLE thesis_ledger.public_usage ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON thesis_ledger.chat_messages, thesis_ledger.public_usage
    FROM PUBLIC, anon, authenticated, service_role;
GRANT SELECT, INSERT ON thesis_ledger.chat_messages TO thesis_ledger_app;
GRANT SELECT, INSERT, UPDATE ON thesis_ledger.public_usage TO thesis_ledger_app;
CREATE POLICY application_chat ON thesis_ledger.chat_messages
    FOR ALL TO thesis_ledger_app USING (true) WITH CHECK (true);
CREATE POLICY application_usage ON thesis_ledger.public_usage
    FOR ALL TO thesis_ledger_app USING (true) WITH CHECK (true);
