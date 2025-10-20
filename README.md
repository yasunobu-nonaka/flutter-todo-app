# Flutter ToDo App

A beautiful and modern ToDo application built with Flutter, featuring Material Design 3 and intuitive user interface.

## Features

- ✅ Add new ToDo items
- ✅ Mark items as completed/incomplete
- ✅ Delete items with swipe gesture
- ✅ Undo delete functionality
- ✅ Progress tracking (completed/total count)
- ✅ Modern Material Design 3 UI
- ✅ Responsive design
- ✅ Cross-platform support (iOS, Android, Web, macOS, Windows, Linux)

## Screenshots

The app features a clean, modern interface with:

- Blue color scheme with Material Design 3
- Card-based layout for ToDo items
- Smooth animations and transitions
- Intuitive swipe-to-delete functionality
- Progress counter in the app bar

## Getting Started

### Prerequisites

- Flutter SDK (3.9.2 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions

### Installation

1. Clone the repository:

```bash
git clone https://github.com/yasunobu-nonaka/flutter-todo-app.git
cd flutter-todo-app
```

2. Install dependencies:

```bash
flutter pub get
```

3. Run the app:

```bash
flutter run
```

## Project Structure

```
lib/
├── main.dart          # Main application entry point
├── models/
│   └── todo.dart      # Todo data model
└── widgets/
    └── todo_item.dart # Todo item widget component
```

## Technologies Used

- **Flutter**: Cross-platform UI framework
- **Dart**: Programming language
- **Material Design 3**: Modern UI design system
- **State Management**: Flutter's built-in StatefulWidget

## Features in Detail

### Adding ToDo Items

- Type in the input field and press Enter or tap the "追加" button
- Items are added with a unique timestamp-based ID

### Managing ToDo Items

- Tap on any item to toggle completion status
- Swipe right-to-left to delete items
- Confirmation dialog appears before deletion
- Undo functionality available after deletion

### UI/UX Features

- Progress counter shows completed vs total items
- Empty state with helpful instructions
- Smooth animations and transitions
- Responsive design for different screen sizes

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is open source and available under the [MIT License](LICENSE).

## Acknowledgments

- Flutter team for the amazing framework
- Material Design team for the beautiful design system
- Flutter community for inspiration and support
