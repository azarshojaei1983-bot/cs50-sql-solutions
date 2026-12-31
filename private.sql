CREATE TABLE IF NOT EXISTS "cipher" (
    "sentence_id" INTEGER,
    "start" INTEGER,
    "length" INTEGER
);

DELETE FROM "cipher";

INSERT INTO "cipher" ("sentence_id", "start", "length")
VALUES
(14, 98, 4),
(114, 3, 5),
(618, 72, 9),
(630, 7, 3),
(932, 12, 5),
(2230, 50, 7),
(2346, 44, 10),
(3041, 14, 5);

DROP VIEW IF EXISTS "message";

CREATE VIEW "message" AS
SELECT group_concat("phrase", ' ') AS "phrase"
FROM (
    SELECT substr("sentence", "start", "length") AS "phrase"
    FROM "sentences"
    JOIN "cipher" ON "sentences"."id" = "cipher"."sentence_id"
);
