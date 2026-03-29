<p align="center">
  <img src="screenshots/app_icon.jpg" width="120" alt="CineVerse Icon" />
</p>

<h1 align="center">CineVerse</h1>

<p align="center">
  <strong>The Cinema Experience</strong><br/>
  A beautiful, production-ready movie discovery app built with Flutter, powered by the TMDb API.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.11+-02569B?logo=flutter" />
  <img src="https://img.shields.io/badge/Dart-3.11+-0175C2?logo=dart" />
  <img src="https://img.shields.io/badge/Platform-iOS%20%7C%20Android-lightgrey" />
  <img src="https://img.shields.io/badge/License-MIT-green" />
</p>

---

## Screenshots

### Home & Movie Detail

<p align="center">
  <img src="screenshots/01_splash.png" width="180" />
  <img src="screenshots/02_home.png" width="180" />
  <img src="screenshots/03_home_scroll.png" width="180" />
  <img src="screenshots/04_movie_detail.png" width="180" />
</p>

### Discover & Search

<p align="center">
  <img src="screenshots/06_discover.png" width="180" />
  <img src="screenshots/07_discover_romance.png" width="180" />
  <img src="screenshots/08_discover_filter.png" width="180" />
  <img src="screenshots/09_search.png" width="180" />
</p>

### Watchlist, Profile & Settings

<p align="center">
  <img src="screenshots/10_watchlist.png" width="180" />
  <img src="screenshots/11_profile.png" width="180" />
  <img src="screenshots/12_settings_1.png" width="180" />
  <img src="screenshots/13_settings_2.png" width="180" />
</p>

---

## Features

- **Home** — Trending, Now Playing, Top Rated, and Upcoming movies with auto-scrolling featured banner
- **Discover** — Browse movies by genre with advanced filter (genre, year, rating, sort)
- **Search** — Real-time debounced search across movies, TV shows, and people with search history
- **Movie Detail** — Full movie info with cast, trailers (YouTube), episode list, similar & recommended movies
- **Person Detail** — Actor/director profiles with filmography
- **Watchlist** — Save movies locally (Hive) with TMDb account sync, list/grid view toggle
- **Profile** — User stats (Watchlist, Ratings, Reviews) with TMDb account integration
- **Settings** — Dark/Light/Auto theme, accent color, animations, glass effects, font size, video quality, notifications, biometric lock, cache management, multi-language (EN/VI)
- **Auth** — TMDb account login or guest mode with Google Sign-In

## Architecture

Clean Architecture with 3 layers:

```
lib/
├── main.dart                    # App entry point
├── app.dart                     # MaterialApp.router setup
├── core/
│   ├── constants/               # App constants, strings
│   ├── theme/                   # Dark & Light themes, colors, typography
│   ├── router/                  # GoRouter configuration
│   ├── network/                 # Dio client, interceptors
│   ├── storage/                 # Hive service
│   ├── l10n/                    # ARB localization files
│   └── utils/                   # Date formatter, extensions
├── features/
│   ├── auth/                    # TMDb authentication
│   ├── home/                    # Home screen with movie sections
│   ├── discover/                # Genre/filter browsing
│   ├── search/                  # Search with debounce
│   ├── movie_detail/            # Movie detail + cast + trailers
│   ├── person_detail/           # Actor/director profiles
│   ├── watchlist/               # Local + remote watchlist
│   └── settings/                # Theme, language, account
└── shared/
    ├── widgets/                 # Reusable UI components
    └── providers/               # Theme & connectivity providers
```

## Tech Stack

| Category | Technology |
|----------|-----------|
| **State Management** | Riverpod (flutter_riverpod + hooks_riverpod) |
| **Navigation** | GoRouter with StatefulShellRoute |
| **HTTP** | Dio + Pretty Logger |
| **Local Storage** | Hive |
| **Models** | Freezed + json_serializable |
| **Images** | cached_network_image |
| **Video** | WebView (YouTube) |
| **Auth** | Firebase Auth + Google Sign-In |
| **Theme** | Material 3 — Dark (Netflix-style) + Light + Auto |
| **i18n** | flutter_localizations + ARB files (EN/VI) |
| **Animations** | flutter_animate + Lottie |
| **UI** | Google Fonts, Shimmer, Glass effects |

## Theming

### Dark Theme (Default)
- Background: `#0A0A0F` | Surface: `#141420` | Card: `#1C1C2E`
- Primary: `#E50914` (Netflix Red) | Accent: `#F5C518` (Gold)

### Light Theme
- Background: `#F5F5F7` | Surface: `#FFFFFF` | Card: `#FFFFFF`
- Same accent colors

## Getting Started

### Prerequisites

- Flutter SDK >= 3.11.0
- Dart SDK >= 3.11.0

### Get a TMDb API Key

1. Create an account at [themoviedb.org](https://www.themoviedb.org/)
2. Go to Settings > API > Request an API Key
3. Copy your **API Key (v3 auth)** and **Read Access Token (v4 auth)**

### Setup

```bash
# Clone the repo
git clone https://github.com/TrietKun/Cineverse.git
cd Cineverse

# Create .env file from example
cp .env.example .env

# Add your TMDb credentials to .env
# TMDB_API_KEY=your_key
# TMDB_ACCESS_TOKEN=your_token

# Install dependencies
flutter pub get

# Generate code (freezed, json_serializable)
dart run build_runner build --delete-conflicting-outputs

# Run the app
flutter run
```

## API Attribution

This product uses the [TMDb API](https://www.themoviedb.org/) but is not endorsed or certified by TMDb.

## License

This project is licensed under the MIT License.
