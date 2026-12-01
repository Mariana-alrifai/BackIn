# BackIn

**CSCI410 Mobile Application – Project 1**
By Mariana Alrifai (individual project)

BackIn is a Flutter app that helps people whose account was hacked.
The user answers a few questions, and the app:

- calculates the chance of getting the account back and the estimated time
- shows the recovery steps for WhatsApp, Instagram or Gmail
- checks how long a hacker would need to crack the new password

## Pages
1. **What happened?** – welcome message and questions (drop-downs, radio buttons, checkboxes)
2. **Recovery plan** – recovery chance (%), estimated time and the steps to follow
3. **Password check** – calculates the password crack time

## Files (lib folder)
- `main.dart` – starts the app, colours and reusable widgets
- `what_happened_page.dart` – page 1
- `recovery_plan_page.dart` – page 2
- `password_page.dart` – page 3
- `recovery_calculator.dart` – calculation 1 and the steps
- `password_calculator.dart` – calculation 2

## How to run
flutter pub get
flutter run

The app has no database: nothing is saved.
