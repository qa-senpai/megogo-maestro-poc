# Maestro для iOS

[Тест](.maestro/ios-settings.yaml) відкриває Settings → General → About на симуляторі iPhone та перевіряє поля iOS Version і Model Name. Збірка MEGOGO для цього прикладу не потрібна.

## Підготовка на macOS

Для перевірки синтаксису потрібні Command Line Tools і JDK 17 або новіший. Якщо JDK відсутній, скрипт використовує [Homebrew](https://brew.sh/) для встановлення OpenJDK 21.

```sh
make setup
make check
```

Скрипт завантажує [Maestro CLI 2.14.0](https://github.com/mobile-dev-inc/Maestro/releases/tag/cli-2.14.0), перевіряє SHA-256 і розпаковує CLI у локальну папку `.tools/`. Під час повторних запусків використовує встановлену версію.

## Запуск на симуляторі

1. Встановіть повний [Xcode](https://developer.apple.com/xcode/), відкрийте його й встановіть iOS Simulator runtime у Xcode → Settings → Components.
2. У Xcode → Settings → Locations виберіть встановлений Xcode у полі Command Line Tools.
3. Відкрийте Xcode → Open Developer Tool → Simulator. Запустіть один iPhone з мовою English. Якщо Settings уже відкривали, поверніться до головного меню Settings.
4. У корені проєкту виконайте

```sh
make test
```

Команда автоматично запускає підготовку, перевірку синтаксису та перевірку симулятора. Щоб перевірити середовище без запуску тесту, виконайте `make doctor`.
