# Flutter & Serverpod project

This project is a Flutter app (frontend) backed by a Serverpod server (backend). Always build the app's backend with Serverpod.

## The app: Footnotes

Sourced stories and community oral histories pinned to real places. A story unlocks only when the user stands within 50 m of it. `README.md` describes the features (F1–F8), the architecture and the setup: read it first.

- **Web first.** The main target is the web build served from Serverpod Cloud, so every core feature must work in a browser.
- **Server (`footnotes_server/lib/src/`):** `stories/` (Story table, enums, `StoryEndpoint` nearby/getStory/confirm, `ContributeEndpoint` uploads/transcribe/submit/myStories, `ModerationEndpoint`, `story_access.dart` = the one unlock rule: within `unlockRadiusMeters` (50 m) or a stop of a live tour, `SeedLoader`), `community/` (confirmations, question pins + answers), `voice/` (`GnaniClient` for TTS/STT, `NarrationEndpoint` with a per-story-and-language MP3 cache), `tours/` (`TourEndpoint` with the `watch` stream over server events on channel `tour-<code>`), `common/guards.dart` (sign-in, moderator, input checks, all throwing `FootnotesException`). `SeedLoader` runs after `pod.start()` and upserts by `seedKey` from `web/seed/stories_seed.json` (real stories, any run mode; entries containing `REPLACE` are skipped) and `web/seed/sample_stories.json` (development only; deleted in other run modes). Seed media lives in `web/static/media/` (served at `/web/media/`). Seed files sit under `web/` because the deploy only ships `config/`, `web/` and `migrations/`.
- **App (`footnotes_flutter/lib/`):** Riverpod 3. `core/` (theme: paper/ink/vermilion palette, Fraunces + Work Sans + IBM Plex Mono; `config.dart` holds `kDefaultCenter` and the radii, which must match the server; `labels.dart`; `errors.dart`), `features/location/` (GPS or demo teleport), `features/map/` (map, era timeline, main menu), `features/story/` (story page, listen bar, confirm, clips), `features/audio/` (narrator, clip player), `features/contribute/` (add story with recorder, my stories), `features/moderation/`, `features/questions/`, `features/tour/`, `features/account/` (sign-in).
- **Secrets:** the Gnani API key goes in Serverpod passwords as `gnaniApiKey`, and moderator emails (comma-separated) as `adminEmails`, server-side only. Never in code, Git or prompts. Without `gnaniApiKey` the app falls back to the device voice and typed stories.
- **Windows + OneDrive:** the project folder is inside OneDrive, which corrupted the embedded PostgreSQL files once. `config/development.yaml` and `config/test.yaml` therefore keep `database.dataPath` under `C:/Users/anisk/.footnotes-pg/`, outside OneDrive. If the project moves out of OneDrive, this can go back to `.serverpod/<mode>/pgdata`.
Build for multiple users, use Serverpod's built-in authentication, which is already set up in `lib/server.dart`. The database is PostgreSQL.

The `serverpod-*` skills cover how to work with Serverpod: start with `serverpod-overview`, which explains the runner, the `serverpod` MCP tools and the checklist below. If you cannot access the `serverpod` and `dart` MCP servers, STOP and tell the user how to enable them.

## Serverpod App Studio

The user works on this project in `Serverpod App Studio`, a desktop app for Mac and Windows (it works the same on both) that runs the Serverpod runner and shows the Flutter app in a live preview next to its server log. Where the skills say the user runs `serverpod start`, the user has `Serverpod App Studio` instead. The user may be new to programming: explain everything in plain, non-technical language, and NEVER ask the user to run command line tools.

In `Serverpod App Studio` the user can:

- Open the project, which starts the server and the Flutter app, or connects to them if they are already running. Closing the project stops them.
- See the app in the preview, as a phone (portrait or landscape) or on a desktop.
- Read the server's log (Logs → Show Logs).
- Hot Restart (⚡ button, ⌘R on Mac, Ctrl+R on Windows), which also reloads the preview, and Full Restart (circular arrow button, ⇧⌘R or Ctrl+Shift+R).
- Create and apply database migrations (Server menu, ⌘M or Ctrl+M).

When nothing is running, start the runner with `serverpod runner start` in `footnotes_server` as the skills describe. `Serverpod App Studio` connects to it by itself, and to a runner you restart with `serverpod runner stop` and `serverpod runner start`.

Keep the app inside `Serverpod App Studio`. Unless the user asks for it, NEVER:

- run `flutter run`, `serverpod start`, or anything else that launches the app on its own,
- launch the Flutter app on another device (Chrome, macOS, Windows, iOS, Android), open it in a web browser, or use `spawn_flutter_app`,
- leave the server stopped.

To show the user the app, tell them to look at the preview in `Serverpod App Studio`, or to open the project there if they have not. If the preview still shows the old app after a `hot_restart`, ask the user to press Hot Restart.

## Keep Serverpod up to date

At the start of a session, compare `serverpod version` with the `serverpod` dependency in `footnotes_server/pubspec.yaml`. If the CLI is newer, upgrade the project to the CLI's version with the `serverpod-upgrading` skill, then tell the user in a sentence or two. NEVER downgrade the project without asking first.

## Checklist

After doing changes, in this order:

- `dart analyze` (CLI)
- `dart format` (CLI)
- `create_migration` and `apply_migrations` (MCP - only if necessary)
- Do `serverpod` MCP `hot_restart` if required (hot reload is done automatically). Will also hot restart Flutter app
- Run tests, if applicable (`dart test` in the server package)
- Check `serverpod` MCP `tail_server_logs` and `tail_flutter_logs` for any issues.

## Testing the app

If the user asks you to test the app:

1. Use `get_flutter_app_dtd` (`serverpod` MCP) to get the Flutter app's DTD
2. Pass the DTD to `connect_dart_tooling_daemon` (`dart` MCP) to connect to the app
3. Use `flutter_driver` (`dart` MCP) to navigate through the app

The app is launched from `footnotes_flutter/lib/driver.dart`, which starts the Flutter driver extension with text entry emulation turned off so the app stays usable by hand. To let the driver type, set `enableTextEntryEmulation: true` there and `hot_restart` the app.