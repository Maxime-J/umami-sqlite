-- CreateTable
CREATE TABLE "session_link" (
    "website_id" TEXT NOT NULL,
    "session_id" TEXT NOT NULL,
    "distinct_id" TEXT NOT NULL,
    "created_at" DATETIME DEFAULT (unixepoch() * 1000)
);

-- CreateIndex
CREATE UNIQUE INDEX "session_link_website_id_distinct_id_session_id_key" ON "session_link"("website_id", "distinct_id", "session_id");

-- CreateIndex
CREATE INDEX "session_link_website_id_session_id_idx" ON "session_link"("website_id", "session_id");
