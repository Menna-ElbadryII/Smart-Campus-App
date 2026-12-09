Smart Campus App

A Flutter application built to help students organize their daily academic activities in one place. The app combines offline-capable class schedule management, real-time campus announcements, external campus information feeds, and user profile management.

Features

Authentication & User Profile (LoginScreen, ProfileScreen)

Secure user sign-in and session management using Firebase Authentication.

Persistent user profile details synced with Cloud Firestore and local theme preferences (Light/Dark mode).

Live Campus Announcements (AnnouncementsScreen)

Real-time announcement feed powered by Firebase Realtime Database (campus_announcements).

Supports creating, editing, and deleting announcements with automatic live updates across active sessions.

Offline Class Schedule (ScheduleScreen)

Local schedule management using Hive (backed by IndexedDB on Flutter Web) so students can view, add, update, and remove classes without an active internet connection.

Campus Information Feed (CampusInfoScreen)

Fetches dynamic campus posts over HTTP from an external REST API (JSONPlaceholder) with timeout and network error handling.

Accessible Navigation 

Bottom navigation bar connecting core screens with clear contrast and responsive text scaling.

Tech Stack

Framework: Flutter (Dart)

Backend & Cloud Services:

Firebase Authentication

Firebase Realtime Database

Cloud Firestore

Local Storage:

Hive & hive_flutter (offline schedule persistence)

shared_preferences (lightweight app settings/theme state)

Networking: http package (JSONPlaceholder REST API)

Project Structure

```
lib/
├── models/
│   ├── announcement.dart
│   ├── campus_info_item.dart
│   ├── course_item.dart
│   └── user_profile.dart
├── screens/
│   ├── campus_info_screen.dart
│   ├── home_screen.dart
│   ├── login_screen.dart
│   ├── profile_screen.dart
│   └── schedule_screen.dart
├── services/
│   ├── auth_service.dart
│   ├── campus_info_service.dart
│   ├── firestore_service.dart
│   └── realtime_db_service.dart
├── widgets/
│   └── user_avatar.dart
├── firebase_options.dart
└── main.dart
```

Offline & Real-Time Behavior

Offline Mode: Class schedule entries are saved locally via Hive so they remain available across page reloads and offline sessions.

Real-Time Sync: Announcements listen to database stream updates (onValue), reflecting new posts, edits, and deletions without requiring a manual reload.