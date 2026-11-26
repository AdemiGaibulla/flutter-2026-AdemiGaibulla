
# Practice 11 

## Level 1 

Tested the following requests:

| Request | Status | Result |
|---|---:|---|
| GET /users | 200 | Success |
| GET /users/1 | 200 | Success |
| GET /users/999 | 404 | User not found |
| POST /users | 201 | User created |
| GET /users?id=3 | 200 | Success |

### JSON structure

**User fields:**
- id
- name
- username
- email
- address
- phone
- website
- company

**Address fields:**
- street
- suite
- city
- zipcode
- geo

**Geo fields:**
- lat
- lng

**Company fields:**
- name
- catchPhrase
- bs

## Level 2

Implemented:
- `User`, `Address`, and `Geo` models.
- `fromJson()` and `toJson()` methods.
- Nullable `website` field.
- Company record.
- `phoneDigits` getter.
- Equality and `hashCode` based on user ID.
- Tested JSON serialization and deserialization.

## Level 3

Implemented:
- `ApiClient` with injected `http.Client`.
- HTTP GET and POST requests.
- 10-second request timeout.
- Centralized request headers.
- HTTP status code handling.
- Custom API exceptions:
    - `NoConnectionException`
    - `UnauthorizedException`
    - `NotFoundException`
    - `ServerException`
    - `BadResponseException`
- JSON response decoding.
- `UserRepository` methods:
    - `getAll()`
    - `getById()`
    - `create()`

## Level 4

Implemented:
- `UsersModel` using `ChangeNotifier`.
- Loading, success, and error states.
- Users list screen.
- Retry functionality.
- Pull-to-refresh using `RefreshIndicator`.
- User details screen.
- Provider for state management.

## Level 5 

Tested network behavior:

- Airplane mode: connection error appeared immediately.
- Successful GET request: HTTP 200.
- Successful POST request: HTTP 201.
- Created user appeared at the top of the list.
- Save button was disabled while the request was in progress.
- Prevented multiple POST requests from repeated button taps.
