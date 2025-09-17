# Veagle

A new Flutter project.

## Getting Started

### Build APP
dart run build_runner build --delete-conflicting-outputs

### Create easy_localization auto-generated classes
run the following command from the project directory:
flutter pub run easy_localization:generate -S ./assets/translations -f keys -o locale_keys.g.dart

## Flutter Launcher Icons
dart run flutter_launcher_icons:generate -> to generate the config file
dart run flutter_launcher_icons -> to generate the icons


## Rename App Package

dart run change_app_package_name:main com.veagle.app

App Depends on the following packages:

# auto_route

# build ios

flutter build ios --release