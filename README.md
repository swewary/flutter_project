# Flutter Boilerplate Project

## 📚 Table of Contents
- [How to Run](#how-to-run)
- [Environment Setup](#environment-setup)
- [Project Architecture](#project-architecture)
- [Completed Tasks](#completed-tasks)
- [Pending Work](#pending-work)
- [Future Scope](#future-scope--improvements)
- [Demo](#demo)
- [Packages Used](#packages-used)


## How to Run

- Ensure Flutter SDK is installed (tested with Flutter 3.32.4)     
- Run `flutter pub get`
- Run `flutter run`

## Environment Setup

- Flutter SDK: **3.32.4**
- Dart SDK: **3.8.1**
- Uses Dart null safety and ✅ Up-to-date stable Flutter

## 🔐 Environment Configuration (.env)

This project uses [flutter_dotenv](https://pub.dev/packages/flutter_dotenv) to manage environment variables such as the API base URL.

### 📁 Step 1: Create a `.env` file

- At the root of the project (same level as `pubspec.yaml`), create a file named .env
- Write a variable `API_BASE_URL` and assign the API url as value
- For Test purpose I added the url as default and not added the .env file in .gitignore


## Project Architecture

- MVVM pattern implemented:
    - **Models:** Data representation (`models/`)
    - **Providers:** Business logic and state management (`providers/`)
    - **Views:** UI (`views/`)
    - **Services:** Network calls (`services/`)
    - **Themes:** App theming (`core/themes/`)
    - **Routes:** App Routing and Page Navigation (`core/routes/`)
    - **Network:** App Network (`core/network/`)
- Uses `Provider` for state management.

## Completed Tasks

- Project scaffold with navigation and theming
- Network client using native `http` package
- State management with Provider
- Showing the list of “Flutter” repositories sorted by star count (most popular first) in Home Page
- Showing the detail page displays information about the repository owner to the Repo Details Page

## Pending Work

- Caches the repository list to improve performance and reduce API calls

## Future Scope & Improvements

- Integrate secure storage for tokens
- Add localization support
- Integrate CI/CD pipelines
- Add persistent storage support (e.g., Hive, SQLite)
- Implement feature modules with better routing


## Demo

[🎬 Watch Video Demo](media/screenVideo)

[App Screenshot](media/screenshot)

[APK For Test](media/apk)



## Packages Used

This project minimizes third-party package usage to align with best practices. Only essential, lightweight, and well-maintained packages are included.

| Package | Purpose | Version | Reason for Use |
|--------|---------|----------------|--------------|
| provider | State management | ✅ Up-to-date | Lightweight, official Flutter recommendation |
| http | Network requests | ✅ Up-to-date | Native API communication |
| flutter_dotenv | Environment variables | ✅ Up-to-date | Safe config management |
| shared_preferences | Local storage | ✅ Up-to-date | Simple persistent key-value store |
| flutter_localizations | Localization support | ✅ Up-to-date | Required for i18n/l10n |
| intl | Localization support | ✅ Up-to-date | Required for Flutter Localizations |
| flutter_lints | Static code analysis & lint rules | ✅ Up-to-date | Enforces Dart best practices and helps maintain consistent, clean code |

> ✅ All other packages are up to date as per Flutter 3.32.4 compatibility.



## 👤 Author

**Wary Hossain Rabby**  
[GitHub](https://github.com/wary19)  
[Email](mailto:swewary@gmail.com)


