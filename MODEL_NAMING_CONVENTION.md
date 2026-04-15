# Model Classes Naming Convention & Organization Guide

## 📋 Executive Summary

اس guide میں تمام model classes کو folder structure کے ساتھ descriptive نام دیے جائیں گے تاکہ code readable اور maintainable بنے۔

---

## ✅ COMPLETED RENAMES (100%)

### 1. Music Player Song Model

**File**: `lib/feature/music_player/domain/models/song_model.dart`
```dart
// Before
class Song { }

// After
class MusicPlayerSongModel { }
```

**Updated In**:
```
✅ song_model.dart (definition)
✅ home_music_item_model.dart (fromSongModel factory)
✅ music_home_screen.dart (List<MusicPlayerSongModel>)
✅ track_to_song_extension.dart (toSong() return type)
✅ music_player_provider.dart (loadAndPlaySong, initializeWithPlaylist)
✅ music_player_screen.dart (_shareSong parameter)
✅ queue_bottom_sheet.dart (playlist param)
✅ audio_player_service.dart (loadSong param)
```

**Benefits**:
- ✅ Clear that this is from music_player feature
- ✅ Indicates it's a model class
- ✅ Avoids generic "Song" naming conflicts

---

## 🔄 REMAINING RENAMES

### 2. Home Music Track Model

**File**: `lib/feature/music_bottom_bar_screens/home_music/data/models/track_model.dart`
```dart
// Before
class TrackModel extends TrackEntity { }

// After  
class HomeMusicTrackModel extends TrackEntity { }
```

**References to Update** (24 locations):
```
❌ jiosaavn_remote_data_source.dart
   - List<TrackModel> getTopCharts()
   - List<TrackModel> getDailyTrending()
   - return TrackModel(...)

❌ home_music_item_model.dart
   - factory HomeMusicItemModel.fromTrackModel(TrackModel track)

❌ music_home_screen.dart
   - void _onPlaylistPlayTap(int index, List<TrackModel> tracks)

❌ get_top_charts_usecase.dart
   - ResultFuture<List<TrackModel>>

❌ home_repository_impl.dart
   - ResultFuture<List<TrackModel>>

❌ get_daily_trending_usecase.dart
   - ResultFuture<List<TrackModel>>

❌ home_state.dart
   - List<TrackModel>? topCharts
   - List<TrackModel>? dailyTrending

❌ track_to_song_extension.dart
   - trackListToSongList(List<TrackModel> tracks)
```

**Implementation Steps**:
```bash
# 1. Rename in track_model.dart
class TrackModel → class HomeMusicTrackModel

# 2. Replace in all files (use IDE Find & Replace)
Find: TrackModel
Replace: HomeMusicTrackModel

# 3. Update factory method
return TrackModel( → return HomeMusicTrackModel(
```

---

### 3. Home Music Playlist Model

**File**: `lib/feature/music_bottom_bar_screens/home_music/data/models/playlist_model.dart`
```dart
// Before
class PlaylistModel extends PlaylistEntity { }

// After
class HomeMusicPlaylistModel extends PlaylistEntity { }
```

**Locations to Find**:
```
? lib/feature/music_bottom_bar_screens/home_music/data/datasources/
? lib/feature/music_bottom_bar_screens/home_music/presentation/states/
? lib/feature/music_bottom_bar_screend/home_music/presentation/view/
```

---

### 4. Auth Login Request Model

**File**: `lib/feature/auth/music_login/data/models/login_request_model.dart`
```dart
// Before
class LoginRequestModel { }

// After
class AuthLoginRequestModel { }
```

**Locations**:
```
? music_login service/repository files
? music_login provider files
```

---

### 5. Auth Sign Up Request Model

**File**: `lib/feature/auth/music_sign_up/data/models/sign_up_request_model.dart`
```dart
// Before  
class SignUpRequestModel { }

// After
class AuthSignUpRequestModel { }
```

**Locations**:
```
? music_sign_up service/repository files
? music_sign_up provider files
```

---

## 📊 Model Organization Structure

