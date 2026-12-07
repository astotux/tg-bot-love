# Private Couple Telegram Bot ❤️

Приватный Telegram-бот для пары на расстоянии: синхронизированные игры в одном редактируемом сообщении, строгая проверка доступа по двум числовым Telegram ID, хранение состояния в SQLite (WAL mode) и модульная архитектура для быстрого добавления новых игр.

## Возможности

- **Подключение пары по коду или ссылке**: новый пользователь при входе видит экран приглашения — можно создать 6-значный код (и персональную ссылку `?start=pair_КОД`) или присоединиться к партнёру по коду. Опционально можно указать `USER_1_ID` и `USER_2_ID` в `.env` для авто-привязки.
- **Жёсткая изоляция пар и личных чатов**: бот работает только в личных чатах (группы блокируются); каждая пара видит только свои сессии, ответы, статистику и историю.
- **Одно редактируемое сообщение**: интерфейс каждого партнёра обновляется через `editMessageText` без спама сообщениями в чате.
- **Синхронизация двух личных чатов**: оба партнёра видят единую игровую сессию; ответы скрыты, пока не ответят оба.
- **Игра «Наша интимная ночь»**:
  - уровни `EASY`, `MEDIUM`, `HOT`;
  - случайный выбор вопросов без повторов в сессии;
  - защита от перезаписи ответа без подтверждения и возможность изменить ответ до/после раскрытия;
  - пауза, пропуск вопроса, завершение и запуск нового цикла.
- **Статистика и история**: подсчёт сессий, ответов, распределения по уровням и просмотр прошлых раундов.
- **Восстановление после перезапуска**: все сессии, состояния ожидания и привязки сообщений сохраняются в SQLite.

---

## Быстрый старт

### 1. Требования

- Node.js 20+
- npm

### 2. Установка

```bash
npm install
cp .env.example .env
```

Заполните `.env` (обязателен только `BOT_TOKEN`, а `USER_1_ID` / `USER_2_ID` — опциональны):

```env
BOT_TOKEN=123456:ABC-DEF...
# Необязательно (если оставить пустыми — пары подключаются по коду/ссылке внутри бота):
USER_1_ID=
USER_2_ID=
DB_PATH=./data/bot.sqlite
LOG_LEVEL=info
```

### 3. Загрузка тестовых вопросов

```bash
npm run db:seed
```

### 4. Запуск

В режиме разработки:

```bash
npm run dev
```

Для продакшена (VPS):

```bash
npm run build
npm start
```

Оба партнёра должны один раз отправить боту `/start` в личном чате, чтобы Telegram разрешил боту обновлять сообщения каждого из них.

---

## Команды бота

- `/start` — открыть главное меню
- `/menu` — вернуться в главное меню
- `/cancel` — остановить текущую игру
- `/stats` — показать статистику пары
- `/help` — справка и правила

---

## Управление вопросами (без изменения кода)

Вопросы не генерируются автоматически и хранятся в таблице `questions` в SQLite.

### Способ 1 (самый простой): файл `questions.txt`

Заполните [questions.txt](questions.txt) обычным текстом:

```text
[EASY]
Тёплый вопрос 1
Тёплый вопрос 2

[MEDIUM]
Откровенный вопрос 1

[HOT]
Смелый вопрос 1
```

И выполните одну команду:

```bash
npm run sync:questions
```

Скрипт автоматически пересоберёт `seed.sql` и добавит новые вопросы в SQLite (дубликаты пропускаются).

### Способ 2: SQL-запрос напрямую в SQLite

```sql
INSERT INTO questions (game_key, level, question_text, enabled)
VALUES ('intimate_night', 'HOT', 'Текст вопроса', 1);
```

Допустимые значения `level`: `'EASY'`, `'MEDIUM'`, `'HOT'`.
Чтобы временно отключить вопрос, установите `enabled = 0`.

### Способ 3: Импорт из CSV

Создайте CSV-файл по шаблону `questions.example.csv`:

```csv
game_key,level,question_text,enabled
intimate_night,EASY,"Новый нежный вопрос",1
intimate_night,HOT,"Новый смелый вопрос",1
```

И выполните:

```bash
npm run import:csv -- ./questions.example.csv
```

Повторяющиеся вопросы автоматически пропускаются.

---

## Добавление новой игры (GameModule + GameRegistry)

Архитектура изолирует логику игр от обработчиков бота:

1. Создайте папку `src/games/<newGame>/` с файлами:
   - `index.ts` (класс, реализующий интерфейс `GameModule` из `src/types/index.ts`)
   - `service.ts` (бизнес-логика и работа с SQLite)
   - `renderer.ts` (генерация `RenderedView`)
   - `handlers.ts` (обработка callback-кнопок и текстовых сообщений)

2. Реализуйте интерфейс `GameModule`:

```ts
export interface GameModule {
  readonly id: string;          // уникальный game_key, например 'truth_or_dare'
  readonly name: string;        // название в меню
  readonly emoji: string;       // эмодзи для кнопок
  readonly description: string; // краткое описание

  start(ctx: GameContext): Promise<GameActionResult>;
  handleCallback(ctx: GameContext, action: string, args: string[]): Promise<GameActionResult>;
  handleMessage(ctx: GameContext, text: string): Promise<GameActionResult>;
  render(session: SessionRecord, viewerTelegramId: number): RenderedView;
}
```

3. Используйте формат `callback_data`: `game:<id>:<action>[:arg1:arg2]` (до 64 байт, символы `[a-zA-Z0-9_:-]`).

4. Зарегистрируйте модуль в `src/bot/index.ts`:

```ts
registry.register(new TruthOrDareGame(repos), repos.games);
```

После регистрации игра автоматически попадёт в таблицу `games` и появится в меню `🎮 Игры`.

---

## Тестирование

```bash
npm run typecheck
npm test
```
