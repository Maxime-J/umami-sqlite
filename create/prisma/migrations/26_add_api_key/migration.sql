-- CreateTable
CREATE TABLE "api_key" (
    "api_key_id" TEXT NOT NULL,
    "user_id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "key_hash" TEXT NOT NULL,
    "key_prefix" TEXT NOT NULL,
    "last_used_at" DATETIME,
    "created_at" DATETIME DEFAULT (unixepoch() * 1000)
);

-- CreateIndex
CREATE UNIQUE INDEX "api_key_api_key_id_key" ON "api_key"("api_key_id");

-- CreateIndex
CREATE UNIQUE INDEX "api_key_key_hash_key" ON "api_key"("key_hash");

-- CreateIndex
CREATE INDEX "api_key_user_id_idx" ON "api_key"("user_id");
