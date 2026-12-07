
# 📝 Note App

A Flutter-based Note Taking App that helps users create, organize, edit, and manage their personal notes with a clean and simple user interface.

## ✨ Features

- Create new notes
- Edit existing notes
- Delete notes with confirmation
- Set note priority (Low, Medium, High)
- Filter notes by priority
- Local data storage using Drift
- Light and Dark theme
- Save theme preference
- Profile image selection
- Reusable custom widgets

## 🛠️ Technologies Used

- Flutter
- Dart
- Riverpod – State Management
- Drift – Local Database
- SQLite – Database
- SharedPreferences – Theme Preference
- Image Picker – Profile Image Selection

## 🏗️ Architecture

The project follows a layered architecture to separate business logic, data management, and UI.

Database → DAO → Local Data Source → Repository → Provider → UI

## 📱 Screenshots

<!-- Add your app screenshots here -->

## 🚀 Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio or VS Code

### Installation

1. Clone the repository:

   git clone YOUR_GITHUB_REPOSITORY_URL

2. Navigate to the project:

   cd note_app

3. Install dependencies:

   flutter pub get

4. Generate Drift database code:

   dart run build_runner build --delete-conflicting-outputs

5. Run the application:

   flutter run

## 📂 Project Structure

lib/
├── core/
│   ├── database/
│   └── providers/
│
├── features/
│   └── notes/
│       ├── data/
│       ├── model/
│       └── presentation/

## 👨‍💻 Developer

Flutter Developer | Dart | Flutter | Riverpod

