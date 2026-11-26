# Practice 12 

## Level 1
- Reviewed six packages: shared_preferences, flutter_secure_storage, path_provider, image_picker, permission_handler, url_launcher.
- `^` allows compatible versions; without it, the version is exact.
- `pubspec.lock` stores resolved dependency versions.
- `flutter pub outdated` checks for newer versions.

## Level 2 
- SettingsModel saves dark mode and selected city using SharedPreferencesAsync.
- Settings are loaded before runApp().
- Settings persist after restart.

## Level 3 
- SecureStore uses FlutterSecureStorage.
- AuthModel handles login and logout.
- ApiClient automatically adds the Bearer token.
- SharedPreferences is not suitable for storing secrets.

## Level 4 
- UsersCache saves users in `users.json`.
- `getApplicationDocumentsDirectory()` stores persistent files.
- Cached users are displayed when there is no internet connection.
- `getTemporaryDirectory()` may be cleared by the operating system.

## Level 5
- ImagePicker selects photos from the gallery and camera.
- Camera permission is requested only when needed.
- Handles granted, denied, permanentlyDenied and restricted states.
- Photos are saved in Documents as `avatar.jpg`.
- SharedPreferencesAsync stores the photo path.
- url_launcher opens email, phone and website links.