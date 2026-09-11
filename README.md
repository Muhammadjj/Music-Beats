# Music Beats

Music Beats is a Flutter music discovery and playback application. It combines
online music discovery, Firebase authentication, a personal library, offline
downloads, local audio imports, profile management, and a responsive music
player in one mobile-first experience.

> This repository is an active portfolio and development project. Some
> integrations depend on third-party services and may require configuration or
> API changes over time.

## Contents

- [Product Requirements](#product-requirements)
- [Implemented Features](#implemented-features)
- [Technical Architecture](#technical-architecture)
- [Frontend Specification](#frontend-specification)
- [Security and Access](#security-and-access)
- [Technology Stack](#technology-stack)
- [Project Structure](#project-structure)
- [Getting Started](#getting-started)
- [Development Commands](#development-commands)
- [Testing and Quality](#testing-and-quality)
- [Known Limitations and Roadmap](#known-limitations-and-roadmap)
- [Public Repository Checklist](#public-repository-checklist)
- [License](#license)

## Product Requirements

### Product vision

Provide a focused music experience where users can discover popular tracks,
play them with familiar controls, organize favorites, and keep selected music
available when the device is offline.

### Target users

- Music listeners who want a simple discovery and playback workflow.
- Users who want favorites and playlists available across app sessions.
- Users who need downloaded or imported audio when internet access is limited.

### Core user journeys

1. **Onboarding:** Open the app, understand the product, and continue to the
	 authentication or home experience.
2. **Authentication:** Sign up or log in with email/password or Google Sign-In.
3. **Discovery:** Browse popular music, search for tracks, open albums, and
	 inspect track details.
4. **Playback:** Start a song, control playback from the full player or mini
	 player, seek through a track, and manage the queue.
5. **Library:** Save favorites and access playlists and downloaded music.
6. **Offline use:** Download supported tracks, import local audio files, and
	 play saved content without a network connection.
7. **Account management:** View and edit profile information and adjust app
	 preferences.

### Non-functional requirements

- Responsive layouts across supported Flutter screen sizes.
- Clear loading, empty, error, and offline states.
- Persistent local state for preferences, favorites, and offline metadata.
- Separation between presentation, domain, data, and infrastructure concerns.
- No production secrets committed to source control.
- Graceful handling of network failures and third-party API changes.

## Implemented Features

### Authentication and account

- Email/password sign-up and login with Firebase Authentication.
- Google Sign-In integration through Firebase.
- User profile data stored and retrieved through Cloud Firestore.
- Profile screen and profile editing flow.
- Authenticated session/token state exposed through Riverpod providers.

### Music discovery

- Home screen with popular music and chart-oriented content.
- Billboard Hot 100 data source integration.
- JioSaavn data source integration for track and album information.
- YouTube search data source used as part of the discovery pipeline.
- Search screen and album songs screen.
- Track, album, artist, artwork, duration, and download URL models.
- Network loading, failure, and no-results states.

### Playback

- Full-screen music player with album artwork and song metadata.
- Play, pause, next, previous, seek, shuffle, repeat, and favorite controls.
- Queue presentation with current-track highlighting.
- Mini player for continuing playback while browsing other screens.
- `just_audio`-based audio player service foundation.
- Playback state managed with Riverpod.

### Library and offline music

- Favorites/library flow backed by local persistence.
- Downloaded music list with storage information.
- Download and delete offline songs.
- Import local audio files through the device file picker.
- Local song metadata and file management under the app documents directory.
- Permission handling for offline music workflows.
- Offline connectivity feedback and recoverable error states.

### App experience

- Onboarding flow.
- Bottom navigation for home, library, offline music, profile, and related
	application areas.
- Settings screen with theme preferences and app options.
- English, Urdu, and Arabic localization setup.
- Custom typography and bundled font assets.
- Responsive sizing with `flutter_screenutil`.
- Lucide icon system, shimmer loading states, and reusable shared widgets.

## Technical Architecture

Music Beats follows a feature-first structure with clean-architecture
boundaries:

```text
Presentation/UI
		Views, widgets, Riverpod notifiers and providers
						|
Domain
		Entities, models, repository contracts, use cases
						|
Data
		Remote/local data sources, DTOs/models, repository implementations
						|
Core infrastructure
		Firebase, Dio, audio service, storage, permissions, navigation, theme
```

### State management

- Riverpod manages dependency injection, async state, authentication state,
	library state, discovery state, offline state, theme state, and playback state.
- Immutable entities and state objects are used at feature boundaries.
- Providers expose repositories and use cases to presentation code.

### Data and integration layer

- Firebase Core initializes Firebase for configured platforms.
- Firebase Auth handles identity and session authentication.
- Cloud Firestore stores user-related profile data.
- Dio provides HTTP requests, error handling, connectivity-aware behavior, and
	token interception.
- JioSaavn, Billboard, and YouTube data sources feed the discovery workflow.
- Hive CE and shared preferences provide local persistence.
- `just_audio` provides the playback service foundation.

### Navigation

Application routes are centralized under `lib/core/navigation/` and are wired
through the app shell and bottom navigation flow. Feature screens should be
reached through named routes rather than creating navigation rules inside
individual widgets.

## Frontend Specification

### Visual direction

- Mobile-first music product interface inspired by modern streaming apps.
- Dark, immersive player surface with artwork as the primary visual anchor.
- Clear hierarchy between artwork, track metadata, playback controls, and
	secondary actions.
- Consistent use of the application theme instead of hard-coded screen colors.

### Typography

Bundled font families include:

- **Unageo:** primary titles and strong headings.
- **ReThink Sans:** body copy and supporting labels.
- **Gilroy:** accent and display treatments.
- **CodePro, Noto Sans, Fjalla:** available for specialized UI treatments.

### Layout and interaction rules

- Use responsive dimensions through `flutter_screenutil`.
- Preserve stable control sizes for player buttons, bottom navigation, cards,
	and list rows.
- Every async screen should define loading, empty, error, and offline behavior
	where applicable.
- Use familiar icon-based controls for playback and navigation actions.
- Keep destructive actions such as delete and sign-out explicit and confirmable.
- Maintain accessible contrast, readable text, and touch-friendly controls.

### Main screen specification

| Surface | Primary responsibility |
| --- | --- |
| Onboarding | Introduce the app and route users into the product |
| Login / Sign-up | Authenticate users and validate credentials |
| Home | Discover charts, albums, and recommended tracks |
| Search | Find tracks, albums, or artists |
| Album songs | Display an album's tracks and playback actions |
| Full player | Control playback, queue, progress, and favorites |
| Mini player | Keep current playback available while browsing |
| Library | View favorites, playlists, and downloaded content |
| Offline music | Manage downloaded and imported local tracks |
| Profile | View and edit account information |
| Settings | Configure theme and app preferences |

## Security and Access

### Current security design

- Firebase Authentication is the identity boundary for account access.
- User profile operations are performed through Firebase-backed services.
- Auth state and tokens are kept behind application services/providers rather than
	being passed directly through UI widgets.
- `flutter_secure_storage` is available for sensitive local values.
- `.env`, local environment variants, build output, and tool caches are ignored
	by `.gitignore`.
- Network error handling includes unauthorized/token-expiry handling and an
	offline connectivity state.

### Important public-repository rules

1. Never commit `.env`, passwords, private keys, service-account JSON files, or
	 production access tokens.
2. Firebase web/API keys and OAuth client IDs are client configuration values,
	 not substitutes for security rules. Restrict their usage in Google Cloud and
	 Firebase where possible.
3. Configure Firebase Authentication providers, Firestore rules, Storage rules,
	 OAuth consent settings, and authorized domains before accepting real users.
4. Review `android/app/google-services.json` and generated Firebase options before
	 publishing. Remove or replace any project configuration that should not be
	 associated with a public sample repository.
5. If a real secret was ever committed, revoke and rotate it; deleting the file
	 in a later commit is not enough because Git history retains it.
6. Do not trust client-side validation or client-provided user IDs for
	 authorization. Enforce access control in Firebase Security Rules and backend
	 services.

### Required Firebase rule baseline

Before production release, verify that Firestore and Storage rules:

- Deny access by default.
- Require authenticated users for private data.
- Allow users to read/write only their own profile and user-owned records.
- Validate field types, ownership, and immutable fields.
- Do not expose administrative collections to the client.

## Technology Stack

| Area | Technology |
| --- | --- |
| Client | Flutter and Dart 3 |
| State | Riverpod |
| Authentication | Firebase Auth and Google Sign-In |
| Database | Cloud Firestore |
| Networking | Dio and custom API services |
| Music sources | Billboard, JioSaavn, and YouTube data sources |
| Playback | just_audio |
| Local data | Hive CE, shared preferences, secure storage |
| Files and permissions | file_picker, path_provider, permission_handler |
| Navigation | go_router |
| Localization | easy_localization |
| UI | Material, Lucide Icons, shimmer, flutter_screenutil |
| Platforms | Android, iOS, web, Windows, macOS, and Linux configuration present |

## Project Structure

```text
lib/
├── app/                         # Application root and app shell
├── core/                        # Shared infrastructure and cross-cutting code
│   ├── common/                  # Shared widgets and common UI helpers
│   ├── config/                  # App, auth, and network configuration
│   ├── local_storage/           # Preferences and local persistence
│   ├── navigation/              # Routes and navigation helpers
│   ├── network/                 # Dio services, handlers, interceptors
│   ├── service/                 # Audio and platform services
│   ├── shared/                  # File management and permissions
│   └── theme/                   # Theme configuration and design tokens
├── feature/
│   ├── auth/                    # Login and sign-up
│   ├── music_bottom_bar_screens/
│   │   ├── home_music/          # Discovery, charts, search, albums
│   │   ├── library_music/       # Favorites and library
│   │   ├── offline_music/       # Downloads and local imports
│   │   └── profile_music/       # Profile and account data
│   ├── music_player/            # Full player, mini player, queue
│   ├── on_boarding/             # First-run experience
│   ├── setting/                 # User preferences
│   └── splash/                  # Startup screen
├── generated/                   # Generated localization files
└── main.dart                    # Application entry point

android/                         # Android platform project
ios/                             # iOS platform project
web/                             # Web platform project
macos/, linux/, windows/         # Desktop platform projects
assets/                          # Images, SVGs, fonts, and translations
```

## Getting Started

### Prerequisites

- Flutter SDK compatible with the Dart constraint in `pubspec.yaml`.
- Android Studio and an Android SDK for Android development.
- Xcode for iOS/macOS development on macOS.
- A Firebase project if authentication or Firestore features are needed.
- A configured Google OAuth client for Google Sign-In.

### Installation

```bash
git clone https://github.com/Muhammadjj/Music-Beats.git
cd Music-Beats
flutter pub get
flutter doctor
flutter devices
```

### Environment configuration

The application loads environment values through `flutter_dotenv`. Create a
local `.env` file from the values required by your Firebase/OAuth setup. Keep
this file local and never commit it.

Example shape:

```dotenv
GOOGLE_CLIENT_ID=your-google-oauth-client-id
```

Use FlutterFire CLI to configure a different Firebase project:

```bash
dart pub global activate flutterfire_cli
flutterfire configure
```

Then configure Firebase Authentication providers and Firestore rules in the
Firebase console. Platform-specific Firebase files are generated or updated by
FlutterFire and should be reviewed before publishing.

### Run the app

```bash
flutter run
```

For a specific device:

```bash
flutter run -d <device-id>
```

## Development Commands

```bash
# Format Dart files
dart format lib test

# Analyze the project
flutter analyze

# Run tests
flutter test

# Refresh generated code when applicable
dart run build_runner build --delete-conflicting-outputs

# Build an Android debug APK
flutter build apk --debug

# Review dependency updates
flutter pub outdated
```

## Testing and Quality

The project should be validated at three levels:

1. **Static quality:** `dart format` and `flutter analyze`.
2. **Automated tests:** `flutter test` for providers, models, use cases, and
	 widgets.
3. **Manual device checks:** authentication, discovery, playback, seek/queue,
	 download/import/delete, offline transitions, localization, and theme changes.

When adding a feature, keep tests close to its domain and presentation layers.
Do not rely on live music providers in unit tests; use fake data sources and
repository implementations.

## Known Limitations and Roadmap

- Third-party music endpoints can change response formats, availability, or
	terms of use; adapters should be monitored and tested independently.
- Full production audio streaming, lyrics synchronization, equalizer behavior,
	sleep timer, and waveform visualization require further implementation.
- Firebase rules and production OAuth restrictions must be finalized per
	deployment environment.
- More automated coverage is recommended for player state, offline downloads,
	network failure recovery, and authentication flows.
- A dedicated CI workflow should run formatting, analysis, tests, and build
	checks on every pull request.

## Public Repository Checklist

- [ ] Confirm `.env` is ignored and no secrets are tracked.
- [ ] Run a secret scanner before pushing the first public commit.
- [ ] Review Firebase project settings, OAuth authorized domains, and API
	restrictions.
- [ ] Lock down Firestore and Storage rules.
- [ ] Check third-party music APIs and assets for permitted use and attribution.
- [ ] Add screenshots or a demo video to the GitHub repository.
- [ ] Add a license that matches how you want others to use the code.
- [ ] Run `flutter analyze`, `flutter test`, and a release-mode smoke test.

## License

No license has been selected for this repository yet. Until a license is added,
the default copyright position applies and others should not assume they may
copy, modify, or redistribute the code. Add a `LICENSE` file before treating
this as an open-source project.

## Acknowledgements

Music Beats is built with Flutter and open-source packages listed in
`pubspec.yaml`. Third-party names, APIs, artwork, fonts, and music sources
remain subject to their respective licenses and terms of service.
