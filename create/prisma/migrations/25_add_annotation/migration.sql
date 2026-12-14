-- CreateTable
CREATE TABLE "annotation" (
    "annotation_id" TEXT NOT NULL,
    "website_id" TEXT NOT NULL,
    "user_id" TEXT,
    "date" DATETIME NOT NULL,
    "all_day" BOOLEAN NOT NULL DEFAULT true,
    "note" TEXT NOT NULL,
    "created_at" DATETIME DEFAULT (unixepoch() * 1000),
    "updated_at" DATETIME
);

-- CreateIndex
CREATE UNIQUE INDEX "annotation_annotation_id_key" ON "annotation"("annotation_id");

-- CreateIndex
CREATE INDEX "annotation_website_id_date_idx" ON "annotation"("website_id", "date");
