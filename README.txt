FULL RUNNABLE Flutter Data Playground

What changed from previous version:
- Removed Floor and Retrofit generative dependencies to avoid build_runner.
- Implemented a simple DbService that broadcasts a Stream when DB changes (so Floor-like Stream behavior).
- Implemented a Mock API (in-memory) so app can run without external backend.

How to run locally:
1. unzip this folder into your machine.
2. Run `flutter pub get`.
3. Run `flutter run` on your emulator/device.

Notes:
- No build_runner steps required.
- assets/db/tasks.db is preloaded and contains sample rows.
- If you want real remote API, replace MockApiService with your Dio/Retrofit implementation and update pubspec accordingly.
