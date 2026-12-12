# Footnotes

**The place tells its own story, in your language, in the voices of the people who lived it, with their permission on record.**

Footnotes pins sourced stories and community oral histories to real places. You see the stories around you on a map, but each one stays sealed until you stand within 50 m of it. Walk up, and the footnote unlocks: read it, hear it read aloud in your language, play the original speaker's voice, and see who gave permission to share it.

Built with Flutter (web first, also Android and iOS) and a Serverpod backend.

## Features

| | Feature | What it does |
|---|---|---|
| F1 | **Walk-up unlock** | A sepia map of nearby stories. Stories more than 50 m away stay sealed, and the server enforces it: the full text is only returned to someone standing close enough. A demo mode lets you long-press the map to "teleport" anywhere. |
| F2 | **Story page** | Title, place, era, the story itself, a source stamp (archive, eyewitness, family memory, book, news, website) with details, the person who gave permission, and a Then & Now slider that fades from an old photo to today's. |
| F3 | **Listen, in many languages** | Stories are narrated with Gnani's Timbre text-to-speech in 10 Indian languages and English. Narrations are cached per story and language and regenerated when the text changes. Without a voice key, the device's own speech engine reads instead. |
| F4 | **Add an oral history** | Signed-in users record a story (up to 30 s), which Gnani's Prisma speech-to-text writes down for them to edit. They add the source and a separate recording of the speaker giving permission, plus optional photos. Moderators listen to the permission clip and approve or reject. |
| F5 | **Era timeline** | Filter the map by era: before 1800, colonial, post-independence, modern. |
| F6 | **Confirmed by locals** | Signed-in users can vouch for a story once; the count shows beside its source. |
| F7 | **Question pins** | Pin a question to a spot ("What was this building before?") and let others answer. |
| F8 | **Group tours** | A guide picks stops and shares a 6-letter code. Everyone who joins moves to the next stop together when the guide taps Next, and each phone reads the stop aloud. Built on Serverpod streams. |

## How it works

```
footnotes_flutter/   Flutter app (Riverpod, flutter_map + OpenStreetMap, geolocator,
                     record, audioplayers, flutter_tts, image_picker)
footnotes_client/    Generated Serverpod client
footnotes_server/    Serverpod server (PostgreSQL)
  lib/src/stories/     Story model, nearby search, unlock rule, contributions, moderation, seed loader
  lib/src/community/   Confirmations, question pins and answers
  lib/src/voice/       Gnani client (TTS and STT) and the narration cache
  lib/src/tours/       Group tour sessions and the live tour stream
  lib/src/common/      Sign-in, moderator and input checks
  web/seed/            Story seed files, loaded on every start
  web/static/media/    Photos and audio for seeded stories (served at /web/media/)
```

- **One unlock rule.** `story_access.dart` decides who may read a story: someone within 50 m, or a member of a live tour that includes it. Story text, narration and audio all go through it.
- **Uploads** go straight from the app to Serverpod file storage with a short-lived upload ticket, into a folder that belongs to the signed-in user. The server checks the kind, size (4 MB) and owner before accepting a story.
- **Gnani** is only called from the server, one request at a time, and the key never leaves the server.

## Running it locally

Requirements: Flutter 3.47 or newer and the Serverpod CLI 4.2 (or Serverpod App Studio, which installs both).

```bash
flutter pub get
cd footnotes_server
serverpod start          # starts PostgreSQL, the server and the app
```

The first start creates the local database and applies the migrations. In development, four sample stories appear around India Gate, New Delhi. Choose demo mode on the first screen and long-press the map, or tap **Teleport here** on a story, to unlock them.

### Settings (Serverpod passwords)

Set these in `footnotes_server/config/passwords.yaml` locally (never commit it) or as passwords in Serverpod Cloud:

| Name | Purpose |
|---|---|
| `gnaniApiKey` | Gnani API key for narration and transcription. Optional: without it, the app uses the device voice and contributors type their story. |
| `adminEmails` | Comma-separated emails of the people who may approve stories. Accounts with Serverpod's admin scope are moderators too. |

### Adding real stories

Fill `footnotes_server/web/seed/stories_seed.json` (the file explains each field) and put photos and audio in `footnotes_server/web/static/media/`. Entries are matched by their `seedKey`, so editing the file and restarting updates them in place. Add a `translations` map (language code to text) for every language a story should be narrated in. Gnani reads text aloud; it does not translate. Moderators can also add or edit translations from the story page in the app.

### Moderating

Moderators see **Review submissions** in the menu: listen to each permission clip, then approve or reject. Approving a story starts preparing its narrations in the background, and the voice button in the review queue prepares narrations for every approved story at once, so nobody waits for the voice service.

## Tests

```bash
cd footnotes_server
dart test test/unit          # no database needed
dart test                    # also runs the integration tests against an embedded PostgreSQL
```

## Deploying

The server deploys to Serverpod Cloud (`serverpod cloud launch` in `footnotes_server`), which also serves the Flutter web app. The `Deploy to Serverpod Cloud` GitHub workflow deploys on pushes to the `deploy` branch once a `SERVERPOD_CLOUD_TOKEN` secret is set.

## Credits

Map data © OpenStreetMap contributors. Voice by [Gnani.ai](https://gnani.ai).
