-- Keep only the latest value for each session property
DELETE FROM "session_data"
WHERE "session_data_id" IN (
  SELECT "session_data_id"
  FROM (
    SELECT
      "session_data_id",
      ROW_NUMBER() OVER (
        PARTITION BY "session_id", "data_key"
        ORDER BY "created_at" DESC NULLS LAST, "session_data_id" DESC
      ) AS row_num
    FROM "session_data"
  )
  WHERE row_num > 1
);

-- CreateIndex
CREATE UNIQUE INDEX "session_data_session_id_data_key_key" ON "session_data"("session_id", "data_key");
