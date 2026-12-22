# Cinema · тренажер Maestro для iPhone

[План інтеграції TestRail із Claude Code та Maestro](TESTRAIL_PLAN.md)

[План автоматизації Cinema в Maestro](MAESTRO_TEST_PLAN.md)

Для швидкого перегляду відкрийте `preview.html` у браузері. Це окрема інтерактивна версія інтерфейсу. Обкладинки завантажуються з `App/Artwork`. Сервер не потрібен.

## Нативний застосунок

Відкрийте `Cinema.xcodeproj` в Xcode та запустіть схему Cinema на iPhone з iOS 16 або новішою. Або запустіть один симулятор iPhone й виконайте з кореня проєкту

```sh
make app        # зібрати, встановити й відкрити застосунок
make practice   # зібрати, встановити й запустити сценарій Maestro
```

[Сценарій Cinema](.maestro/cinema.yaml) відкриває «Орбіту», запускає й призупиняє плеєр, додає фільм в обране, відкриває його з цієї вкладки та видаляє. Плеєр імітує відтворення. Усі дані локальні, обране скидається після перезапуску процесу. Для пошуку українською в симуляторі додайте українську клавіатуру.

| Дія | Ідентифікатор Maestro |
|---|---|
| Вкладки | `tab-home`, `tab-tv`, `tab-search`, `tab-saved` |
| Пошук | `open-search`, `search-input` |
| Категорії | `filter-Усе`, `filter-Фільми`, `filter-Серіали`, `filter-Мультфільми`, `filter-Спорт` |
| Банер | `hero-orbit`, `hero-shadow`, `hero-fox` |
| Картки | `card-orbit`, `card-shadow`, `card-fox`, `card-sport`, `card-summer` |
| Деталі | `detail-title`, `back`, `play`, `pause`, `timeline` |
| Обране | `add-favorite`, `remove-favorite` |
| Порожній список | `empty` |

## Набори Maestro для Cinema

19 перевірок згруповано у 16 самостійних сценаріїв. C01–C04 утворюють один маршрут у [cinema.yaml](.maestro/cinema.yaml). Решта файлів містять по одній перевірці. Кожен сценарій перезапускає застосунок. Спільні кроки з [.maestro/subflows](.maestro/subflows/) викликаються через `runFlow`.

| Команда | Перевірки | Звіт JUnit |
|---|---|---|
| `make smoke` | C01–C07 | `reports/smoke.xml` |
| `make regression` | C01–C17 | `reports/regression.xml` |
| `make player` | C18–C19 | `reports/player.xml` |
| `make cinema` | C01–C19 | `reports/cinema.xml` |

Кожна команда збирає і встановлює Cinema на запущений симулятор. Для пошуку додайте українську й англійську клавіатури. Для C12 вимкніть автозаміну подвійного пробілу на крапку. C17–C19 очікують, що iOS передає значення `timeline` у відсотках. Перевірку синтаксису без симулятора запускає `make check`.

## Підготовка на macOS


Для перевірки синтаксису потрібні Command Line Tools і JDK 17 або новіший. Якщо JDK відсутній, скрипт використовує [Homebrew](https://brew.sh/) для встановлення OpenJDK 21.

```sh
make setup
make check
```

Скрипт завантажує [Maestro CLI 2.14.0](https://github.com/mobile-dev-inc/Maestro/releases/tag/cli-2.14.0), перевіряє SHA-256 і розпаковує CLI у локальну папку `.tools/`. Під час повторних запусків використовує встановлену версію.

## Окремий тест системного застосунку Settings

1. Встановіть повний [Xcode](https://developer.apple.com/xcode/), відкрийте його й встановіть iOS Simulator runtime у Xcode → Settings → Components.
2. У Xcode → Settings → Locations виберіть встановлений Xcode у полі Command Line Tools.
3. Відкрийте Xcode → Open Developer Tool → Simulator. Запустіть один iPhone з мовою English. Якщо Settings уже відкривали, поверніться до головного меню Settings.
4. У корені проєкту виконайте

```sh
make test
```

Команда автоматично запускає підготовку, перевірку синтаксису та перевірку симулятора. Щоб перевірити середовище без запуску тесту, виконайте `make doctor`.
