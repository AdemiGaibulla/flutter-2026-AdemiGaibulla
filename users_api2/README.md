# users_api2

Flutter application for managing users, built with feature-first architecture and dependency injection.

## Architecture
- Feature-first project structure
- Repository interface with HTTP and fake implementations
- Constructor-based dependency injection
- Separate UI widgets and data models
- API error handling with custom exceptions

## Testing
- Model parsing tests
- UsersModel tests with FakeUserRepository
- HTTP repository error-handling tests
- Widget tests for offline state and retry functionality

## Quality Checks

PS C:\dev\projects\users_api2> dart format .
Formatted 32 files (5 changed) in 0.46 seconds. 

PS C:\dev\projects\users_api2> flutter analyze
Analyzing users_api2...                                                 
No issues found! (ran in 4.3s)

PS C:\dev\projects\users_api2> flutter test
00:05 +11: All tests passed! 

PS C:\dev\projects\users_api2> bash tool/check_layers.sh
Checking architecture layers...
1. Checking HTTP imports...
2. Checking Flutter Material imports...
   Done

