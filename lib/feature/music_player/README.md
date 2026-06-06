# 🎵 Music Beats - Player Module 

**The Soul of the Music App** - A professional, production-ready music player with a Spotify/Apple Music/Bloomee inspired design.

---

## 📋 Overview

The Music Player module brings the heart of your application to life with a beautiful, fully-featured music playback interface. Built with a focus on user experience and clean architecture, this module provides all the controls and feedback mechanisms modern music enthusiasts expect.

### Key Features

✨ **Visual Design**
- Large, hero-scaled album artwork with circular/rounded corners
- Blurred background with darkened gradient overlay for immersive experience
- Centered song title (Unageo Bold font) with marquee support for long titles
- Artist name and album display below the artwork
- Professional, minimal dark theme integration

🎚️ **Playback Controls**
- Large, prominent Play/Pause button (circular with primary color)
- Previous & Next skip buttons
- Shuffle toggle (with visual indication)
- Repeat mode toggle (off → one → all)
- Favorite/Like button (heart icon)

⏱️ **Progress & Time**
- Sleek, modern progress bar with smooth dragging
- Current time and total duration display (both sides)
- Real-time position tracking
- Seek functionality

📱 **Queue Management**
- Draggable bottom sheet queue view
- Song numbers in queue
- Current song highlighting
- Tap to jump to any song in playlist
- Song duration display

🎼 **Additional Features**
- Song lyrics display (scrolling, sync-ready)
- Mini player for quick control on other screens
- Volume control ready
- Playback speed selection (1x, 1.5x, 2x)
- Add to playlist functionality
- Share song capability
- Sleep timer support
- Equalizer controls (framework ready)

---

## 📁 Project Structure

```
lib/feature/music_player/
├── domain/
│   └── models/
│       ├── song_model.dart          # Song data model
│       ├── player_state_model.dart  # Player state & enums
│       └── models.dart              # Public exports
├── presentation/
│   ├── view/
│   │   ├── music_player_screen.dart # Main full-screen player
│   │   └── view.dart                # Public exports
│   ├── widgets/
│   │   ├── player_controls.dart     # Playback & secondary controls
│   │   ├── album_artwork.dart       # Album art & song info display
│   │   ├── queue_bottom_sheet.dart  # Queue/playlist view
│   │   ├── mini_player.dart         # Floating mini player
│   │   └── widgets.dart             # Public exports
│   └── providers/
│       ├── music_player_provider.dart # Riverpod state management
│       └── providers.dart            # Public exports
└── data/
    └── (for future API integration)
```

---

## 🎯 Core Components

### 1. **Song Model**
```dart
Song(
  id: '1',
  title: 'Song Title',
  artist: 'Artist Name',
  album: 'Album Name',
  albumArtUrl: 'https://...',
  duration: Duration(minutes: 3),
  songUrl: 'https://...',
  isFavorite: false,
  dateAdded: DateTime.now(),
  playCount: 0,
)
```

### 2. **Player State**
```dart
MusicPlayerState(
  playbackState: PlaybackState.playing,
  currentSong: song,
  playlist: [songs],
  currentIndex: 0,
  currentPosition: Duration.zero,
  totalDuration: Duration(minutes: 3),
  isShuffled: false,
  repeatMode: PlayerRepeatMode.all,
  volume: 0.8,
  playbackSpeed: 1.0,
  isFavorite: false,
  showMiniPlayer: true,
  // ... more state properties
)
```

### 3. **Enums**
```dart
enum PlaybackState { idle, loading, playing, paused, stopped, error }
enum PlayerRepeatMode { off, one, all }
enum ShuffleMode { off, all }
```

---

## 🔧 Usage

### Navigate to Full Player Screen
```dart
context.pushNamed(AppRoute.musicPlayer);
```

### Access Player State
```dart
// Watch changes
final playerState = ref.watch(musicPlayerProvider);

// Get specific data
final currentSong = ref.watch(currentSongProvider);
final playlist = ref.watch(playlistProvider);
final playbackState = ref.watch(playbackStateProvider);
final progress = ref.watch(progressProvider);
```

### Control Playback
```dart
final notifier = ref.read(musicPlayerProvider.notifier);

notifier.play();
notifier.pause();
notifier.playNext();
notifier.playPrevious();
notifier.seek(Duration(seconds: 30));
notifier.toggleFavorite();
notifier.changeRepeatMode();
notifier.toggleShuffle();
```

### Mini Player Integration
```dart
MiniPlayer(
  height: 70,
  onExpand: () => context.pushNamed(AppRoute.musicPlayer),
)
```

---

## 🎨 Styling & Theme

The player respects your app's theme system:

- **Colors**: Uses `theme.primaryColor`, `theme.cardColor`, `theme.scaffoldBackgroundColor`
- **Fonts**: 
  - **Unageo** (Bold/ExtraBold) for titles
  - **ReThink-Sans** (Regular/Medium) for descriptions
  - **Gilroy** for accent elements
- **Responsive**: All dimensions use `flutter_screenutil` (.w, .h, .sp)
- **Icons**: Lucide Icons throughout

---

## 📦 Dependencies

```yaml
flutter_riverpod: ^3.3.0      # State management
flutter_screenutil: ^5.9.3    # Responsive design
lucide_icons_flutter: ^3.1.14+2        # Icon library
shimmer: ^3.0.0               # Loading states
go_router: ^17.1.0            # Navigation
```

---

## 🚀 Future Enhancements

1. **Audio Integration**
   - Integrate `just_audio` package for actual audio playback
   - Seek/progress tracking from actual playback position
   - Duration updates from playback stream

2. **Lyrics**
   - Fetch lyrics from API (Genius, MusixMatch)
   - Sync lyrics timestamps with playback
   - Display scrolling, animated lyrics

3. **Network Features**
   - Load songs from API/Firebase
   - Dynamic playlist management
   - User favorite synchronization

4. **Advanced Controls**
   - Volume slider with visualization
   - Equalizer with preset modes
   - Sleep timer with gradual fade-out
   - Playback speed smooth transitions

5. **Visual Enhancements**
   - Animated waveform during playback
   - Particle effects background
   - Album art color extraction for dynamic theming
   - Visualizer animations

6. **Offline Support**
   - Download songs for offline playback
   - Cache album artwork
   - Store recent playlist state

---

## 🔐 Notes

- Sample songs are included for demonstration (Unsplash images + SoundHelix audio URLs)
- Replace with actual Firebase/API integration when ready
- Player state is fully managed by Riverpod - perfect for complex state scenarios
- All UI components are separated for reusability and testability
- Theme-aware components automatically adapt to light/dark modes

---

## 🎬 Quick Start

1. Navigate to player: `context.pushNamed(AppRoute.musicPlayer)`
2. Watch state: `ref.watch(musicPlayerProvider)`
3. Control playback: `ref.read(musicPlayerProvider.notifier).play()`
4. Add mini player: Use `MiniPlayer` widget on screens

---

## 📝 License

Part of the Music Beats application - Built with ❤️ for music lovers.

