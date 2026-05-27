# Embedded Flutter Timer App

## Project Description

This project is a simple Flutter-based timer application developed as part of the Embedded Flutter PoC project. The application is intended to run on a Linux-based embedded environment and will later be integrated into a Yocto-built image for QEMU and Raspberry Pi 4 testing.

The application is designed to automatically start when the system boots and provide a simple timer interface that can be controlled through on-screen controls.

## Features

The timer application includes:

- Hours, minutes, and seconds display
- Default timer value set to `00:10:00`
- Start/Pause functionality
- Reset functionality
- Selection between hours, minutes, and seconds fields
- Increment and decrement controls
- Cyclic value transitions
- Long press support for continuous value changes

## Application Structure

The project contains:

- `main.dart` - application startup
- `timer_app.dart` - application configuration
- `timer_screen.dart` - timer logic and state management
- `timer_value.dart` - timer value calculations and cyclic behavior
- `selected_field.dart` and `timer_actions.dart` - models and interfaces
- Reusable widgets for:
  - timer display
  - timer controls
  - hold button
  - instructions
- `app_theme.dart` - custom theme, text styles, colors, and button styling

## Testing

### Unit Tests

Unit tests validate:

- Default timer value
- Countdown logic
- Total seconds calculation
- Cyclic hour/minute/second behavior

Run unit tests using:

```bash
flutter test test/timer_value_test.dart
```

### Integration Tests

Integration tests validate:

- Initial application state
- Start/Pause/Reset functionality
- Timer countdown behavior
- Time field selection and cyclic transitions

Run integration tests using:

```bash
flutter test integration_test -d linux
```

## Technologies Used

- Flutter
- Dart
- Linux desktop target
- Flutter SDK 3.32.6
- Dart SDK 3.8.1

## Running the Application

Run the application on the Linux desktop target using:

```bash
flutter run -d linux
```

Build the Linux application using:

```bash
flutter build linux
```
