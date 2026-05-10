# 🧩 MindTiles — Flutter Puzzle Game

A calming sliding tile puzzle game built with Flutter.

## Features
- 100 levels across 3 grid sizes (3×3, 4×4, 5×5)
- Star rating system based on move count
- Daily challenge with date-seeded puzzles
- Offline-first with Hive local storage
- Smooth 150ms animated tile movement
- Sound & haptics settings

## Project Structure

```
lib/
├── main.dart                        # Entry point, Hive init
├── app/
│   ├── home_screen.dart             # Home with progress card
│   ├── routes.dart                  # GoRouter config
│   └── theme.dart                   # Material 3 theme + tile colors
├── features/
│   ├── puzzle_engine/
│   │   ├── puzzle_screen.dart       # Main game screen
│   │   ├── models/
│   │   │   ├── tile.dart            # Tile data model
│   │   │   └── puzzle_state.dart    # Puzzle state + solved logic
│   │   ├── controllers/
│   │   │   └── puzzle_controller.dart  # Riverpod StateNotifier
│   │   └── widgets/
│   │       ├── puzzle_grid.dart     # Animated tile grid
│   │       ├── puzzle_stats_bar.dart # Moves + timer display
│   │       └── solved_overlay.dart  # Win screen overlay
│   ├── levels/
│   │   ├── levels_screen.dart       # Grid of all levels
│   │   ├── models/level_definition.dart
│   │   ├── data/level_definitions.dart  # 100 level configs
│   │   └── controllers/levels_controller.dart
│   ├── daily_challenge/
│   │   └── daily_challenge_screen.dart
│   └── settings/
│       └── settings_screen.dart
├── shared/
│   ├── models/level_progress.dart   # Hive model for save data
│   └── widgets/mt_button.dart       # Reusable button component
test/
└── puzzle_controller_test.dart
```

## Getting Started

### Prerequisites
- Flutter 3.16+
- Dart 3.0+

### Setup

```bash
# Install dependencies
flutter pub get

# Generate Hive adapters
flutter pub run build_runner build --delete-conflicting-outputs

# Run the app
flutter run

# Run tests
flutter test
```

## Tech Stack

| Layer            | Package                  |
|------------------|--------------------------|
| State Management | flutter_riverpod 2.x     |
| Local Storage    | hive + hive_flutter      |
| Navigation       | go_router                |
| Animations       | Flutter built-in         |
| Testing          | flutter_test + mocktail  |

## Next Steps
- [ ] Add `audioplayers` sound effects on tile move & solve
- [ ] Integrate `flutter_vibrate` for haptic feedback
- [ ] Add `lottie` confetti animation on solve
- [ ] Build global leaderboard with Firebase
- [ ] Add color-blind accessibility mode
