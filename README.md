# Flic TV Assignment

A Flutter-based OTT video streaming application built with clean architecture and BLoC state management.

## Features

- Browse video categories with horizontal carousel
- Video playback with custom controls
- Clean architecture with BLoC/Cubit pattern
- Mock data integration

## Prerequisites

- [Flutter SDK](https://flutter.dev/docs/get-started/install) (3.9.2 or higher)
- An IDE (VS Code, Android Studio, or IntelliJ IDEA)

## Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/Sudhanshu124/flick_tv.git
   cd flic_tv_assignment
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

## Run the App

1. **Check connected devices:**
   ```bash
   flutter devices
   ```

2. **Run the app:**
   ```bash
   flutter run
   ```

3. **Build APK (Android):**
   ```bash
   flutter build apk
   ```

## Tech Stack

- **flutter_bloc** - State management
- **video_player** - Video playback
- **cached_network_image** - Image caching
- **equatable** - Value equality

## Project Structure

```
lib/
├── data/models/          # Data models
├── domain/repositories/  # Repository layer
└── presentation/         # UI, widgets, and state management
```

## License

Created as an assignment for Flic TV.