```
lib/feature/
├── music_player/
│   └── domain/models/
│       ├── song_model.dart
│       │   └── MusicPlayerSongModel ✅
│       └── player_state_model.dart
│           └── PlayerStateModel ✅
│
├── music_bottom_bar_screens/home_music/
│   ├── data/models/
│   │   ├── home_music_item_model.dart
│   │   │   └── HomeMusicItemModel ✅
│   │   ├── track_model.dart
│   │   │   └── HomeMusicTrackModel ❌
│   │   └── playlist_model.dart
│   │       └── HomeMusicPlaylistModel ❌
│   └── domain/
│       └── entities/
│           ├── track_entity.dart
│           ├── playlist_entity.dart
│           └── home_music_item_entity.dart
│
└── auth/
    ├── music_login/data/models/
    │   └── login_request_model.dart
    │       └── AuthLoginRequestModel ❌
    └── music_sign_up/data/models/
        └── sign_up_request_model.dart
            └── AuthSignUpRequestModel ❌
```

---

## 🎯 Naming Convention Pattern

### Pattern
```
[Feature]_[SubFeature]_[EntityType]Model

OR for simpler cases:

[Feature][EntityType]Model
```

### Examples
```
✅ MusicPlayerSongModel      // music_player + Song
✅ HomeMusicTrackModel        // home_music + Track  
✅ HomeMusicPlaylistModel     // home_music + Playlist
✅ HomeMusicItemModel         // home_music + Item
✅ AuthLoginRequestModel      // auth + login + Request
✅ AuthSignUpRequestModel     // auth + signup + Request
```

### NOT
```
❌ Song                       // Too generic
❌ TrackModel                 // Ambiguous origin
❌ PlaylistModel              // Could be from any feature
❌ LoginRequestModel          // No feature indication
```

---

## 🚀 Implementation Checklist

- [x] Rename `Song` → `MusicPlayerSongModel`
  - [x] Update song_model.dart
  - [x] Update all imports
  - [x] Update all usages

- [ ] Rename `TrackModel` → `HomeMusicTrackModel`
  - [ ] Update track_model.dart class definition
  - [ ] Update factory methods
  - [ ] Update all imports (24 files)
  - [ ] Update all usages

- [ ] Rename `PlaylistModel` → `HomeMusicPlaylistModel`
  - [ ] Update playlist_model.dart class definition
  - [ ] Update factory methods
  - [ ] Update all imports
  - [ ] Update all usages

- [ ] Rename `LoginRequestModel` → `AuthLoginRequestModel`
  - [ ] Update login_request_model.dart class definition
  - [ ] Update all imports
  - [ ] Update all usages

- [ ] Rename `SignUpRequestModel` → `AuthSignUpRequestModel`
  - [ ] Update sign_up_request_model.dart class definition
  - [ ] Update all imports
  - [ ] Update all usages

---

## 📝 How to Perform Remaining Renames (IDE Method)

### Using VS Code Find & Replace:

1. **Open Find & Replace**: `Ctrl+H` (or `Cmd+H` on Mac)

2. **For HomeMusicTrackModel**:
   - **Find**: `TrackModel`
   - **Replace**: `HomeMusicTrackModel`
   - **Replace All** (carefully - only in feature folder)

3. **For HomeMusicPlaylistModel**:
   - **Find**: `class PlaylistModel`
   - **Replace**: `class HomeMusicPlaylistModel`

4. **For Auth Models**:
   - **Find**: `LoginRequestModel`
   - **Replace**: `AuthLoginRequestModel`
   - **Find**: `SignUpRequestModel`
   - **Replace**: `AuthSignUpRequestModel`

### Safety Tips:
- [ ] Always preview replacements before applying
- [ ] Work on one rename at a time
- [ ] Commit changes to git after each rename
- [ ] Run `flutter analyze` to check for errors
- [ ] Test affected features

---

## 📚 Benefits of This Naming Convention

| Benefit | Details |
|---------|---------|
| **Clarity** | Instantly know which feature a model belongs to |
| **Maintainability** | Easy to find related models |
| **Conflicts** | No naming conflicts between features |
| **Scalability** | Easy to add new features |
| **Documentation** | Models are self-documenting |
| **Readability** | Clear intent in code |

---

## 📌 Notes

- All models should follow this pattern
- File names stay the same (song_model.dart, track_model.dart, etc)
- Only CLASS names are updated
- This improves code searchability and readability
- Future developers will understand model organization instantly

---

**Status**: Song rename ✅ COMPLETE | Remaining renames 🔄 PENDING
**Last Updated**: April 15, 2026
