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
- Long press support for continuous value changes

## Application Structure

The project contains:
- `main.dart` for application startup
- `timer_app.dart` for application configuration
- `timer_screen.dart` for timer logic and state management
- Separate reusable widgets for controls, timer display, instructions, and buttons
- Custom application theme configuration
- `TimerActions` interface for separating UI controls from timer logic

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
