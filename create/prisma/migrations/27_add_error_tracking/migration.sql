-- CreateTable
CREATE TABLE "error_issue" (
    "issue_id" TEXT NOT NULL,
    "website_id" TEXT NOT NULL,
    "fingerprint" TEXT NOT NULL,
    "grouping_version" INTEGER NOT NULL DEFAULT 1,
    "title" TEXT NOT NULL,
    "status" TEXT NOT NULL DEFAULT 'unresolved',
    "resolved_at" DATETIME,
    "created_at" DATETIME NOT NULL DEFAULT (unixepoch() * 1000)
);

-- CreateIndex
CREATE UNIQUE INDEX "error_issue_issue_id_key" ON "error_issue"("issue_id");

-- CreateIndex
CREATE UNIQUE INDEX "error_issue_website_id_grouping_version_fingerprint_key" ON "error_issue"("website_id", "grouping_version", "fingerprint");

-- CreateIndex
CREATE INDEX "error_issue_website_id_status_idx" ON "error_issue"("website_id", "status");

-- CreateTable
CREATE TABLE "error_event" (
    "website_id" TEXT NOT NULL,
    "event_id" TEXT NOT NULL,
    "issue_id" TEXT NOT NULL,
    "session_id" TEXT NOT NULL,
    "visit_id" TEXT NOT NULL,
    "created_at" DATETIME NOT NULL,
    "received_at" DATETIME NOT NULL DEFAULT (unixepoch() * 1000),
    "name" TEXT NOT NULL,
    "message" TEXT NOT NULL,
    "stack" TEXT NOT NULL,
    "frames" JSONB NOT NULL,
    "tags" JSONB NOT NULL,
    "handled" BOOLEAN NOT NULL,
    "url_path" TEXT NOT NULL,
    "release" TEXT NOT NULL,
    "environment" TEXT NOT NULL,
    "browser" TEXT NOT NULL,
    "os" TEXT NOT NULL,
    "device" TEXT NOT NULL
);

-- CreateIndex
CREATE UNIQUE INDEX "error_event_website_id_event_id_key" ON "error_event"("website_id", "event_id");

-- CreateIndex
CREATE INDEX "error_event_website_id_created_at_idx" ON "error_event"("website_id", "created_at");

-- CreateIndex
CREATE INDEX "error_event_website_id_issue_id_created_at_idx" ON "error_event"("website_id", "issue_id", "created_at");

-- CreateTable
CREATE TABLE "error_rate_limit" (
    "website_id" TEXT NOT NULL,
    "bucket" DATETIME NOT NULL,
    "count" INTEGER NOT NULL
);

-- CreateIndex
CREATE UNIQUE INDEX "error_rate_limit_website_id_key" ON "error_rate_limit"("website_id");
