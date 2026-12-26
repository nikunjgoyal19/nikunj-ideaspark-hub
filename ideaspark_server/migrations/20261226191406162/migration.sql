BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "ideas" (
    "id" bigserial PRIMARY KEY,
    "title" text NOT NULL,
    "summary" text NOT NULL,
    "category" text NOT NULL,
    "status" text NOT NULL,
    "tags" json NOT NULL,
    "authorName" text NOT NULL,
    "votes" bigint NOT NULL DEFAULT 0,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "idea_status_idx" ON "ideas" USING btree ("status");
CREATE INDEX "idea_category_idx" ON "ideas" USING btree ("category");


--
-- MIGRATION VERSION FOR ideaspark
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('ideaspark', '20261226191406162', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261226191406162', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
