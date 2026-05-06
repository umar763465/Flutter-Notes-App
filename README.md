# 📝 Notes App (Flutter + Sqflite)

A simple and efficient Flutter Notes application that allows users to create, read, update, and delete notes using a local SQLite database (Sqflite). The app focuses on offline data storage and clean UI design.

---

## 🎯 Project Overview

This application demonstrates a full CRUD (Create, Read, Update, Delete) system using Flutter and Sqflite for local database storage.

Users can:
- Add new notes
- View saved notes
- Edit existing notes
- Delete unwanted notes

---

## 🚀 Features

- Add new notes
- Edit existing notes
- Delete notes
- View all saved notes in list format
- Persistent local storage using Sqflite
- Clean and minimal UI
- Offline functionality (no internet required)

---

## 📸 Screenshots

### 🏠 Home Screen
<img src="screenshots/notes_page.jpeg" width="250"/>

### ➕ Add Note 
<img src="screenshots/add_note.jpeg" width="250"/>

### 📄 Note Details Screen
<img src="screenshots/note_details.jpeg" width="250"/>

### ✏️ Edit Note 
<img src="screenshots/edit_note.jpeg" width="250"/>

### 🗑️ Delete Note 
<img src="screenshots/delete_note.jpeg" width="250"/>

---

## 🛠️ Tech Stack

- Flutter
- Dart
- Sqflite (SQLite database)
- Path Provider
- Material Design

---

## 🧠 Key Concepts Used

- CRUD operations (Create, Read, Update, Delete)
- Local database management using Sqflite
- Async programming in Flutter
- Future & await handling
- State management (setState)
- Form handling

---

## 📂 Project Structure


lib/
├── main.dart
├── database/local
│ ├── db_helper.dart
| ├── note_model.dart
| └── notes_repository.dart
├── screens/
│ ├── home_page.dart
│ └── note_details_page.dart


---

## ⚙️ Installation & Run

Clone the repository:

```bash
git clone https://github.com/umarjawad123/flutter-notes-app-sqflite.git

Navigate to project folder:
cd flutter-notes-app-sqflite

Install dependencies:
flutter pub get

Run the app:
flutter run
```

## 🎯 Future Improvements

- Add search functionality
- Add note categories/tags
- Add cloud sync (Firebase)
- Add dark mode support
- Improve UI animations
---
## 👨‍💻 Author

Umar
Flutter Developer | BSCS Student
