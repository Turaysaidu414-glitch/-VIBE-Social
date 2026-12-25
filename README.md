# VIBE-Social Flutter starter

This is the first UI scaffold for the VIBE-Social Android and iOS app.

## Requirements
- Flutter SDK (stable)
- Android Studio / Android SDK for Android builds
- macOS with Xcode, or a cloud iOS build service such as Codemagic, for iOS builds

## Run it
1. Unzip this folder.
2. Open a terminal in this folder.
3. Run `flutter create .` to generate the Android and iOS platform folders.
4. Run `flutter pub get`.
5. Run `flutter run`.

## Current scaffold
- Material 3 interface
- Light and dark themes with a theme toggle
- Bottom navigation: Home, Discover, Create, Inbox, Profile
- Sample feed and story row

The sample feed is UI only. Authentication, Supabase, real uploads, chat, calls,
moderation and creator monetization are not connected yet.

## Next implementation stage
Connect Supabase authentication and profile creation, then add the database schema
and secure storage policies before implementing uploads and real-time messaging.
