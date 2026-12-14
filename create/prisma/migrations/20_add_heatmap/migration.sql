-- AlterTable
ALTER TABLE "website" RENAME COLUMN "replay_enabled" TO "recorder_enabled";

UPDATE "website"
SET "replay_config" = json_set(COALESCE("replay_config", '{}'), '$.replayEnabled', json('true'))
WHERE "recorder_enabled" = true;

-- CreateTable
CREATE TABLE "heatmap_event" (
    "heatmap_event_id" TEXT NOT NULL,
    "website_id" TEXT NOT NULL,
    "session_id" TEXT NOT NULL,
    "visit_id" TEXT NOT NULL,
    "url_path" TEXT NOT NULL,
    "event_type" INTEGER NOT NULL,
    "x" INTEGER,
    "y" INTEGER,
    "page_x" INTEGER,
    "page_y" INTEGER,
    "page_w" INTEGER,
    "viewport_w" INTEGER,
    "viewport_h" INTEGER,
    "page_h" INTEGER,
    "scroll_pct" INTEGER,
    "created_at" DATETIME NOT NULL DEFAULT (unixepoch() * 1000)
);

-- CreateIndex
CREATE UNIQUE INDEX "heatmap_event_heatmap_event_id_key" ON "heatmap_event"("heatmap_event_id");

-- CreateIndex
CREATE INDEX "heatmap_event_website_id_idx" ON "heatmap_event"("website_id");

-- CreateIndex
CREATE INDEX "heatmap_event_visit_id_idx" ON "heatmap_event"("visit_id");

-- CreateIndex
CREATE INDEX "heatmap_event_website_id_created_at_idx" ON "heatmap_event"("website_id", "created_at");

-- CreateIndex
CREATE INDEX "heatmap_event_website_id_url_path_event_type_created_at_idx" ON "heatmap_event"("website_id", "url_path", "event_type", "created_at");
