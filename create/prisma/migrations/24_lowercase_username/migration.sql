-- Rename only soft-deleted rows that block lowercasing a live username.
UPDATE "user"
SET "username" = substr("username", 1, 246) || '-' || substr(replace("user_id", '-', ''), 1, 8)
WHERE "deleted_at" IS NOT NULL
  AND EXISTS (
    SELECT 1
    FROM "user" AS a
    WHERE a."deleted_at" IS NULL
      AND a."user_id" <> "user"."user_id"
      AND a."username" <> lower(a."username")
      AND lower(a."username") = lower("user"."username")
  );

-- Lowercase live usernames unless another live row would still collide.
UPDATE "user"
SET "username" = lower("username")
WHERE "deleted_at" IS NULL
  AND "username" <> lower("username")
  AND NOT EXISTS (
    SELECT 1
    FROM "user" AS c
    WHERE c."user_id" <> "user"."user_id"
      AND lower(c."username") = lower("user"."username")
  );
