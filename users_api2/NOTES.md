# Practice 12 

## Level 1
- Rev[NOTES.md](NOTES.md)iewed six packages: shared_preferences, flutter_secure_storage, path_provider, image_picker, permission_handler, url_launcher.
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

# Practice 13
## Level 4
Extracted the header, error view, empty view, and users list into separate widgets.

**Why widgets instead of methods?**
- Support `const` constructors.
- Have independent build boundaries.
- Are easier to test, reuse, and inspect in DevTools.
- Make the main screen cleaner and easier to maintain.

**Tests:** All 10 tests passed, including offline error and Retry functionality.

## Level 5
**Stack Trace Investigation**

Passed a numeric `lat` value instead of a String. The test failed with a type cast error in `Geo.fromJson()`.

The stack trace showed the call chain: `User.fromJson()` → `Address.fromJson()` → `Geo.fromJson()`.

The issue occurred because the parser expected a String but received a double.

**Error Handling and Logging**

- Reproduced a JSON type error by passing `lat` as a number instead of a String.
- Investigated the stack trace to locate the issue in `Geo.fromJson()`.
- Verified that `HttpUserRepository` converts `TypeError` into `BadResponseException`.
- Checked the project for `print()` calls. No application-level calls were found.
- `flutter analyze` completed with no issues.

# Practice 14 

## Versioning

- Version name (1.0.1) is displayed to users.
- Build number (2) is used by the store.
- Build number must increase with every new upload.