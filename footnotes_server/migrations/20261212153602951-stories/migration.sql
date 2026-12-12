BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "story" (
    "id" bigserial PRIMARY KEY,
    "seedKey" text,
    "title" text NOT NULL,
    "body" text NOT NULL,
    "language" text NOT NULL,
    "placeName" text NOT NULL,
    "latitude" double precision NOT NULL,
    "longitude" double precision NOT NULL,
    "era" text NOT NULL,
    "sourceType" text NOT NULL,
    "sourceDetail" text NOT NULL,
    "permissionFrom" text NOT NULL,
    "thenPhotoUrl" text,
    "nowPhotoUrl" text,
    "originalAudioUrl" text,
    "permissionAudioUrl" text,
    "status" text NOT NULL DEFAULT 'pending'::text,
    "authorId" uuid,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "story_seed_key_idx" ON "story" USING btree ("seedKey");
CREATE INDEX "story_location_idx" ON "story" USING btree ("latitude", "longitude");
CREATE INDEX "story_status_idx" ON "story" USING btree ("status");


--
-- MIGRATION VERSION FOR footnotes
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('footnotes', '20261212153602951-stories', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261212153602951-stories', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
