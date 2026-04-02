# Task Manager

A simple, robust Task Manager application built with Flutter, Riverpod, and Hive.

## Architectural Choices

This project utilizes a **Feature-first / Layered Architecture** to enforce a clear separation of concerns, making the codebase scalable, testable, and maintainable. 

- **Models (`lib/src/models`)**: Contains structured data logic. The `Task` model has manual serialization mapping specifically tailored for Hive in `task.dart`.
- **Services (`lib/src/services`)**: Contains the local storage handler (`storage_service.dart`) dealing exclusively with Hive interactions. This abstracts the data layer, meaning if you switch to SQFlite later, the rest of the application remains completely unaware.
- **Providers (`lib/src/providers`)**: Handles state management and complex business logic via Riverpod. This layer binds the UI and Data/Service layer seamlessly.
- **Screens & Widgets (`lib/src/screens`, `lib/src/widgets`)**: Contains the visual composition of the application utilizing a generic Material 3 design.

## Technical Details

- **State Management**: **Riverpod** was utilized specifically for its compile-time safety, powerful provider composition, and granular reactivity.
- **Data Persistence**: **Hive** is utilized to provide high-speed, NoSQL local device storage.
- **UI Design**: Material 3 theming dynamically adapts to device system light/dark mode properties with an integrated search filter and form validation.

## Getting Started

Because the dependencies are not bundled inside `pubspec.yaml` by design, please install the necessary packages using the following command in Android Studio or your terminal, before running the application:

```bash
flutter pub add flutter_riverpod hive hive_flutter uuid
```

Once installed, simply run the application:
```bash
flutter run
```

## Links to Google Drive and GitHub Repository

https://drive.google.com/file/d/1nIS_gRY3xhISIm04U6jd3nx4UM6gEWdC/view?usp=sharing
https://github.com/Victory-n/task_manager.git