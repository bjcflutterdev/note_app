# 📝 Note App

A Flutter Note Taking Application built with **Flutter, Dart, Riverpod, and Drift Database**.

The app allows users to create, edit, delete, search, and organize notes with priority, category, date, and time.

## ✨ Features

- 📝 Create, edit, and delete notes
- 🔍 Search notes
- 🏷️ Categorize notes
- 🚦 Set note priority (Low, Medium, High)
- 📅 Select date and time
- 🌙 Light and Dark Mode
- 👤 Profile page
- 🖼️ Profile image selection
- 💾 Store notes locally using Drift Database
- ⚡ State management using Riverpod

## 🛠️ Technologies Used

- Flutter
- Dart
- Riverpod
- Drift Database
- SQLite
- SharedPreferences
- Image Picker

## 🏗️ Architecture

The project follows a layered architecture:

```text
Table
  ↓
AppDatabase
  ↓
DAO
  ↓
Local Data Source
  ↓
Repository
  ↓
Riverpod Provider
  ↓
UI
```

## 📱 Screenshots

### Home Page
![Home Page](screenshots/home.png)

### Add Note
![Add Note](screenshots/add%20Note.png)

### Edit Note
![Edit Note](screenshots/edit%20%20note.png)

### Settings
![Settings](screenshots/setting.png)

## 🚀 Getting Started

1. Clone the repository:

```bash
git clone https://github.com/bjcflutterdev/note_app
```

2. Navigate to the project:

```bash
cd note_app
```

3. Install dependencies:

```bash
flutter pub get
```

4. Run the application:

```bash
flutter run
```

## 👨‍💻 Developer

**BJC Dev**

Flutter Developer | Learning and Building Mobile Applications
