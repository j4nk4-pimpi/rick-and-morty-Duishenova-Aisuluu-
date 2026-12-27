# Rick & Morty Flutter

Учебный проект: каталог персонажей мультсериала «Рик и Морти».

## Возможности
- Получение персонажей из Rick and Morty API с помощью Dio.
- Экран списка: изображение, имя, статус и вид.
- Экран подробной информации.
- Добавление и удаление персонажей из избранного.
- Сохранение избранного через SharedPreferences.
- Состояния загрузки и ошибки.
- Разделение проекта на `data`, `domain`, `presentation`.

## Запуск на macOS
1. Установите Flutter SDK и проверьте установку командой `flutter doctor`.
2. Откройте папку проекта в VS Code.
3. Откройте Terminal в VS Code.
4. Выполните:
   ```bash
   flutter pub get
   flutter run
   ```
5. Для запуска нужен подключённый Android-телефон, запущенный Android Emulator или iOS Simulator (для iOS нужен Xcode).

## API
https://rickandmortyapi.com/api/character

## Стек
- Flutter / Dart
- Dio
- SharedPreferences
