# Architecture Decisions

Each decision describes the chosen approach and an alternative that was considered.

| # | Decision | Chosen approach | Rejected alternative |
|---|---|---|---|
| 1 | Project structure | Feature-first architecture | Organizing all files by technical layer |
| 2 | State management | ChangeNotifier | Using a more complex state management package |
| 3 | Data access | Repository pattern | Calling APIs directly from screens |
| 4 | HTTP requests | A shared ApiClient | Creating separate HTTP clients in every feature |
| 5 | Authentication | Store tokens with Flutter Secure Storage | Saving tokens in SharedPreferences |
| 6 | Offline catalogue | Cache API responses in local files | Showing an empty catalogue without internet |
| 7 | Testing mode | Use dart-define to enable fake repositories | Replacing production code manually for tests |
| 8 | Meal catalogue | Use TheMealDB as a public recipe API | Maintaining a custom recipe database |
| 9 | Weekly plans | Use MockAPI for CRUD operations | Storing weekly plans only in memory |
| 10 | Search | Debounce API search requests | Sending a request after every keystroke |
| 11 | Localization | Support English, Russian, and Kazakh | Keeping all interface text in one language |
| 12 | Themes | Support light and dark themes | Using only the default light theme |
| 13 | Adaptive layout | Use LayoutBuilder for wider screens | Using the same fixed layout on every screen |
| 14 | API errors | Use custom ApiException subclasses | Displaying raw HTTP errors in the UI |
| 15 | Release build | Sign and obfuscate the Android release APK | Distributing an unsigned debug APK |