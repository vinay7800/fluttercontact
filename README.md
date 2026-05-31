# Google Contacts Clone 📱

A premium, responsive, and robust **Google Contacts** clone built with **Flutter**. This application implements offline-first data management using **SQLite**, follows **Clean Architecture** principles, and uses the **BLoC** pattern for state management.

---

## ✨ Features

- **📂 Contacts Directory**: A scrollable directory of all contacts sorted alphabetically, complete with alphabetical divider headers (e.g. "A", "B", "C") matching the official Google Contacts layout.
- **⭐ Favorites Management**: Mark/unmark contacts as favorites instantly and view them in a dedicated **Favorites** bottom tab.
- **🔍 Real-Time Search**: Filter contacts in real time by name, phone, email, or company directly from the top search bar.
- **🌓 Dynamic Theme Toggle**: Switch seamlessly between **Light Mode** and **Dark Mode** via an in-search-bar button.
- **📸 Profile Avatars**: Custom-colored, initials-based avatars for contacts. Supports uploading custom photos using the camera or gallery, copying files locally to the application documents directory for offline persistence.
- **📞 Native Calling & SMS**: Trigger native dialing (`tel:`) or text messaging (`sms:`) instantly from within the contact profiles.
- **📝 Complete Profiles**: Manage detailed fields: Name, Phone, Email, Company, Job Title, Notes.
- **🗑️ Delete Confirmation**: Protects against accidental deletion with a clean Material 3 confirmation dialog.

---

## 🏗️ Architecture & Folder Structure

The app utilizes **Clean Architecture** to separate business logic, data models, and UI components into three decoupled layers:

```
lib/
├── core/
│   ├── database/
│   │   └── database_helper.dart      # SQLite client initialization & raw database CRUD
│   ├── theme/
│   │   ├── app_theme.dart            # Material 3 Light/Dark color themes
│   │   └── theme_cubit.dart          # Cubit managing light/dark theme state
│   └── util/
│       └── constants.dart            # Constant configuration and schemas
└── features/
    └── contacts/
        ├── domain/
        │   ├── entities/
        │   │   └── contact.dart      # Core business entity
        │   ├── repositories/
        │   │   └── contact_repository.dart # Abstract repository contracts
        │   └── usecases/
        │       ├── add_contact.dart
        │       ├── delete_contact.dart
        │       ├── get_contacts.dart
        │       ├── get_favorite_contacts.dart
        │       ├── search_contacts.dart
        │       └── update_contact.dart
        ├── data/
        │   ├── models/
        │   │   └── contact_model.dart # Database-mappable Contact model (toMap/fromMap)
        │   └── repositories/
        │       └── contact_repository_impl.dart # Concrete repository implementing sqlite ops
        └── presentation/
            ├── bloc/
            │   ├── contact_bloc.dart
            │   ├── contact_event.dart
            │   └── contact_state.dart
            ├── pages/
            │   ├── home_page.dart           # Contacts/Favorites tabs with search & FAB
            │   ├── contact_detail_page.dart # Hero profile view with call triggers
            │   └── contact_form_page.dart   # Validation form with image picking
            └── widgets/
                ├── contact_avatar.dart      # Displays custom photo or fallback text initials
                ├── contact_list_tile.dart   # Contact tile list representation
                └── search_bar_widget.dart   # Rounded search bar with theme toggle button
```

---

## 🗄️ Database Schema (SQLite)

All contacts are stored locally on-device. The database schema consists of a single `contacts` table:

| Column Name | SQLite Data Type | Description |
| :--- | :--- | :--- |
| `id` | `INTEGER PRIMARY KEY AUTOINCREMENT` | Auto-incrementing identifier |
| `name` | `TEXT NOT NULL` | Contact name |
| `phone` | `TEXT NOT NULL` | Contact phone number |
| `email` | `TEXT` | Contact email address (nullable) |
| `company` | `TEXT` | Company name (nullable) |
| `job_title` | `TEXT` | Job title (nullable) |
| `notes` | `TEXT` | User notes (nullable) |
| `is_favorite` | `INTEGER NOT NULL DEFAULT 0` | Boolean flag (0 = False, 1 = True) |
| `profile_picture` | `TEXT` | Local file path to the saved picture (nullable) |
| `color_index` | `INTEGER NOT NULL` | Index key to assign a persistent background color for initials |

---

## 🚀 Getting Started

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (`>= 3.1.5 < 4.0.0`)
- [Dart SDK](https://dart.dev/get-started)
- Android Studio / VS Code with Flutter extensions
- Android device/emulator or iOS device/simulator

### Installation & Run

1. **Clone the repository**:
   ```bash
   git clone <repository-url>
   cd fluttercontact
   ```

2. **Retrieve dependencies**:
   ```bash
   flutter pub get
   ```

3. **Run the application**:
   - Make sure an emulator/simulator is running or a device is plugged in.
   ```bash
   flutter run
   ```

---

## 🧪 Testing

The repository includes a comprehensive set of unit and widget tests.

- **Unit Tests**: Checks `ContactModel` database map serialization/deserialization, and Domain use cases (`AddContact`, `GetContacts`, etc.) using a mock repository.
- **Widget Tests**: Checks isolated widget rendering (e.g. `ContactAvatar` initials rendering).

Run all tests via command-line:
```bash
flutter test
```

---

## 📦 Building the APK

To generate a release build of the Android Package (APK) for installation:

```bash
flutter build apk --release
```

The compiled APK will be available at:
`build/app/outputs/flutter-apk/app-release.apk`
