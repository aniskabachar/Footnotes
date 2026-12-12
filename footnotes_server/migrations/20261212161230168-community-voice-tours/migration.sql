BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "answer" (
    "id" bigserial PRIMARY KEY,
    "questionId" bigint NOT NULL,
    "text" text NOT NULL,
    "authorId" uuid,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "answer_question_idx" ON "answer" USING btree ("questionId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "confirmation" (
    "id" bigserial PRIMARY KEY,
    "storyId" bigint NOT NULL,
    "userId" uuid,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "confirmation_story_user_idx" ON "confirmation" USING btree ("storyId", "userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "narration" (
    "id" bigserial PRIMARY KEY,
    "storyId" bigint NOT NULL,
    "language" text NOT NULL,
    "textHash" text NOT NULL,
    "audioPath" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "narration_story_language_idx" ON "narration" USING btree ("storyId", "language");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "question" (
    "id" bigserial PRIMARY KEY,
    "latitude" double precision NOT NULL,
    "longitude" double precision NOT NULL,
    "text" text NOT NULL,
    "authorId" uuid,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "question_location_idx" ON "question" USING btree ("latitude", "longitude");

--
-- ACTION ALTER TABLE
--
ALTER TABLE "story" ADD COLUMN "translations" json;
CREATE INDEX "story_author_idx" ON "story" USING btree ("authorId");
--
-- ACTION CREATE TABLE
--
CREATE TABLE "tour_session" (
    "id" bigserial PRIMARY KEY,
    "code" text NOT NULL,
    "guideId" uuid NOT NULL,
    "storyIds" json NOT NULL,
    "currentIndex" bigint NOT NULL DEFAULT 0,
    "active" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "tour_session_code_idx" ON "tour_session" USING btree ("code");


--
-- MIGRATION VERSION FOR footnotes
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('footnotes', '20261212161230168-community-voice-tours', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261212161230168-community-voice-tours', "timestamp" = now();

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
