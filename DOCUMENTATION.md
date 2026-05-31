# Google Contacts Clone - Application Documentation 📄

This document details the features, architecture, installation steps, and usage instructions for the Google Contacts Clone Flutter application.

---

## 🛠️ Features

### 1. User Interface & Themes (Material 3)
- **🌓 Dynamic Light & Dark Modes**: Switch themes on-the-fly via a toggle button located directly inside the search bar. Dark mode features a premium Slate Dark design (`slate-900` backgrounds, `slate-800` card surfaces) to minimize eye strain and conserve battery.
- **📂 Sorted Directory & Alphabetical Dividers**: Contacts are loaded from the SQLite database sorted alphabetically by default. Alphabetical header groupings (e.g. "A", "B", "C") feature custom background color tags and thin horizontal divider rules.
- **📊 Counter Greeting Card**: A greeting header widget sits at the top of the contacts list. It dynamically shows a personalized message alongside an elevated pill-badge count of your total contacts.
- **🌅 Dynamic Details Banner**: The profile detail screen features a cover banner whose color matches the contact's avatar color.
- **⭕ Overlay App Bars & Borders**: Supports transparent AppBars extending behind the content layer. The profile picture is decorated with a white-border ring and soft shadows to overlap the banner Cover.
- **🎬 Micro-Animations**:
  - Hero transitions animating profile avatars smoothly from list tiles to full-screen profiles.
  - Interactive click feedback on all list tiles and quick buttons.
  - Springy list physics and animated bottom navigation bars.

### 2. Core Business Features
- **👥 Contact Profiling**: Manage detailed fields: Name, Phone, Email, Company, Job Title, Notes.
- **➕ Form Validation**: Forms enforce name and phone numbers using text validators to prevent empty or malformed database rows.
- **🖼️ Profile Photo Picker**: Allows users to take new photos using the camera or select existing images from their photo library, copying them locally to the application documents directory for permanent offline availability.
- **⭐ Favorites management**: A bottom navigation menu splits viewports into "Contacts" and "Favorites". Mark/unmark favorite flags in one click to filter contacts dynamically.
- **🔍 Real-Time Search**: Filter contacts as you type. Matches names, phone numbers, email addresses, or company fields simultaneously.
- **📞 Native Intent Launchers**: Directly call (`tel:`), text (`sms:`), or email (`mailto:`) contacts from the detail screen utilizing native system dialers.
- **🗑️ Delete Confirmation Dialogs**: Protects contacts against accidental deletes by forcing a confirmation dialog.

### 3. Database Layer (SQLite)
- Local offline storage powered by `sqflite`.
- Thread-safe database connections and database migrations.
- Indexing names to ensure search queries complete in milliseconds.

---

## ⚙️ Installation Steps

### Prerequisites
1. **Flutter SDK**: Ensure you have Flutter SDK installed (`>= 3.1.5 < 4.0.0`).
   - Check version: `flutter --version`
2. **Dart SDK**: Automatically packaged with the Flutter SDK.
3. **IDE**: Android Studio, VS Code, or IntelliJ IDEA with Flutter/Dart plugins installed.
4. **Target Hardware**: Android emulator or physical device (with Developer Options and USB Debugging enabled).

### Project Configuration & Compilation

1. **Get the Source Code**:
   ```bash
   git clone <repository-url>
   cd fluttercontact
   ```

2. **Deactivate Unused Desktop Platforms** (Optional):
   To avoid symlink configuration errors on Windows hosts:
   ```bash
   flutter config --no-enable-windows-desktop
   ```

3. **Install Packages**:
   Retrieve all project dependencies (`flutter_bloc`, `sqflite`, `path_provider`, `url_launcher`, `image_picker`, etc.):
   ```bash
   flutter pub get
   ```

4. **Verify Environment Setup**:
   Run Flutter doctor to check if you have connected devices:
   ```bash
   flutter doctor
   ```

5. **Run the Application**:
   - Start an emulator or plug in a device.
   - Run the debug version:
   ```bash
   flutter run
   ```

6. **Run Code Verification Tests**:
   Execute the test suite verifying data mapping models, domain interactors, and widget avatar rendering:
   ```bash
   flutter test
   ```

7. **Generate Release Android Package (APK)**:
   Build the final production APK:
   ```bash
   flutter build apk --release
   ```
   *The compiled APK file will be written to:*
   `build/app/outputs/flutter-apk/app-release.apk`

---

## 📖 Usage Instructions

### 1. Dashboard Navigation
- Open the application. You will land on the **Contacts** tab displaying all contacts grouped alphabetically.
- Tap **Favorites** in the bottom navigation bar to view contacts marked with a star.

### 2. Creating a Contact
1. Click the **Add contact** FAB button (`+` icon) on the home screen.
2. Tap the **Profile Picture** avatar at the top. Choose **Take photo** (Camera) or **Choose from Gallery** to assign an image.
3. Fill in fields (Name, Phone, Email, Company, Job Title, Notes).
4. Tap **Save** in the top-right corner. The contact will automatically be organized alphabetically in your list.

### 3. Searching for a Contact
- Tap the top search bar.
- Type any query (e.g. "John", "Acme", or "555-0199"). The list updates automatically.
- Tap the `X` icon inside the search bar to clear your search.

### 4. Toggling Themes
- Tap the **Sun/Moon icon** in the right-hand corner of the top search bar.
- The app will toggle between Light Mode and Slate Dark Mode immediately.

### 5. Detailed Profile & Calling
- Tap any contact list tile on the home screen.
- A profile details page will open using a Hero transition.
- **Actions Bar**:
  - Tap **Call** to launch your native dialer.
  - Tap **Text** to open your messaging app pre-filled with the number.
  - Tap **Email** (if configured) to launch your default mail client.
- **Copying to clipboard**: Long-press any contact detail tile (like Phone number or Notes) to copy its content to the device clipboard.

### 6. Editing and Deleting Contacts
- **Favoriting**: Tap the star icon in the AppBar (or directly on the list tile) to add/remove the contact from your favorites.
- **Editing**: Tap the edit icon (`pencil` symbol) in the AppBar. Adjust any details and tap **Save**.
- **Deleting**: Tap the delete icon (`trash` symbol) in the AppBar. Click **Delete** in the confirmation dialog to permanently remove the contact.
