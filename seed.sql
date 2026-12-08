-- Auto-generated from questions.txt via `npm run sync:questions`
-- Safe to run repeatedly after migrations

INSERT OR IGNORE INTO games (game_key, name, description, enabled)
VALUES (
  'intimate_night',
  'Наша интимная ночь',
  'Парные вопросы с независимыми ответами и синхронным раскрытием результатов.',
  1
);

INSERT OR IGNORE INTO games (game_key, name, description, enabled)
VALUES (
  'fantasy_match',
  'Совпадение фантазий',
  'Тайное голосование по идеям 18+: общие желания открываются только при совпадении обоих.',
  1
);

INSERT OR IGNORE INTO games (game_key, name, description, enabled)
VALUES (
  'truth_or_dare',
  'Правда или действие 18+',
  'Поочерёдные откровенные вопросы и задания под формат Онлайн или Вживую.',
  1
);

INSERT OR IGNORE INTO games (game_key, name, description, enabled) VALUES ('tod_truth', 'Правда или действие — Правда', '', 0);
INSERT OR IGNORE INTO games (game_key, name, description, enabled) VALUES ('tod_dare_online', 'Правда или действие — Действие (Онлайн)', '', 0);
INSERT OR IGNORE INTO games (game_key, name, description, enabled) VALUES ('tod_dare_in_person', 'Правда или действие — Действие (Вживую)', '', 0);

-- EASY
INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какое наше совместное воспоминание согревает тебя сильнее всего, когда мы на расстоянии?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какое наше совместное воспоминание согревает тебя сильнее всего, когда мы на расстоянии?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что в моих голосовых или сообщениях заставляет тебя улыбаться почти мгновенно?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что в моих голосовых или сообщениях заставляет тебя улыбаться почти мгновенно?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Опиши идеальный вечер вдвоём от начала до конца: где мы, что делаем и чем он заканчивается?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Опиши идеальный вечер вдвоём от начала до конца: где мы, что делаем и чем он заканчивается?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что тебе хочется сделать или сказать мне в первую секунду, когда накатывает сильная тоска?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что тебе хочется сделать или сказать мне в первую секунду, когда накатывает сильная тоска?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какая маленькая деталь во мне — от запаха до привычки — цепляет тебя сильнее всего?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какая маленькая деталь во мне — от запаха до привычки — цепляет тебя сильнее всего?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Если бы у нас прямо сейчас было идеальное свидание по видеозвонку, как бы ты его устроил для нас?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Если бы у нас прямо сейчас было идеальное свидание по видеозвонку, как бы ты его устроил для нас?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что из нашего первого поцелуя до сих пор отзывается внутри теплом и мурашками?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что из нашего первого поцелуя до сих пор отзывается внутри теплом и мурашками?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'О чём тебе больше всего хочется рассказать мне лично, глядя в глаза, при следующей встрече?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'О чём тебе больше всего хочется рассказать мне лично, глядя в глаза, при следующей встрече?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какое время суток на расстоянии даётся тебе тяжелее всего и почему именно оно?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какое время суток на расстоянии даётся тебе тяжелее всего и почему именно оно?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'С чем у тебя ассоциируется мой запах и где на мне ты любишь вдыхать его дольше всего?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'С чем у тебя ассоциируется мой запах и где на мне ты любишь вдыхать его дольше всего?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какая моя безобидная привычка сейчас кажется тебе особенно милой из-за расстояния?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какая моя безобидная привычка сейчас кажется тебе особенно милой из-за расстояния?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Если бы ты завтра внезапно оказался рядом со мной без всяких дел, как прошёл бы наш день?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Если бы ты завтра внезапно оказался рядом со мной без всяких дел, как прошёл бы наш день?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что помогает тебе быстрее всего почувствовать меня рядом, когда становится одиноко?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что помогает тебе быстрее всего почувствовать меня рядом, когда становится одиноко?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'В какой момент наших отношений к тебе пришло чувство, что я — по-настоящему твой человек?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'В какой момент наших отношений к тебе пришло чувство, что я — по-настоящему твой человек?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какой наш общий локальный мем или шутка до сих пор поднимает тебе настроение?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какой наш общий локальный мем или шутка до сих пор поднимает тебе настроение?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что мы обязательно должны сделать в первый вечер после разлуки ещё до того, как окажемся в постели?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что мы обязательно должны сделать в первый вечер после разлуки ещё до того, как окажемся в постели?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какая песня, вкус или место сразу возвращают тебя мыслями ко мне?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какая песня, вкус или место сразу возвращают тебя мыслями ко мне?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'За что тебе хочется поблагодарить меня прямо сейчас, о чём мы редко говорим вслух?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'За что тебе хочется поблагодарить меня прямо сейчас, о чём мы редко говорим вслух?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что в нашем расстоянии пугает или напрягает тебя больше всего, и какие мои слова тебя успокаивают?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что в нашем расстоянии пугает или напрягает тебя больше всего, и какие мои слова тебя успокаивают?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Если бы у нас был целый день без телефонов, интернета и любых планов — чем бы мы его заполнили?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Если бы у нас был целый день без телефонов, интернета и любых планов — чем бы мы его заполнили?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какой мой комплимент запомнился тебе сильнее всего и почему именно он?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какой мой комплимент запомнился тебе сильнее всего и почему именно он?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что в наших отношениях ты начал ценить намного сильнее именно из-за расстояния?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что в наших отношениях ты начал ценить намного сильнее именно из-за расстояния?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какая поддержка от меня работает на тебя лучше всего в тяжёлый день — слова, голос или просто моё присутствие?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какая поддержка от меня работает на тебя лучше всего в тяжёлый день — слова, голос или просто моё присутствие?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Каким ты представляешь наше идеальное совместное утро после долгожданной встречи?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Каким ты представляешь наше идеальное совместное утро после долгожданной встречи?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'В какое место на земле ты хочешь поехать со мной вдвоём и что мы там обязательно сделаем?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'В какое место на земле ты хочешь поехать со мной вдвоём и что мы там обязательно сделаем?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Есть ли какая-то мечта о нашем общем будущем, о которой ты ещё не рассказывал подробно?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Есть ли какая-то мечта о нашем общем будущем, о которой ты ещё не рассказывал подробно?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какое наше совместное фото тебе дороже всех остальных и какие эмоции оно у тебя вызывает?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какое наше совместное фото тебе дороже всех остальных и какие эмоции оно у тебя вызывает?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что было самым смешным или нелепым в день, когда мы только познакомились или впервые гуляли вдвоём?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что было самым смешным или нелепым в день, когда мы только познакомились или впервые гуляли вдвоём?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'В какой момент нашего общения на расстоянии ты почувствовал самую сильную гордость за нас?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'В какой момент нашего общения на расстоянии ты почувствовал самую сильную гордость за нас?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какая моя фраза или интонация сразу выдаёт, что я в хорошем настроении?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какая моя фраза или интонация сразу выдаёт, что я в хорошем настроении?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какой самый неожиданный жест внимания с моей стороны запомнился тебе надолго?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какой самый неожиданный жест внимания с моей стороны запомнился тебе надолго?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что тебе нравится в нашем общении перед сном больше всего — долгие разговоры, короткое «спокойной ночи» или созвон до засыпания?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что тебе нравится в нашем общении перед сном больше всего — долгие разговоры, короткое «спокойной ночи» или созвон до засыпания?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Если бы мы могли прямо сейчас телепортироваться на два часа в любое кафе или парк, куда бы ты нас перенёс?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Если бы мы могли прямо сейчас телепортироваться на два часа в любое кафе или парк, куда бы ты нас перенёс?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какой мой подарок, открытка или мелочь лежит у тебя ближе всего к сердцу или на виду?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какой мой подарок, открытка или мелочь лежит у тебя ближе всего к сердцу или на виду?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что ты чувствуешь в первые секунды, когда видишь на экране телефона моё входящее видео или кружочек?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что ты чувствуешь в первые секунды, когда видишь на экране телефона моё входящее видео или кружочек?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Есть ли у меня привычка или словечко, которое ты незаметно для себя тоже начал использовать?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Есть ли у меня привычка или словечко, которое ты незаметно для себя тоже начал использовать?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какую традицию ты хочешь завести для нас, когда мы наконец-то будем жить вместе?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какую традицию ты хочешь завести для нас, когда мы наконец-то будем жить вместе?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что в моём характере удивляет или восхищает тебя даже спустя долгое время?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что в моём характере удивляет или восхищает тебя даже спустя долгое время?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Вспомни момент, когда тебе было очень тяжело, а я смог тебя вытащить — что именно тогда помогло?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Вспомни момент, когда тебе было очень тяжело, а я смог тебя вытащить — что именно тогда помогло?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Если бы про наши отношения снимали тёплый фильм, какая сцена была бы самой любимой у зрителей?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Если бы про наши отношения снимали тёплый фильм, какая сцена была бы самой любимой у зрителей?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какой ужин или завтрак ты хочешь приготовить вместе со мной под любимую музыку?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какой ужин или завтрак ты хочешь приготовить вместе со мной под любимую музыку?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что в моей внешности кажется тебе самым уютным и родным, кроме очевидно сексуальных вещей?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что в моей внешности кажется тебе самым уютным и родным, кроме очевидно сексуальных вещей?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Когда ты скучаешь сильнее всего: ранним утром, в обед посреди суеты или глубокой ночью?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Когда ты скучаешь сильнее всего: ранним утром, в обед посреди суеты или глубокой ночью?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какой совет или поддержка от меня изменили твой взгляд на какую-то сложную ситуацию?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какой совет или поддержка от меня изменили твой взгляд на какую-то сложную ситуацию?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какую песню ты бы поставил на фон для нашего медленного танца прямо на кухне?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какую песню ты бы поставил на фон для нашего медленного танца прямо на кухне?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что тебя успокаивает быстрее всего, когда между нами возникает недопонимание?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что тебя успокаивает быстрее всего, когда между нами возникает недопонимание?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Каким ты видишь наш идеальный ленивый выходной: во сколько проснёмся, что посмотрим, что закажем?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Каким ты видишь наш идеальный ленивый выходной: во сколько проснёмся, что посмотрим, что закажем?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Есть ли какой-то страх про будущее, который хочется разделить со мной и обсудить спокойно?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Есть ли какой-то страх про будущее, который хочется разделить со мной и обсудить спокойно?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что самое приятное тебе хочется услышать от меня в день, когда ты особенно устал?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что самое приятное тебе хочется услышать от меня в день, когда ты особенно устал?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какая черта во мне даёт тебе ощущение, что рядом со мной можно быть полностью собой?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какая черта во мне даёт тебе ощущение, что рядом со мной можно быть полностью собой?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что бы ты положил в маленькую посылку для меня без повода, чтобы передать кусочек своего дня?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что бы ты положил в маленькую посылку для меня без повода, чтобы передать кусочек своего дня?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Вспомни нашу самую длинную прогулку — о чём мы говорили и почему не хотелось расходиться?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Вспомни нашу самую длинную прогулку — о чём мы говорили и почему не хотелось расходиться?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какой сезон года у тебя больше всего ассоциируется с нами и почему именно он?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какой сезон года у тебя больше всего ассоциируется с нами и почему именно он?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Если бы у нас была общая мечта на ближайший год, кроме скорой встречи, какой бы ты её загадал?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Если бы у нас была общая мечта на ближайший год, кроме скорой встречи, какой бы ты её загадал?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что в моих объятиях заставляет тебя выдохнуть и забыть про весь накопившийся стресс?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что в моих объятиях заставляет тебя выдохнуть и забыть про весь накопившийся стресс?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какой наш разговор по телефону затянулся до глубокой ночи и оставил самое тёплое послевкусие?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какой наш разговор по телефону затянулся до глубокой ночи и оставил самое тёплое послевкусие?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что тебе нравится делать вместе со мной молча — просто быть рядом и не подбирать слова?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что тебе нравится делать вместе со мной молча — просто быть рядом и не подбирать слова?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какой наш совместный план сорвался или пошёл не так, но в итоге стал отличным воспоминанием?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какой наш совместный план сорвался или пошёл не так, но в итоге стал отличным воспоминанием?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'За какую мелочь в себе ты меня особенно любишь, хотя я сам могу её даже не замечать?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'За какую мелочь в себе ты меня особенно любишь, хотя я сам могу её даже не замечать?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Если бы ты мог сохранить один-единственный час из нашего прошлого навсегда, какой бы выбрал?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Если бы ты мог сохранить один-единственный час из нашего прошлого навсегда, какой бы выбрал?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что в моём смехе или улыбке цепляет тебя сильнее всего?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что в моём смехе или улыбке цепляет тебя сильнее всего?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какой фильм или сериал ты хочешь пересмотреть со мной в обнимку под одним пледом?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какой фильм или сериал ты хочешь пересмотреть со мной в обнимку под одним пледом?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что для тебя является главным признаком того, что между нами всё по-настоящему крепко?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что для тебя является главным признаком того, что между нами всё по-настоящему крепко?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Как ты представляешь нашу встречу на вокзале или в аэропорту в первые 10 секунд?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Как ты представляешь нашу встречу на вокзале или в аэропорту в первые 10 секунд?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какая маленькая победа у тебя случилась недавно, которой хочется похвастаться в первую очередь мне?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какая маленькая победа у тебя случилась недавно, которой хочется похвастаться в первую очередь мне?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что тебе хочется поменять или улучшить в нашем общении на расстоянии, чтобы стало ещё теплее?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что тебе хочется поменять или улучшить в нашем общении на расстоянии, чтобы стало ещё теплее?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'В какие моменты ты понимаешь, что мы с тобой на одной волне без лишних объяснений?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'В какие моменты ты понимаешь, что мы с тобой на одной волне без лишних объяснений?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какой вкус еды, напитка или десерта сразу напоминает тебе о наших встречах?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какой вкус еды, напитка или десерта сразу напоминает тебе о наших встречах?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что тебя умиляет во мне, когда я сонный, уставший или немного не в духе?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что тебя умиляет во мне, когда я сонный, уставший или немного не в духе?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Если бы мы завели общую традицию каждую неделю делать что-то вдвоём на расстоянии, что бы это было?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Если бы мы завели общую традицию каждую неделю делать что-то вдвоём на расстоянии, что бы это было?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какое слово или ласковое прозвище от меня тебе нравится слышать чаще всего?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какое слово или ласковое прозвище от меня тебе нравится слышать чаще всего?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'О чём ты думаешь, когда засыпаешь под мой голос на созвоне или после долгой переписки?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'О чём ты думаешь, когда засыпаешь под мой голос на созвоне или после долгой переписки?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какую книгу, игру или хобби ты хочешь разделить со мной, чтобы это стало «нашим»?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какую книгу, игру или хобби ты хочешь разделить со мной, чтобы это стало «нашим»?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что в нашей переписке ты перечитываешь, когда хочется поднять себе настроение?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что в нашей переписке ты перечитываешь, когда хочется поднять себе настроение?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Как ты понимаешь, что я по-настоящему соскучился, даже если не пишу об этом прямо?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Как ты понимаешь, что я по-настоящему соскучился, даже если не пишу об этом прямо?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что бы ты написал себе из прошлого в тот день, когда мы только начинали общаться?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что бы ты написал себе из прошлого в тот день, когда мы только начинали общаться?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какой самый тёплый комплимент от тебя я ещё не слышал, но ты уже давно думаешь об этом?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какой самый тёплый комплимент от тебя я ещё не слышал, но ты уже давно думаешь об этом?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'В какой город или страну ты бы увёз меня хотя бы на три дня, не глядя на дела?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'В какой город или страну ты бы увёз меня хотя бы на три дня, не глядя на дела?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что в моих руках — прикосновения, тепло, манера держать за руку — запоминается тебе лучше всего?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что в моих руках — прикосновения, тепло, манера держать за руку — запоминается тебе лучше всего?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Как ты представляешь наше идеальное утро выходного дня через несколько лет?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Как ты представляешь наше идеальное утро выходного дня через несколько лет?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какой наш созвон оказался самым неожиданным и запомнился больше других?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какой наш созвон оказался самым неожиданным и запомнился больше других?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Есть ли вопрос, который ты давно хочешь мне задать, но всё откладываешь подходящий момент?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Есть ли вопрос, который ты давно хочешь мне задать, но всё откладываешь подходящий момент?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что тебе нравится во мне больше: моё чувство юмора, забота, упрямство или что-то другое?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что тебе нравится во мне больше: моё чувство юмора, забота, упрямство или что-то другое?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какая маленькая деталь в твоей комнате или дне напоминает о том, что я есть в твоей жизни?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какая маленькая деталь в твоей комнате или дне напоминает о том, что я есть в твоей жизни?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что помогает нам не отдаляться друг от друга, даже когда у обоих завал по делам?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что помогает нам не отдаляться друг от друга, даже когда у обоих завал по делам?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какой самый смелый поступок ради нас ты готов совершить спонтанно?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какой самый смелый поступок ради нас ты готов совершить спонтанно?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'О чём ты мечтаешь, когда смотришь на пары вокруг и скучаешь по нашим прикосновениям?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'О чём ты мечтаешь, когда смотришь на пары вокруг и скучаешь по нашим прикосновениям?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какой идеальный праздник — день рождения, Новый год или просто пятницу — ты хочешь провести со мной?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какой идеальный праздник — день рождения, Новый год или просто пятницу — ты хочешь провести со мной?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что в моих глазах притягивает тебя сильнее всего, когда мы смотрим друг на друга вблизи?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что в моих глазах притягивает тебя сильнее всего, когда мы смотрим друг на друга вблизи?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какая наша шутка понятна вообще только нам двоим и звучит странно для остальных?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какая наша шутка понятна вообще только нам двоим и звучит странно для остальных?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что ты чувствуешь, когда кто-то со стороны спрашивает о нас или о твоей второй половинке?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что ты чувствуешь, когда кто-то со стороны спрашивает о нас или о твоей второй половинке?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Как выглядит идеальное «доброе утро» от меня в твоём понимании?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Как выглядит идеальное «доброе утро» от меня в твоём понимании?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что из моего гардероба тебе нравится на мне больше всего и почему?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что из моего гардероба тебе нравится на мне больше всего и почему?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какую нашу совместную фотографию ты бы поставил в рамку дома, когда мы будем жить вместе?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какую нашу совместную фотографию ты бы поставил в рамку дома, когда мы будем жить вместе?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Если бы можно было прожить один идеальный день без расстояния прямо завтра, с чего бы он начался?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Если бы можно было прожить один идеальный день без расстояния прямо завтра, с чего бы он начался?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что тебя больше всего восхищает в том, как я справляюсь с трудностями?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что тебя больше всего восхищает в том, как я справляюсь с трудностями?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какая музыкальная композиция или плейлист точно про нашу пару?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какая музыкальная композиция или плейлист точно про нашу пару?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что в наших первых свиданиях казалось волнительным, а сейчас вспоминается с улыбкой?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что в наших первых свиданиях казалось волнительным, а сейчас вспоминается с улыбкой?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Когда я пишу длинное сообщение или записываю большое голосовое, о чём ты думаешь в первую секунду?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Когда я пишу длинное сообщение или записываю большое голосовое, о чём ты думаешь в первую секунду?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какой знак внимания в обычной жизни значит для тебя больше, чем дорогой подарок?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какой знак внимания в обычной жизни значит для тебя больше, чем дорогой подарок?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что тебе хотелось бы попробовать вместе в плане путешествий — горы, море, ночной поезд или уютный домик в лесу?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что тебе хотелось бы попробовать вместе в плане путешествий — горы, море, ночной поезд или уютный домик в лесу?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Как ты представляешь наш первый совместный переезд или обустройство общей комнаты?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Как ты представляешь наш первый совместный переезд или обустройство общей комнаты?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какая черта нашего союза делает тебя спокойным даже в трудные дни?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какая черта нашего союза делает тебя спокойным даже в трудные дни?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что ты любишь во мне, когда я искренне радуюсь какой-то мелочи?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что ты любишь во мне, когда я искренне радуюсь какой-то мелочи?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какой самый душевный разговор у нас случился тогда, когда никто из нас его не планировал?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какой самый душевный разговор у нас случился тогда, когда никто из нас его не планировал?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что в моей заботе кажется тебе самым ценным и незаметным для чужих глаз?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что в моей заботе кажется тебе самым ценным и незаметным для чужих глаз?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Если бы у нас была баночка с записками «100 причин, почему я тебя люблю», что бы ты написал на первой?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Если бы у нас была баночка с записками «100 причин, почему я тебя люблю», что бы ты написал на первой?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какой момент нашей прошлой встречи перед самым расставанием до сих пор сжимает сердце?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какой момент нашей прошлой встречи перед самым расставанием до сих пор сжимает сердце?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что ты обычно чувствуешь за час до нашего созвона, которого мы оба ждали?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что ты обычно чувствуешь за час до нашего созвона, которого мы оба ждали?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какая привычка или жест выдаёт, что ты сейчас думаешь обо мне с нежностью?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какая привычка или жест выдаёт, что ты сейчас думаешь обо мне с нежностью?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Если бы мы поехали вдвоём на ночную прогулку на машине или пешком по пустым улицам, о чём бы говорили?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Если бы мы поехали вдвоём на ночную прогулку на машине или пешком по пустым улицам, о чём бы говорили?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что в твоём представлении делает пару по-настоящему близкой даже за тысячи километров?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что в твоём представлении делает пару по-настоящему близкой даже за тысячи километров?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какая моя поддержка оказалась самой важной за всё время наших отношений?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какая моя поддержка оказалась самой важной за всё время наших отношений?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что тебе нравится делать со мной на расстоянии, кроме переписок — играть, смотреть фильмы, гулять на созвоне?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что тебе нравится делать со мной на расстоянии, кроме переписок — играть, смотреть фильмы, гулять на созвоне?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Как ты хочешь, чтобы мы мирились, если вдруг поспорим или устанем друг от друга?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Как ты хочешь, чтобы мы мирились, если вдруг поспорим или устанем друг от друга?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какой момент моего внимания в толпе или среди друзей заставил тебя почувствовать, что мы — одно целое?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какой момент моего внимания в толпе или среди друзей заставил тебя почувствовать, что мы — одно целое?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Есть ли место в твоём городе, которое ты обязательно хочешь мне показать и провести там вечер?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Есть ли место в твоём городе, которое ты обязательно хочешь мне показать и провести там вечер?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что ты хочешь сохранить в наших отношениях навсегда, даже когда пройдёт много лет?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что ты хочешь сохранить в наших отношениях навсегда, даже когда пройдёт много лет?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какой наш диалог или кружочек ты сохранил в избранное или часто пересматриваешь?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какой наш диалог или кружочек ты сохранил в избранное или часто пересматриваешь?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что делает тебя по-настоящему счастливым в обычном дне благодаря тому, что у нас есть друг друга?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что делает тебя по-настоящему счастливым в обычном дне благодаря тому, что у нас есть друг друга?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какая мечта о нашем следующем отпуске или уикенде греет тебя прямо сейчас?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какая мечта о нашем следующем отпуске или уикенде греет тебя прямо сейчас?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что в нашем общении помогает тебе не терять ощущение дома, где бы ты ни находился?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что в нашем общении помогает тебе не терять ощущение дома, где бы ты ни находился?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Если бы мы писали друг другу бумажное письмо в будущее через год, какую главную мысль ты бы вложил?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Если бы мы писали друг другу бумажное письмо в будущее через год, какую главную мысль ты бы вложил?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какая нежность от меня нужна тебе больше всего после долгой рабочей или учебной недели?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какая нежность от меня нужна тебе больше всего после долгой рабочей или учебной недели?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что тебя больше всего трогает, когда я проявляю заботу без твоих просьб?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что тебя больше всего трогает, когда я проявляю заботу без твоих просьб?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какой наш момент тишины в обнимку был громче любых признаний?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какой наш момент тишины в обнимку был громче любых признаний?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Как ты представляешь себе идеальный вечер пятницы, когда оба наконец дома и вместе?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Как ты представляешь себе идеальный вечер пятницы, когда оба наконец дома и вместе?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что в моей манере говорить, смеяться или жестикулировать ты узнаешь из тысячи?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что в моей манере говорить, смеяться или жестикулировать ты узнаешь из тысячи?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какое маленькое обещание самому себе насчёт нас ты хочешь обязательно сдержать?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какое маленькое обещание самому себе насчёт нас ты хочешь обязательно сдержать?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что тебе приносит больше радости: готовить сюрприз для меня или получать неожиданный жест от меня?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что тебе приносит больше радости: готовить сюрприз для меня или получать неожиданный жест от меня?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Вспомни день, когда ты очень долго ждал моего ответа или звонка — что почувствовал, когда мы наконец связались?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Вспомни день, когда ты очень долго ждал моего ответа или звонка — что почувствовал, когда мы наконец связались?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какое качество в наших отношениях появилось именно благодаря тому, что мы научились ждать друг друга?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какое качество в наших отношениях появилось именно благодаря тому, что мы научились ждать друг друга?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что бы ты ответил человеку, который спросил бы тебя: «Почему именно этот человек?»', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что бы ты ответил человеку, который спросил бы тебя: «Почему именно этот человек?»'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какой наш совместный завтрак — дома в пижаме или в новой кофейне — тебе ближе по настроению?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какой наш совместный завтрак — дома в пижаме или в новой кофейне — тебе ближе по настроению?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что в моей поддержке на расстоянии ты никогда не забудешь?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что в моей поддержке на расстоянии ты никогда не забудешь?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какая мелочь из нашей переписки может спасти даже самый неудачный твой день?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какая мелочь из нашей переписки может спасти даже самый неудачный твой день?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Если бы мы прямо сейчас могли обняться на одну минуту, что бы ты сказал мне на ухо?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Если бы мы прямо сейчас могли обняться на одну минуту, что бы ты сказал мне на ухо?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какой фильм заставляет тебя сразу подумать о нас и захотеть посмотреть его вдвоём?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какой фильм заставляет тебя сразу подумать о нас и захотеть посмотреть его вдвоём?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что в нашем будущем быту кажется тебе самым милым и уютным?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что в нашем будущем быту кажется тебе самым милым и уютным?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какая прогулка под дождём, снегом или звёздами с тобой в голове осталась как кадр из кино?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какая прогулка под дождём, снегом или звёздами с тобой в голове осталась как кадр из кино?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что в твоём сердце меняется каждый раз, когда мы снова прощаемся до следующей встречи?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что в твоём сердце меняется каждый раз, когда мы снова прощаемся до следующей встречи?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какое простое слово от меня всегда звучит для тебя как объятие?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какое простое слово от меня всегда звучит для тебя как объятие?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Если бы можно было загадать одну общую традицию на каждую годовщину, что бы мы делали?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Если бы можно было загадать одну общую традицию на каждую годовщину, что бы мы делали?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что тебя больше всего восхищает в том, как мы чувствуем настроение друг друга на расстоянии?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что тебя больше всего восхищает в том, как мы чувствуем настроение друг друга на расстоянии?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какой самый тёплый след оставила в тебе наша последняя встреча?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какой самый тёплый след оставила в тебе наша последняя встреча?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что из того, что я делаю для тебя, заставляет тебя чувствовать себя по-настоящему любимым человеком?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что из того, что я делаю для тебя, заставляет тебя чувствовать себя по-настоящему любимым человеком?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какая мысль обо мне чаще всего приходит первой сразу после пробуждения?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какая мысль обо мне чаще всего приходит первой сразу после пробуждения?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Что ты хочешь прошептать мне в ту секунду, когда мы наконец встретимся и расстояние закончится?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Что ты хочешь прошептать мне в ту секунду, когда мы наконец встретимся и расстояние закончится?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Если подвести итог всему, что между нами было, за что ты благодарен нашей паре больше всего?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Если подвести итог всему, что между нами было, за что ты благодарен нашей паре больше всего?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'EASY', 'Какой наш момент перед сном — вживую или на созвоне — хочется повторять каждый вечер всю жизнь?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'EASY' AND question_text = 'Какой наш момент перед сном — вживую или на созвоне — хочется повторять каждый вечер всю жизнь?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Устроить вечер в отеле или съёмной квартире только вдвоём, выключив телефоны на всю ночь', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Устроить вечер в отеле или съёмной квартире только вдвоём, выключив телефоны на всю ночь'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Сделать друг другу долгий расслабляющий массаж с тёплым маслом при свечах', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Сделать друг другу долгий расслабляющий массаж с тёплым маслом при свечах'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Принять вместе горячую ванну с пеной, бокалом вина и долгими поцелуями', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Принять вместе горячую ванну с пеной, бокалом вина и долгими поцелуями'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Провести целый выходной в постели в одном нижнем белье без планов и будильников', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Провести целый выходной в постели в одном нижнем белье без планов и будильников'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Заснуть на видеозвонке на расстоянии, просто глядя друг на друга и слушая дыхание', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Заснуть на видеозвонке на расстоянии, просто глядя друг на друга и слушая дыхание'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Написать друг другу от руки откровенное бумажное письмо и открыть его только при встрече', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Написать друг другу от руки откровенное бумажное письмо и открыть его только при встрече'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Устроить медленный приватный танец друг для друга под любимый трек', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Устроить медленный приватный танец друг для друга под любимый трек'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Сделать совместную эстетичную откровенную фотосессию только для личного архива', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Сделать совместную эстетичную откровенную фотосессию только для личного архива'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Проснуться утром от нежных поцелуев по всему телу от ног до губ', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Проснуться утром от нежных поцелуев по всему телу от ног до губ'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Устроить вечер «10 минут только поцелуи и объятия — никаких рук ниже пояса»', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Устроить вечер «10 минут только поцелуи и объятия — никаких рук ниже пояса»'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Встретиться в аэропорту или на вокзале и сразу поехать в номер, не заходя никуда по пути', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Встретиться в аэропорту или на вокзале и сразу поехать в номер, не заходя никуда по пути'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Попробовать игру в «нельзя издавать ни звука» во время поцелуев, когда кто-то может быть рядом', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Попробовать игру в «нельзя издавать ни звука» во время поцелуев, когда кто-то может быть рядом'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Искупаться ночью вдвоём голышом на уединённом пляже или в закрытом бассейне', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Искупаться ночью вдвоём голышом на уединённом пляже или в закрытом бассейне'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Провести вечер, кормя друг друга клубникой, шоколадом или фруктами с тела', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Провести вечер, кормя друг друга клубникой, шоколадом или фруктами с тела'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'По очереди описывать голосом перед сном, как бы мы ласкали друг друга прямо сейчас', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'По очереди описывать голосом перед сном, как бы мы ласкали друг друга прямо сейчас'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Специально надеть красивое бельё или образ под обычную одежду и показать его только в спальне', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Специально надеть красивое бельё или образ под обычную одежду и показать его только в спальне'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Завязать партнёру глаза на 15 минут и дразнить только лёгкими прикосновениями губ и пальцев', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Завязать партнёру глаза на 15 минут и дразнить только лёгкими прикосновениями губ и пальцев'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Провести целый вечер с комплиментами телу партнёра, целуя каждую названную часть', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Провести целый вечер с комплиментами телу партнёра, целуя каждую названную часть'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Устроить спонтанное свидание на крыше или на заднем сиденье машины под звёздами', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Устроить спонтанное свидание на крыше или на заднем сиденье машины под звёздами'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Снять совместный короткий ролик с поцелуями и объятиями только для нас двоих', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Снять совместный короткий ролик с поцелуями и объятиями только для нас двоих'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Провести ночь в лесной хижине или глэмпинге у камина, не вылезая из пледа', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Провести ночь в лесной хижине или глэмпинге у камина, не вылезая из пледа'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Обмениваться утром в дороге короткими голосовыми шёпотом с признаниями, как хочется обнять', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Обмениваться утром в дороге короткими голосовыми шёпотом с признаниями, как хочется обнять'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Сделать парный массаж стоп и поясницы после долгого дня под тихий джаз', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Сделать парный массаж стоп и поясницы после долгого дня под тихий джаз'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Устроить игру в гляделки вплотную лицом к лицу, пока кто-то не сорвётся на поцелуй', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Устроить игру в гляделки вплотную лицом к лицу, пока кто-то не сорвётся на поцелуй'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Посмотреть романтический фильм с откровенными сценами в обнимку без одежды под одеялом', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Посмотреть романтический фильм с откровенными сценами в обнимку без одежды под одеялом'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Привезти партнёру его любимый завтрак прямо в постель и целовать между кусочками', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Привезти партнёру его любимый завтрак прямо в постель и целовать между кусочками'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Устроить вечер в одном только большом мужском свитере или рубашке без нижнего белья', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Устроить вечер в одном только большом мужском свитере или рубашке без нижнего белья'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Прогуляться вечером по пустому парку, держась за руки и целуясь под каждым фонарём', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Прогуляться вечером по пустому парку, держась за руки и целуясь под каждым фонарём'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Написать на теле партнёра несколько нежных слов тёплым маслом или помадой', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Написать на теле партнёра несколько нежных слов тёплым маслом или помадой'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Устроить ночной созвон, где один читает эротический рассказ, а второй слушает с закрытыми глазами', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Устроить ночной созвон, где один читает эротический рассказ, а второй слушает с закрытыми глазами'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Снять номер с панорамным окном на ночной город и встретить рассвет в обнимку', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Снять номер с панорамным окном на ночной город и встретить рассвет в обнимку'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Сделать друг другу медленный массаж головы, шеи и ушей, вызывая мурашки', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Сделать друг другу медленный массаж головы, шеи и ушей, вызывая мурашки'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Провести вечер без электричества — только свечи, вино, музыка и разговоры вплотную', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Провести вечер без электричества — только свечи, вино, музыка и разговоры вплотную'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Встретиться в центре города как будто на первом свидании и заново пофлиртовать весь вечер', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Встретиться в центре города как будто на первом свидании и заново пофлиртовать весь вечер'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Сфотографировать друг друга в постели в красивом утреннем свете на плёнку или телефон', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Сфотографировать друг друга в постели в красивом утреннем свете на плёнку или телефон'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Попробовать вместе приготовить ужин, работая на кухне в одном белье или фартуке на голое тело', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Попробовать вместе приготовить ужин, работая на кухне в одном белье или фартуке на голое тело'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Устроить день объятий, когда при любой встрече в комнате нужно целоваться минимум 30 секунд', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Устроить день объятий, когда при любой встрече в комнате нужно целоваться минимум 30 секунд'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Подарить партнёру красивый комплект белья и выбрать его вместе заранее на расстоянии', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Подарить партнёру красивый комплект белья и выбрать его вместе заранее на расстоянии'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Записать перед сном длинное аудио с воспоминанием о нашем самом нежном поцелуе', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Записать перед сном длинное аудио с воспоминанием о нашем самом нежном поцелуе'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Провести пару часов в тёплой сауне или спа-зоне только вдвоём с прохладным душем', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Провести пару часов в тёплой сауне или спа-зоне только вдвоём с прохладным душем'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Устроить ночную поездку по пустой трассе с музыкой и остановкой ради поцелуев на капоте', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Устроить ночную поездку по пустой трассе с музыкой и остановкой ради поцелуев на капоте'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'По очереди расчёсывать друг другу волосы и целовать плечи перед сном', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'По очереди расчёсывать друг другу волосы и целовать плечи перед сном'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Попробовать спать в обнимку совершенно голыми всю ночь без пижам и белья', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Попробовать спать в обнимку совершенно голыми всю ночь без пижам и белья'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Нарисовать или приклеить на тело партнёра маленькие «точки поцелуев» на весь вечер', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Нарисовать или приклеить на тело партнёра маленькие «точки поцелуев» на весь вечер'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Устроить вечер комплиментов на ухо, описывая каждую деталь, которая сводит тебя с ума', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Устроить вечер комплиментов на ухо, описывая каждую деталь, которая сводит тебя с ума'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Проснуться пораньше, чтобы просто погладить спящего партнёра и разбудить мягким поцелуем', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Проснуться пораньше, чтобы просто погладить спящего партнёра и разбудить мягким поцелуем'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Включить проектор или гирлянду на потолке и устроить нежные ласки на полу на подушках', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Включить проектор или гирлянду на потолке и устроить нежные ласки на полу на подушках'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Поехать вдвоём в спонтанный уикенд в другой город без чёткого маршрута', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Поехать вдвоём в спонтанный уикенд в другой город без чёткого маршрута'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Сделать друг другу серию поцелуев от виска до ключиц максимально медленно и едва касаясь', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Сделать друг другу серию поцелуев от виска до ключиц максимально медленно и едва касаясь'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Провести вечер в объятиях на балконе под одним пледом с горячим чаем или глинтвейном', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Провести вечер в объятиях на балконе под одним пледом с горячим чаем или глинтвейном'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Обменяться футболками или парфюмом на время разлуки, чтобы засыпать с запахом друг друга', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Обменяться футболками или парфюмом на время разлуки, чтобы засыпать с запахом друг друга'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Устроить «час без слов» — общаться только взглядами, улыбками и прикосновениями', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Устроить «час без слов» — общаться только взглядами, улыбками и прикосновениями'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Сделать партнёру сюрприз: встретить у двери сразу в красивом белье и туфлях', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Сделать партнёру сюрприз: встретить у двери сразу в красивом белье и туфлях'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Сыграть в карты или настолку на раздевание с лёгкими романтичными фантами', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Сыграть в карты или настолку на раздевание с лёгкими романтичными фантами'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Отправлять друг другу в течение дня тайные селфи с намёками на вечер', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Отправлять друг другу в течение дня тайные селфи с намёками на вечер'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Провести целое утро в джакузи или под тропическим душем с долгими объятиями', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Провести целое утро в джакузи или под тропическим душем с долгими объятиями'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Устроить романтический пикник на закате с пледом, фруктами и поцелуями без спешки', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Устроить романтический пикник на закате с пледом, фруктами и поцелуями без спешки'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Попробовать целоваться в разные нетипичные места (ладони, сгиб локтя, под коленкой, живот)', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Попробовать целоваться в разные нетипичные места (ладони, сгиб локтя, под коленкой, живот)'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Специально снять квартиру с огромной кроватью и провести там двое суток, не выходя на улицу', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Специально снять квартиру с огромной кроватью и провести там двое суток, не выходя на улицу'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Устроить вечер воспоминаний: пересмотреть старые переписки и фото и заново пережить их', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Устроить вечер воспоминаний: пересмотреть старые переписки и фото и заново пережить их'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Поглаживать партнёра по внутренней стороне руки и бедра во время обычного просмотра кино', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Поглаживать партнёра по внутренней стороне руки и бедра во время обычного просмотра кино'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Танцевать дома босиком в обнимку, пока тела не начнут прижиматься всё теснее', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Танцевать дома босиком в обнимку, пока тела не начнут прижиматься всё теснее'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Оставлять партнёру тайные милые записки в карманах куртки, сумке или чемодане перед отъездом', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Оставлять партнёру тайные милые записки в карманах куртки, сумке или чемодане перед отъездом'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Устроить долгую переписку с комплиментами внешности прямо посреди скучного рабочего дня', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Устроить долгую переписку с комплиментами внешности прямо посреди скучного рабочего дня'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Попробовать поцелуй длиной в 3 минуты не отрываясь, меняя глубину и темп', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Попробовать поцелуй длиной в 3 минуты не отрываясь, меняя глубину и темп'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Лежать головой на груди или коленях партнёра, пока тебя медленно гладят по спине', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Лежать головой на груди или коленях партнёра, пока тебя медленно гладят по спине'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Встретить Новый год или важную дату в пижамах или белье вдвоём с бокалами и свечами', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Встретить Новый год или важную дату в пижамах или белье вдвоём с бокалами и свечами'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Сделать парную фотокнигу или закрытый альбом в телефоне с лучшими интимными моментами', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Сделать парную фотокнигу или закрытый альбом в телефоне с лучшими интимными моментами'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Устроить вечером «руки только для объятий» — дразнить губами, оставляя руки за спиной', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Устроить вечером «руки только для объятий» — дразнить губами, оставляя руки за спиной'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Уехать на природу в палатку или кемпер и засыпать под шум дождя в одном спальнике', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Уехать на природу в палатку или кемпер и засыпать под шум дождя в одном спальнике'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Попробовать синхронное дыхание лоб в лоб с закрытыми глазами в полной тишине', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Попробовать синхронное дыхание лоб в лоб с закрытыми глазами в полной тишине'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Запланировать список из 10 мест для поцелуев в городе и обойти их за один вечер', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Запланировать список из 10 мест для поцелуев в городе и обойти их за один вечер'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Снять видео-признание на расстояние и отправить его ровно в полночь', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Снять видео-признание на расстояние и отправить его ровно в полночь'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Провести вечер, угадывая прикосновения с закрытыми глазами (чем именно тебя коснулись)', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Провести вечер, угадывая прикосновения с закрытыми глазами (чем именно тебя коснулись)'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Попробовать медленно расстегнуть и снять с партнёра одежду, используя только губы и зубы (без рук)', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Попробовать медленно расстегнуть и снять с партнёра одежду, используя только губы и зубы (без рук)'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Устроить тёплую ванну с лепестками, эфирными маслами и массажем плеч', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Устроить тёплую ванну с лепестками, эфирными маслами и массажем плеч'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Покататься вдвоём на колесе обозрения или ночном теплоходе и целоваться на самом верху', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Покататься вдвоём на колесе обозрения или ночном теплоходе и целоваться на самом верху'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Начать день с длинного телефонного звонка ещё до того, как встали с кровати', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Начать день с длинного телефонного звонка ещё до того, как встали с кровати'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Попробовать целый день флиртовать друг с другом исключительно как будто вы только знакомитесь', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Попробовать целый день флиртовать друг с другом исключительно как будто вы только знакомитесь'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Приготовить для партнёра расслабляющий коктейль и подать его почти без одежды', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Приготовить для партнёра расслабляющий коктейль и подать его почти без одежды'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Провести вечер в гамаке или на большом кресле-мешке, плотно прижавшись друг к другу', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Провести вечер в гамаке или на большом кресле-мешке, плотно прижавшись друг к другу'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Устроить фотоохоту на самые красивые нежные кадры друг друга во время отдыха', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Устроить фотоохоту на самые красивые нежные кадры друг друга во время отдыха'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Целовать партнёра в шею и за ухом сзади, пока он пытается заниматься обычным делом на кухне', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Целовать партнёра в шею и за ухом сзади, пока он пытается заниматься обычным делом на кухне'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Попробовать вместе сходить на парный спа-массаж, а потом продолжить дома', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Попробовать вместе сходить на парный спа-массаж, а потом продолжить дома'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Написать список из пяти желаний на ближайшие выходные и вытягивать их вслепую', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Написать список из пяти желаний на ближайшие выходные и вытягивать их вслепую'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Устроить романтический ужин при свечах в гостиничном номере только в халатах на голое тело', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Устроить романтический ужин при свечах в гостиничном номере только в халатах на голое тело'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Долго смотреть друг другу в глаза перед сном по видео, не проронив ни слова', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Долго смотреть друг другу в глаза перед сном по видео, не проронив ни слова'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Попробовать медленно обводить пальцем контуры лица, губ, шеи и ключиц партнёра', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Попробовать медленно обводить пальцем контуры лица, губ, шеи и ключиц партнёра'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Устроить тихую ночь под грозой с открытым окном и тёплыми поцелуями под одеялом', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Устроить тихую ночь под грозой с открытым окном и тёплыми поцелуями под одеялом'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Встретиться в кафе, сесть с одной стороны столика и незаметно гладить колено и бедро под столом', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Встретиться в кафе, сесть с одной стороны столика и незаметно гладить колено и бедро под столом'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Подарить партнёру массаж с ароматической свечой (тёплым воском для массажа)', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Подарить партнёру массаж с ароматической свечой (тёплым воском для массажа)'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Переслушать любимый плейлист из начала отношений и потанцевать в темноте', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Переслушать любимый плейлист из начала отношений и потанцевать в темноте'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Устроить выходной без часов и расписания — есть, спать и любить друг друга когда захочется', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Устроить выходной без часов и расписания — есть, спать и любить друг друга когда захочется'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Сделать друг другу по очереди «массаж мурашек» лёгкими касаниями ногтей по спине и рукам', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Сделать друг другу по очереди «массаж мурашек» лёгкими касаниями ногтей по спине и рукам'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Отправлять друг другу каждый вечер по одной новой вещи, по которой соскучились сегодня', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Отправлять друг другу каждый вечер по одной новой вещи, по которой соскучились сегодня'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Провести утро на балконе с кофе, сидя на коленях у партнёра в одном белье', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Провести утро на балконе с кофе, сидя на коленях у партнёра в одном белье'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Попробовать игру «пока я целую твоё тело, ты называешь одно своё тайное желание»', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Попробовать игру «пока я целую твоё тело, ты называешь одно своё тайное желание»'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Сделать совместный ритуал при каждой встрече: первые 2 минуты в тишине крепко обниматься у двери', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Сделать совместный ритуал при каждой встрече: первые 2 минуты в тишине крепко обниматься у двери'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Провести вечер, укрывшись одним пледом на полу у балконной двери, глядя на ночной город и целуясь', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Провести вечер, укрывшись одним пледом на полу у балконной двери, глядя на ночной город и целуясь'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'EASY', 'Подарить партнёру сертификат собственного сочинения на три любых нежных вечера вдвоём', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'EASY' AND question_text = 'Подарить партнёру сертификат собственного сочинения на три любых нежных вечера вдвоём'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'О чём ты подумал в первую секунду, когда увидел меня вживую в самый первый раз?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'О чём ты подумал в первую секунду, когда увидел меня вживую в самый первый раз?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какое моё сообщение ты перечитывал больше одного раза, потому что оно тебя особенно зацепило?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какое моё сообщение ты перечитывал больше одного раза, потому что оно тебя особенно зацепило?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'В какой момент ты понял, что тебя тянет ко мне не просто как к знакомому человеку?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'В какой момент ты понял, что тебя тянет ко мне не просто как к знакомому человеку?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какая часть моего тела притягивает твой взгляд раньше всего при встрече?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какая часть моего тела притягивает твой взгляд раньше всего при встрече?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Что во мне вызывает у тебя самую сильную ревность, даже если ты стараешься её не показывать?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Что во мне вызывает у тебя самую сильную ревность, даже если ты стараешься её не показывать?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какой наш поцелуй ты бы назвал самым романтичным и почему именно его?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какой наш поцелуй ты бы назвал самым романтичным и почему именно его?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Что в моём запахе или голосе действует на тебя успокаивающе за пару секунд?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Что в моём запахе или голосе действует на тебя успокаивающе за пару секунд?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Есть ли какая-то мелочь в моей внешности, от которой у тебя буквально тает сердце?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Есть ли какая-то мелочь в моей внешности, от которой у тебя буквально тает сердце?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какую нашу совместную фотографию ты открываешь чаще всего, когда скучаешь?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какую нашу совместную фотографию ты открываешь чаще всего, когда скучаешь?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Что тебе снилось обо мне в последний раз — честно, даже если сон был странным?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Что тебе снилось обо мне в последний раз — честно, даже если сон был странным?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'В какой одежде я нравлюсь тебе больше всего, а в чём тебе хочется меня тут же раздеть?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'В какой одежде я нравлюсь тебе больше всего, а в чём тебе хочется меня тут же раздеть?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какое наше прощание перед разлукой далось тебе тяжелее остальных?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какое наше прощание перед разлукой далось тебе тяжелее остальных?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'О чём ты думаешь перед тем, как уснуть после нашего ночного разговора?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'О чём ты думаешь перед тем, как уснуть после нашего ночного разговора?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Что ты впервые почувствовал ко мне только тогда, когда мы оказались на расстоянии?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Что ты впервые почувствовал ко мне только тогда, когда мы оказались на расстоянии?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какую нежную вещь ты давно хочешь сделать со мной при встрече, но ещё не говорил?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какую нежную вещь ты давно хочешь сделать со мной при встрече, но ещё не говорил?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'В какой момент дня ты ловишь себя на улыбке из-за мыслей обо мне?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'В какой момент дня ты ловишь себя на улыбке из-за мыслей обо мне?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какое моё слово или комплимент ты запомнил буквально слово в слово?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какое моё слово или комплимент ты запомнил буквально слово в слово?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Что в моих объятиях кажется тебе самым особенным по сравнению с чем-либо ещё?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Что в моих объятиях кажется тебе самым особенным по сравнению с чем-либо ещё?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какой идеальный совместный вечер без телефона ты представляешь для нас двоих?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какой идеальный совместный вечер без телефона ты представляешь для нас двоих?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Что ты больше всего ценишь в том, как я проявляю заботу о тебе?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Что ты больше всего ценишь в том, как я проявляю заботу о тебе?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Есть ли песня, под которую ты сразу представляешь, как мы целуемся в полумраке?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Есть ли песня, под которую ты сразу представляешь, как мы целуемся в полумраке?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Опиши момент, когда тебе хотелось бросить всё и просто приехать ко мне прямо ночью.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Опиши момент, когда тебе хотелось бросить всё и просто приехать ко мне прямо ночью.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какая моя привычка кажется тебе невероятно сексуальной, хотя я о ней не подозреваю?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какая моя привычка кажется тебе невероятно сексуальной, хотя я о ней не подозреваю?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Что тебе хочется прошептать мне на ухо в первую минуту следующей встречи?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Что тебе хочется прошептать мне на ухо в первую минуту следующей встречи?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Если бы прямо сейчас мы лежали под одним пледом, где бы лежали твои руки и губы?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Если бы прямо сейчас мы лежали под одним пледом, где бы лежали твои руки и губы?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'В какой момент нашей истории ты впервые поймал себя на мысли, что хочешь меня не только как друга или симпатию, а по-настоящему?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'В какой момент нашей истории ты впервые поймал себя на мысли, что хочешь меня не только как друга или симпатию, а по-настоящему?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какое моё случайное прикосновение заставляет тебя на секунду забыть, о чём ты говорил?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какое моё случайное прикосновение заставляет тебя на секунду забыть, о чём ты говорил?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Что во мне кажется тебе самым сексуальным ещё до того, как мы снимаем одежду?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Что во мне кажется тебе самым сексуальным ещё до того, как мы снимаем одежду?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какую маленькую романтическую привычку я делаю, даже не замечая, а тебя это безумно умиляет и притягивает?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какую маленькую романтическую привычку я делаю, даже не замечая, а тебя это безумно умиляет и притягивает?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Если бы мы прямо сейчас сбежали вдвоём на один вечер в другой город, куда бы ты нас повёз и чем бы мы занялись?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Если бы мы прямо сейчас сбежали вдвоём на один вечер в другой город, куда бы ты нас повёз и чем бы мы занялись?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какой комплимент от меня ты до сих пор вспоминаешь с улыбкой?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какой комплимент от меня ты до сих пор вспоминаешь с улыбкой?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Где именно на теле тебе приятнее всего, когда я целую тебя медленно и без спешки?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Где именно на теле тебе приятнее всего, когда я целую тебя медленно и без спешки?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какая моя одежда сводит тебя с ума сильнее всего, даже если она совсем не откровенная?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какая моя одежда сводит тебя с ума сильнее всего, даже если она совсем не откровенная?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'О чём ты думаешь в те секунды, когда мы долго смотрим друг другу в глаза в тишине?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'О чём ты думаешь в те секунды, когда мы долго смотрим друг другу в глаза в тишине?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какой наш поцелуй был для тебя самым неожиданным и запоминающимся?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какой наш поцелуй был для тебя самым неожиданным и запоминающимся?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Что я должен сделать за первые пять минут после нашей встречи, чтобы ты сразу растаял?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Что я должен сделать за первые пять минут после нашей встречи, чтобы ты сразу растаял?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какую мелодию или песню ты бы включил фоном к нашему самому нежному вечеру?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какую мелодию или песню ты бы включил фоном к нашему самому нежному вечеру?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Есть ли в моём голосе или смехе нотка, от которой у тебя внутри становится тепло и немного сладко?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Есть ли в моём голосе или смехе нотка, от которой у тебя внутри становится тепло и немного сладко?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какое своё маленькое стеснение рядом со мной ты уже перерос, а какое ещё чуть-чуть осталось?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какое своё маленькое стеснение рядом со мной ты уже перерос, а какое ещё чуть-чуть осталось?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Как выглядит идеальное ленивое утро вдвоём, когда никому не нужно никуда спешить?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Как выглядит идеальное ленивое утро вдвоём, когда никому не нужно никуда спешить?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какое место на моём теле тебе хочется поцеловать прямо сейчас первым делом?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какое место на моём теле тебе хочется поцеловать прямо сейчас первым делом?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Что в моих объятиях даёт тебе ощущение полного доверия и спокойствия?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Что в моих объятиях даёт тебе ощущение полного доверия и спокойствия?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Если бы ты мог заказать один мой жест нежности на каждый день, что бы это было?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Если бы ты мог заказать один мой жест нежности на каждый день, что бы это было?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какая сцена из фильма или сериала кажется тебе похожей на наш идеальный вечер?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какая сцена из фильма или сериала кажется тебе похожей на наш идеальный вечер?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Что тебя больше всего заводит в моём взгляде, когда мы находимся рядом с другими людьми и не можем сразу остаться одни?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Что тебя больше всего заводит в моём взгляде, когда мы находимся рядом с другими людьми и не можем сразу остаться одни?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какой аромат на мне ассоциируется у тебя с желанием и близостью?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какой аромат на мне ассоциируется у тебя с желанием и близостью?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'О чём тебе сложнее всего молчать, когда я прижимаюсь к тебе со спины?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'О чём тебе сложнее всего молчать, когда я прижимаюсь к тебе со спины?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какую часть моего лица ты любишь разглядывать ближе всего?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какую часть моего лица ты любишь разглядывать ближе всего?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Что бы ты выбрал прямо сейчас: долгие поцелуи под дождём, тёплую ванну при свечах или разговор шёпотом до рассвета?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Что бы ты выбрал прямо сейчас: долгие поцелуи под дождём, тёплую ванну при свечах или разговор шёпотом до рассвета?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какое прозвище или ласковое слово от меня тебе хочется слышать чаще?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какое прозвище или ласковое слово от меня тебе хочется слышать чаще?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Когда ты сильнее всего скучаешь по моим рукам, если мы не рядом?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Когда ты сильнее всего скучаешь по моим рукам, если мы не рядом?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Что самое смелое ты хотел предложить мне ещё в начале нашего общения, но тогда постеснялся?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Что самое смелое ты хотел предложить мне ещё в начале нашего общения, но тогда постеснялся?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какой момент близости без секса запомнился тебе ярче всего?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какой момент близости без секса запомнился тебе ярче всего?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Что для тебя значит «чувствовать меня полностью рядом»?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Что для тебя значит «чувствовать меня полностью рядом»?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Как ты понимаешь, что я прямо сейчас настроен на романтику и ласку?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Как ты понимаешь, что я прямо сейчас настроен на романтику и ласку?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какое время суток для тебя самое нежное и чувственное?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какое время суток для тебя самое нежное и чувственное?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Если бы я прямо сейчас держал тебя за руку, что бы ты сделал с моей рукой дальше?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Если бы я прямо сейчас держал тебя за руку, что бы ты сделал с моей рукой дальше?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какой мой взгляд в переписке или в видеозвонке заставляет тебя улыбаться и чуть краснеть?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какой мой взгляд в переписке или в видеозвонке заставляет тебя улыбаться и чуть краснеть?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Что тебе нравится больше: когда я тебя дразню или когда сразу притягиваю к себе?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Что тебе нравится больше: когда я тебя дразню или когда сразу притягиваю к себе?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какая деталь в моей внешности кажется тебе особенно притягательной, хотя я сам могу её не ценить?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какая деталь в моей внешности кажется тебе особенно притягательной, хотя я сам могу её не ценить?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'О чём ты мечтаешь перед сном, когда думаешь обо мне?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'О чём ты мечтаешь перед сном, когда думаешь обо мне?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какое совместное воспоминание греет тебя даже в самый тяжёлый день?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какое совместное воспоминание греет тебя даже в самый тяжёлый день?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Что я могу сделать в обычной переписке посреди рабочего дня, чтобы ты весь вечер думал только обо мне?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Что я могу сделать в обычной переписке посреди рабочего дня, чтобы ты весь вечер думал только обо мне?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какой твой любимый способ помириться или снять напряжение после мелкой ссоры?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какой твой любимый способ помириться или снять напряжение после мелкой ссоры?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'В какой обстановке тебе проще всего полностью расслабиться и довериться моим прикосновениям?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'В какой обстановке тебе проще всего полностью расслабиться и довериться моим прикосновениям?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какой поцелуй ты любишь больше: долгий, медленный и глубокий или серию лёгких поцелуев по шее и губам?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какой поцелуй ты любишь больше: долгий, медленный и глубокий или серию лёгких поцелуев по шее и губам?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Что в моём характере делает меня для тебя ещё более притягательным человеком?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Что в моём характере делает меня для тебя ещё более притягательным человеком?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Если бы на одном свидании можно было выключить время на три часа, на что бы мы их потратили?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Если бы на одном свидании можно было выключить время на три часа, на что бы мы их потратили?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какую тайную маленькую прихоть ты бы загадал мне на ближайшие выходные?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какую тайную маленькую прихоть ты бы загадал мне на ближайшие выходные?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Что тебе приятнее слышать перед самым засыпанием: признание, нежный флирт или тихий комплимент?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Что тебе приятнее слышать перед самым засыпанием: признание, нежный флирт или тихий комплимент?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какой наш разговор поздно ночью показался тебе самым откровенным и близким?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какой наш разговор поздно ночью показался тебе самым откровенным и близким?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Где бы тебе хотелось проснуться со мной в обнимку хотя бы раз в жизни?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Где бы тебе хотелось проснуться со мной в обнимку хотя бы раз в жизни?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какое моё движение или поза в быту случайно выглядит для тебя очень соблазнительно?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какое моё движение или поза в быту случайно выглядит для тебя очень соблазнительно?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Что ты чувствуешь, когда я глажу тебя по волосам или по спине?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Что ты чувствуешь, когда я глажу тебя по волосам или по спине?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какой формат свидания кажется тебе самым интимным, даже если на нём не происходит ничего откровенного?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какой формат свидания кажется тебе самым интимным, даже если на нём не происходит ничего откровенного?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Что ты готов делать для меня снова и снова просто ради моей улыбки и мурашек?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Что ты готов делать для меня снова и снова просто ради моей улыбки и мурашек?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какое наше фото кажется тебе самым тёплым и настоящим?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какое наше фото кажется тебе самым тёплым и настоящим?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'О какой нежной игре или ритуале только для двоих ты иногда задумываешься?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'О какой нежной игре или ритуале только для двоих ты иногда задумываешься?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Что сильнее всего выдаёт, что я тебе безумно нравлюсь, даже когда я пытаюсь скрыть это?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Что сильнее всего выдаёт, что я тебе безумно нравлюсь, даже когда я пытаюсь скрыть это?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какую часть тела ты доверяешь мне целовать бесконечно долго?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какую часть тела ты доверяешь мне целовать бесконечно долго?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Если бы ты описывал наши чувства одним вкусом или ощущением, что бы это было?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Если бы ты описывал наши чувства одним вкусом или ощущением, что бы это было?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Что в наших переписках на расстоянии спасает тебя сильнее всего, когда хочется прикоснуться вживую?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Что в наших переписках на расстоянии спасает тебя сильнее всего, когда хочется прикоснуться вживую?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какой неожиданный сюрприз от меня заставил бы тебя потерять дар речи от удовольствия?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какой неожиданный сюрприз от меня заставил бы тебя потерять дар речи от удовольствия?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'В какой момент вечера тебе больше всего хочется перевести нежность во что-то более страстное?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'В какой момент вечера тебе больше всего хочется перевести нежность во что-то более страстное?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какое слово или фраза от меня действует на тебя как тёплый ток по коже?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какое слово или фраза от меня действует на тебя как тёплый ток по коже?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Что тебе больше по душе: когда всё начинается с медленного массажа или с долгих разговоров близко-близко?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Что тебе больше по душе: когда всё начинается с медленного массажа или с долгих разговоров близко-близко?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какую свою черту в любви ты считаешь самой нежной?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какую свою черту в любви ты считаешь самой нежной?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Есть ли песня, под которую тебе хотелось бы медленно танцевать со мной в полумраке почти без одежды?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Есть ли песня, под которую тебе хотелось бы медленно танцевать со мной в полумраке почти без одежды?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Что тебя заставляет краснеть быстрее: откровенный взгляд или шепот прямо в ухо?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Что тебя заставляет краснеть быстрее: откровенный взгляд или шепот прямо в ухо?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какой мой жест в начале близости сразу снимает любую неловкость?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какой мой жест в начале близости сразу снимает любую неловкость?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Что бы ты написал мне на запотевшем стекле в душе, если бы мы мылись вместе?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Что бы ты написал мне на запотевшем стекле в душе, если бы мы мылись вместе?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какой поцелуй на теле ты считаешь самым недооценённым и незаслуженно редким?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какой поцелуй на теле ты считаешь самым недооценённым и незаслуженно редким?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Когда мы прощаемся, о чём ты жалеешь в первую секунду после закрытия двери или конца звонка?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Когда мы прощаемся, о чём ты жалеешь в первую секунду после закрытия двери или конца звонка?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Что тебе нравится во мне больше: моя нежность или моя скрытая страсть?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Что тебе нравится во мне больше: моя нежность или моя скрытая страсть?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какое обещание о нашей следующей встрече ты хочешь дать мне прямо сейчас?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какое обещание о нашей следующей встрече ты хочешь дать мне прямо сейчас?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Что заставляет твоё сердце биться чаще, когда мы только начинаем раздевать друг друга взглядом?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Что заставляет твоё сердце биться чаще, когда мы только начинаем раздевать друг друга взглядом?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какой маленький знак внимания от меня ты бы запомнил на весь месяц?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какой маленький знак внимания от меня ты бы запомнил на весь месяц?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Какая самая сладкая мысль обо мне приходила тебе в голову за последнюю неделю?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Какая самая сладкая мысль обо мне приходила тебе в голову за последнюю неделю?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Что бы ты прошептал мне, если бы мы сейчас уснули в обнимку и до утра оставались одни во всём мире?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Что бы ты прошептал мне, если бы мы сейчас уснули в обнимку и до утра оставались одни во всём мире?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'EASY', 'Если бы нужно было выбрать одно слово для нашего настроения прямо сейчас, какое бы ты выбрал?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'EASY' AND question_text = 'Если бы нужно было выбрать одно слово для нашего настроения прямо сейчас, какое бы ты выбрал?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Запиши голосовое на 15–20 секунд самым мягким сонным голосом о том, как сильно скучаешь по моим объятиям.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Запиши голосовое на 15–20 секунд самым мягким сонным голосом о том, как сильно скучаешь по моим объятиям.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Отправь своё селфи прямо сейчас с искренней улыбкой и подписью, что больше всего любишь во мне.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Отправь своё селфи прямо сейчас с искренней улыбкой и подписью, что больше всего любишь во мне.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Назови 5 конкретных деталей моей внешности, по которым скучаешь сильнее всего прямо сейчас.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Назови 5 конкретных деталей моей внешности, по которым скучаешь сильнее всего прямо сейчас.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Запиши короткий кружочек, где ты шлёшь воздушный поцелуй и говоришь на ухо что-то тёплое.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Запиши короткий кружочек, где ты шлёшь воздушный поцелуй и говоришь на ухо что-то тёплое.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Напиши сообщение из 3–4 предложений: как пройдёт наш первый час при встрече без телефона.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Напиши сообщение из 3–4 предложений: как пройдёт наш первый час при встрече без телефона.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Поставь на 10 минут наш общий трек или романтичную песню и опиши словами, что представляешь под неё.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Поставь на 10 минут наш общий трек или романтичную песню и опиши словами, что представляешь под неё.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Сделай фото места или вещи рядом с собой, которая прямо сейчас напоминает о нас, и объясни почему.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Сделай фото места или вещи рядом с собой, которая прямо сейчас напоминает о нас, и объясни почему.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Запиши голосовое шёпотом: скажи три нежных комплимента, которые обычно стесняешься говорить вслух.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Запиши голосовое шёпотом: скажи три нежных комплимента, которые обычно стесняешься говорить вслух.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Напиши короткую заметку «Что я хочу сделать с тобой в первую ночь, когда увидимся (без 18+)».', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Напиши короткую заметку «Что я хочу сделать с тобой в первую ночь, когда увидимся (без 18+)».'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Придумай мне новое ласковое прозвище и запиши его в голосовом с самой нежной интонацией.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Придумай мне новое ласковое прозвище и запиши его в голосовом с самой нежной интонацией.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Отправь фото своих губ или глаз крупным планом для партнёра.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Отправь фото своих губ или глаз крупным планом для партнёра.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Опиши наш лучший совместный день из прошлого так, будто он случился только вчера.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Опиши наш лучший совместный день из прошлого так, будто он случился только вчера.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Напиши 3 вещи, которые пообещаешь обязательно сделать для меня при ближайшей встрече.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Напиши 3 вещи, которые пообещаешь обязательно сделать для меня при ближайшей встрече.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Запиши видео-привет без звука: просто посмотри в камеру 10 секунд так, как смотришь на меня вживую.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Запиши видео-привет без звука: просто посмотри в камеру 10 секунд так, как смотришь на меня вживую.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Напиши короткое «любовное письмо» прямо в чат в одном длинном сообщении — без сокращений и смайлов.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Напиши короткое «любовное письмо» прямо в чат в одном длинном сообщении — без сокращений и смайлов.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Сделай эстетичное фото себя в зеркале (в уютной домашней одежде или рубашке/футболке).', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Сделай эстетичное фото себя в зеркале (в уютной домашней одежде или рубашке/футболке).'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Поставь мне будильник-пожелание: запиши голосовое «Доброе утро» на завтрашний день заранее.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Поставь мне будильник-пожелание: запиши голосовое «Доброе утро» на завтрашний день заранее.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Назови 3 части моего тела, которые ты поцелуешь самыми первыми при встрече, и в каком порядке.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Назови 3 части моего тела, которые ты поцелуешь самыми первыми при встрече, и в каком порядке.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Отправь любую нашу старую совместную фотку и напиши, что ты чувствовал в ту самую минуту.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Отправь любую нашу старую совместную фотку и напиши, что ты чувствовал в ту самую минуту.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Запиши в голосовом один свой секретный страх или переживание о нас и дай мне поддержать тебя.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Запиши в голосовом один свой секретный страх или переживание о нас и дай мне поддержать тебя.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Опиши мой запах тремя неожиданными словами так, чтобы я тоже его почувствовал.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Опиши мой запах тремя неожиданными словами так, чтобы я тоже его почувствовал.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Придумай наш идеальный свидание-маршрут на один выходной день и распиши его по пунктам.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Придумай наш идеальный свидание-маршрут на один выходной день и распиши его по пунктам.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Сделай фото своей руки (или запястья) и напиши, где именно она сейчас хотела бы лежать на мне.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Сделай фото своей руки (или запястья) и напиши, где именно она сейчас хотела бы лежать на мне.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Запиши шёпотом фразу «Я очень тебя жду» на 2–3 разных интонациях, пока не получится идеально.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Запиши шёпотом фразу «Я очень тебя жду» на 2–3 разных интонациях, пока не получится идеально.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Отправь стикер или гифку, максимально точно описывающую твоё текущее желание обняться, и расшифруй её.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Отправь стикер или гифку, максимально точно описывающую твоё текущее желание обняться, и расшифруй её.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Сделай крупное фото своей шеи или ключицы и подпиши, где именно хочешь почувствовать поцелуй.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Сделай крупное фото своей шеи или ключицы и подпиши, где именно хочешь почувствовать поцелуй.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Запиши короткий кружочек, где медленно улыбаешься в камеру и посылаешь воздушный поцелуй.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Запиши короткий кружочек, где медленно улыбаешься в камеру и посылаешь воздушный поцелуй.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Напиши партнёру мини-признание из пяти предложений, не используя букву «о» или без единого смайлика, но максимально нежно.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Напиши партнёру мини-признание из пяти предложений, не используя букву «о» или без единого смайлика, но максимально нежно.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Отправь голосовое на 15–20 секунд, где спокойным низким голосом перечисляешь 3 вещи, за которые обожаешь партнёра.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Отправь голосовое на 15–20 секунд, где спокойным низким голосом перечисляешь 3 вещи, за которые обожаешь партнёра.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Сфотографируй место на своей руке или запястье и напиши, какое прикосновение сейчас мечтаешь там ощутить.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Сфотографируй место на своей руке или запястье и напиши, какое прикосновение сейчас мечтаешь там ощутить.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Придумай для партнёра новое ласковое прозвище на сегодняшний вечер и запиши его в голосовом с улыбкой.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Придумай для партнёра новое ласковое прозвище на сегодняшний вечер и запиши его в голосовом с улыбкой.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Сделай фото своих губ крупным планом при мягком свете и отправь с подписью «жду твоих».', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Сделай фото своих губ крупным планом при мягком свете и отправь с подписью «жду твоих».'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Запиши 10-секундное аудио, где просто слышно твоё тихое дыхание и короткое «скучаю» в конце.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Запиши 10-секундное аудио, где просто слышно твоё тихое дыхание и короткое «скучаю» в конце.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Скинь трек, который прямо сейчас идеально подходит для вашего медленного танца вечером.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Скинь трек, который прямо сейчас идеально подходит для вашего медленного танца вечером.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Напиши партнёру короткий сценарий идеального романтического утра, которое вы устроите при следующей встрече.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Напиши партнёру короткий сценарий идеального романтического утра, которое вы устроите при следующей встрече.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Запиши кружочек, закутавшись в плед, и покажи, сколько места рядом с тобой свободно для партнёра.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Запиши кружочек, закутавшись в плед, и покажи, сколько места рядом с тобой свободно для партнёра.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Сделай фото своего взгляда в зеркале и подпиши, о чём ты сейчас думаешь, глядя на себя.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Сделай фото своего взгляда в зеркале и подпиши, о чём ты сейчас думаешь, глядя на себя.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Отправь партнёру сообщение с тремя обещаниями нежности, которые обязательно исполнишь вживую.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Отправь партнёру сообщение с тремя обещаниями нежности, которые обязательно исполнишь вживую.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Нарисуй на листе бумаги или в заметках на телефоне маленькое сердечко с датой следующей встречи и пришли скриншот.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Нарисуй на листе бумаги или в заметках на телефоне маленькое сердечко с датой следующей встречи и пришли скриншот.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Запиши голосовое, в котором изображаешь, как будешь будить партнёра поцелуями в выходной день.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Запиши голосовое, в котором изображаешь, как будешь будить партнёра поцелуями в выходной день.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Пришли фото своей любимой домашней футболки или худи, в которой хотел бы обнять партнёра прямо сейчас.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Пришли фото своей любимой домашней футболки или худи, в которой хотел бы обнять партнёра прямо сейчас.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Напиши в чате сообщение одним потоком мыслей на 4–5 строк о том, как сильно тебя тянет к партнёру сегодня.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Напиши в чате сообщение одним потоком мыслей на 4–5 строк о том, как сильно тебя тянет к партнёру сегодня.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Запиши кружочек с приглушённым светом, приложив палец к губам, как знак вашего маленького секрета.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Запиши кружочек с приглушённым светом, приложив палец к губам, как знак вашего маленького секрета.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Сфотографируй свою ладонь раскрытой на кровати или диване и подпиши: «ложись сюда».', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Сфотографируй свою ладонь раскрытой на кровати или диване и подпиши: «ложись сюда».'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Пришли голосовое, где читаешь 4 строчки любого красивого стихотворения или цитаты о любви низким голосом.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Пришли голосовое, где читаешь 4 строчки любого красивого стихотворения или цитаты о любви низким голосом.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Сделай селфи с чуть растрёпанными волосами и подписью «вот таким ты увидишь меня утром».', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Сделай селфи с чуть растрёпанными волосами и подписью «вот таким ты увидишь меня утром».'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Напиши 5 комплиментов внешности и характеру партнёра, каждый отдельным сообщением подряд.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Напиши 5 комплиментов внешности и характеру партнёра, каждый отдельным сообщением подряд.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Запиши аудио на 15 секунд, в котором подробно описываешь, как долго будешь обнимать партнёра при встрече.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Запиши аудио на 15 секунд, в котором подробно описываешь, как долго будешь обнимать партнёра при встрече.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Отправь фото чашки чая, кофе или напитка у себя в руках и скажи в голосовом, что готов согревать партнёра не хуже.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Отправь фото чашки чая, кофе или напитка у себя в руках и скажи в голосовом, что готов согревать партнёра не хуже.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Сделай скриншот или фото своего самого тёплого совместного воспоминания из переписки или галереи и объясни, почему выбрал именно его.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Сделай скриншот или фото своего самого тёплого совместного воспоминания из переписки или галереи и объясни, почему выбрал именно его.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Запиши кружочек, где ты медленно проводишь рукой по своей шее и смотришь прямо в объектив.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Запиши кружочек, где ты медленно проводишь рукой по своей шее и смотришь прямо в объектив.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Придумай и опиши текстом свидание мечты за 5 шагов: от встречи у двери до момента, когда вы останетесь вдвоём под одеялом.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Придумай и опиши текстом свидание мечты за 5 шагов: от встречи у двери до момента, когда вы останетесь вдвоём под одеялом.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Отправь голосовое шёпотом перед самым сном или в тишине комнаты, будто партнёр лежит на соседней подушке.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Отправь голосовое шёпотом перед самым сном или в тишине комнаты, будто партнёр лежит на соседней подушке.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Сфотографируй свои ноги в носках или босиком под одеялом и пригласи партнёра «залезть погреться».', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Сфотографируй свои ноги в носках или босиком под одеялом и пригласи партнёра «залезть погреться».'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Напиши три причины, почему именно сегодня партнёр кажется тебе особенно притягательным.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Напиши три причины, почему именно сегодня партнёр кажется тебе особенно притягательным.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Запиши короткое видео или кружочек, как ты задуваешь воображаемую свечу и загадываешь желание про вас двоих.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Запиши короткое видео или кружочек, как ты задуваешь воображаемую свечу и загадываешь желание про вас двоих.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Отправь партнёру голосовое без единого лишнего слова — только три медленных нежных фразы подряд.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Отправь партнёру голосовое без единого лишнего слова — только три медленных нежных фразы подряд.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Сделай фото линии своего подбородка и шеи в профиль и отправь с подписью «скучает по твоим губам».', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Сделай фото линии своего подбородка и шеи в профиль и отправь с подписью «скучает по твоим губам».'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Опиши текстом в 3 предложениях, каким был твой самый сладкий поцелуй с партнёром за всё время.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Опиши текстом в 3 предложениях, каким был твой самый сладкий поцелуй с партнёром за всё время.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Запиши 15-секундный кружочек в темноте с одной лишь подсветкой экрана и пожелай партнёру горячих снов.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Запиши 15-секундный кружочек в темноте с одной лишь подсветкой экрана и пожелай партнёру горячих снов.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Пришли 3 эмодзи, которые описывают твой идеальный вечер вдвоём, и попроси партнёра угадать план, потом раскрой его.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Пришли 3 эмодзи, которые описывают твой идеальный вечер вдвоём, и попроси партнёра угадать план, потом раскрой его.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Напиши партнёру любовную записку так, будто вы расстались всего на пару часов, а скучаешь на целый год.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Напиши партнёру любовную записку так, будто вы расстались всего на пару часов, а скучаешь на целый год.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Сфотографируй свою кровать или диван с тёплым светом лампы и подпиши: «тут не хватает только тебя».', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Сфотографируй свою кровать или диван с тёплым светом лампы и подпиши: «тут не хватает только тебя».'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Запиши голосовое, в котором называешь партнёра самыми нежными словами, какие только придут в голову за 20 секунд.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Запиши голосовое, в котором называешь партнёра самыми нежными словами, какие только придут в голову за 20 секунд.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Сделай фото своей руки на своём плече или груди, показав, чьи прикосновения ты сейчас представляешь.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Сделай фото своей руки на своём плече или груди, показав, чьи прикосновения ты сейчас представляешь.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Отправь партнёру «виртуальный поцелуй»: опиши подробно, куда, как долго и с какой нежностью целуешь его прямо сейчас.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Отправь партнёру «виртуальный поцелуй»: опиши подробно, куда, как долго и с какой нежностью целуешь его прямо сейчас.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Запиши кружочек с улыбкой, прикусив нижнюю губу на пару секунд в конце.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Запиши кружочек с улыбкой, прикусив нижнюю губу на пару секунд в конце.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Скинь в чат фото своей любимой вещи, которая пахнет тобой, и пообещай дать поносить её при встрече.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Скинь в чат фото своей любимой вещи, которая пахнет тобой, и пообещай дать поносить её при встрече.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Напиши короткий флиртующий вопрос, на который партнёр обязан ответить честно сразу после этого хода.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Напиши короткий флиртующий вопрос, на который партнёр обязан ответить честно сразу после этого хода.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Запиши аудио, где признаёшься, какая часть тела партнёра чаще всего всплывает у тебя перед глазами перед сном.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Запиши аудио, где признаёшься, какая часть тела партнёра чаще всего всплывает у тебя перед глазами перед сном.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Сделай фото силуэта или тени на стене при вечернем свете и отправь как романтическую открытку.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Сделай фото силуэта или тени на стене при вечернем свете и отправь как романтическую открытку.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Отправь голосовое, где тихим голосом рассказываешь, за что поцеловал бы партнёра прямо сейчас в лоб, в щёку и в губы.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Отправь голосовое, где тихим голосом рассказываешь, за что поцеловал бы партнёра прямо сейчас в лоб, в щёку и в губы.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Напиши 3 коротких желания «лайт-уровня», которые хочешь выполнить с партнёром в первые 10 минут следующей встречи.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Напиши 3 коротких желания «лайт-уровня», которые хочешь выполнить с партнёром в первые 10 минут следующей встречи.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Запиши кружочек, как медленно поправляешь волосы и смотришь в камеру взглядом «иди сюда».', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Запиши кружочек, как медленно поправляешь волосы и смотришь в камеру взглядом «иди сюда».'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Сфотографируй свои глаза максимально близко и напиши, что в них сейчас только один человек.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Сфотографируй свои глаза максимально близко и напиши, что в них сейчас только один человек.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Пришли голосовое с лёгким смешком и фразой «ты даже не представляешь, как сильно я хочу к тебе под бок».', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Пришли голосовое с лёгким смешком и фразой «ты даже не представляешь, как сильно я хочу к тебе под бок».'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Напиши мини-диалог из 4 реплик про вашу идеальную ночь под шум дождя за окном.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Напиши мини-диалог из 4 реплик про вашу идеальную ночь под шум дождя за окном.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Сделай фото уголка своей улыбки и подпиши, какую фразу партнёра ты сейчас вспоминаешь.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Сделай фото уголка своей улыбки и подпиши, какую фразу партнёра ты сейчас вспоминаешь.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Запиши 10-секундное голосовое, в котором считаешь до пяти всё тише и нежнее, а на «пять» говоришь «целую».', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Запиши 10-секундное голосовое, в котором считаешь до пяти всё тише и нежнее, а на «пять» говоришь «целую».'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Отправь партнёру подборку из 3 коротких фраз, которые хочешь услышать от него сегодня перед сном.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Отправь партнёру подборку из 3 коротких фраз, которые хочешь услышать от него сегодня перед сном.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Сфотографируй, как обнимаешь подушку, и напиши, что на самом деле обнимаешь партнёра.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Сфотографируй, как обнимаешь подушку, и напиши, что на самом деле обнимаешь партнёра.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Запиши кружочек в горизонтальном положении на подушке и помани партнёра рукой к себе.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Запиши кружочек в горизонтальном положении на подушке и помани партнёра рукой к себе.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Придумай пароль вашей пары на сегодня — любое красивое слово, после которого каждый отправляет другому воздушный поцелуй.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Придумай пароль вашей пары на сегодня — любое красивое слово, после которого каждый отправляет другому воздушный поцелуй.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Отправь голосовое, где рассказываешь, какой момент из вашего первого свидания или переписки до сих пор заставляет сердце стучать.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Отправь голосовое, где рассказываешь, какой момент из вашего первого свидания или переписки до сих пор заставляет сердце стучать.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Сделай фото кисти руки партнёра (если есть в галерее) или своей руки с воображаемой рукой рядом и напиши пару тёплых строк.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Сделай фото кисти руки партнёра (если есть в галерее) или своей руки с воображаемой рукой рядом и напиши пару тёплых строк.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Напиши «инструкцию по обнимашкам с тобой» из 3 коротких пунктов для партнёра.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Напиши «инструкцию по обнимашкам с тобой» из 3 коротких пунктов для партнёра.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Запиши короткий кружочек, где ты шепчешь в камеру только имя партнёра и мягко улыбаешься.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Запиши короткий кружочек, где ты шепчешь в камеру только имя партнёра и мягко улыбаешься.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Сфотографируй свои ключицы под чуть спущенным воротником футболки или кофты — дразняще, но нежно.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Сфотографируй свои ключицы под чуть спущенным воротником футболки или кофты — дразняще, но нежно.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Отправь текстовый «приказ для души»: например, «улыбнись прямо сейчас и представь мои руки у себя на талии».', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Отправь текстовый «приказ для души»: например, «улыбнись прямо сейчас и представь мои руки у себя на талии».'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Запиши аудио на 20 секунд, где перечисляешь, как именно согреешь партнёра, если он замёрзнет.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Запиши аудио на 20 секунд, где перечисляешь, как именно согреешь партнёра, если он замёрзнет.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Сделай фото своего силуэта в зеркале в домашней одежде и напиши, что скучаешь по близкому теплу.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Сделай фото своего силуэта в зеркале в домашней одежде и напиши, что скучаешь по близкому теплу.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Напиши короткое «письмо в будущее» про ваш первый вечер, когда вы наконец-то останетесь вдвоём без дел.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Напиши короткое «письмо в будущее» про ваш первый вечер, когда вы наконец-то останетесь вдвоём без дел.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Запиши кружочек, где медленно касаешься пальцами своих губ и смотришь прямо в камеру.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Запиши кружочек, где медленно касаешься пальцами своих губ и смотришь прямо в камеру.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Отправь голосовое со словами благодарности за один конкретный момент близости, который был между вами.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Отправь голосовое со словами благодарности за один конкретный момент близости, который был между вами.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Сфотографируй запястье или шею рядом с мягким светом гирлянды/лампы и отправь как тёплый вечерний привет.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Сфотографируй запястье или шею рядом с мягким светом гирлянды/лампы и отправь как тёплый вечерний привет.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Придумай для партнёра романтический титул на этот вечер и обратись к нему так в коротком голосовом.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Придумай для партнёра романтический титул на этот вечер и обратись к нему так в коротком голосовом.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Напиши фразу, от которой у тебя самого становится тепло на душе, и отправь её партнёру без лишних комментариев.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Напиши фразу, от которой у тебя самого становится тепло на душе, и отправь её партнёру без лишних комментариев.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Запиши финальный лёгкий кружочек этого раунда: посмотри в камеру, вздохни с улыбкой и скажи, что это только начало игры.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Запиши финальный лёгкий кружочек этого раунда: посмотри в камеру, вздохни с улыбкой и скажи, что это только начало игры.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Сфотографируй свой тёплый плед или подушку и напиши, где именно сейчас должно быть твоё лицо на моей груди или плече.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Сфотографируй свой тёплый плед или подушку и напиши, где именно сейчас должно быть твоё лицо на моей груди или плече.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'EASY', 'Пришли голосовое на 10 секунд с мягким «мурашечным» шёпотом о том, как приятно обниматься с тобой без одежды под одеялом.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'EASY' AND question_text = 'Пришли голосовое на 10 секунд с мягким «мурашечным» шёпотом о том, как приятно обниматься с тобой без одежды под одеялом.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Обними партнёра сзади максимально крепко и 1 минуту медленно целуй ему шею и за ухом.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Обними партнёра сзади максимально крепко и 1 минуту медленно целуй ему шею и за ухом.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Смотрите друг другу в глаза вплотную 60 секунд без слов — кто первым не выдержит, тот целует второго.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Смотрите друг другу в глаза вплотную 60 секунд без слов — кто первым не выдержит, тот целует второго.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Сделай партнёру 3-минутный расслабляющий массаж плеч, шеи и затылка, стоя или сидя позади.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Сделай партнёру 3-минутный расслабляющий массаж плеч, шеи и затылка, стоя или сидя позади.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Медленно поцелуй партнёра в 5 разных мест (лоб, веки, щёки, уголок губ, ключицы), не касаясь самих губ до самого конца.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Медленно поцелуй партнёра в 5 разных мест (лоб, веки, щёки, уголок губ, ключицы), не касаясь самих губ до самого конца.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Прижми партнёра к стене и подари ему долгий глубокий поцелуй на целую минуту.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Прижми партнёра к стене и подари ему долгий глубокий поцелуй на целую минуту.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Посади партнёра к себе на колени лицом к лицу, обними за талию и просто покачивайтесь вместе в тишине 1 минуту.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Посади партнёра к себе на колени лицом к лицу, обними за талию и просто покачивайтесь вместе в тишине 1 минуту.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Разреши партнёру провести ладонями по всему твоему телу поверх одежды, пока ты стоишь с закрытыми глазами.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Разреши партнёру провести ладонями по всему твоему телу поверх одежды, пока ты стоишь с закрытыми глазами.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Пошепчи партнёру на ухо 3 причины, почему ты прямо сейчас хочешь его больше всего на свете.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Пошепчи партнёру на ухо 3 причины, почему ты прямо сейчас хочешь его больше всего на свете.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Станцуй медленный танец вплотную (хоть без музыки), положив голову на плечо партнёру.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Станцуй медленный танец вплотную (хоть без музыки), положив голову на плечо партнёру.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Сними с партнёра одну вещь (кофту, футболку или ремень) максимально медленно, целуя открывшуюся кожу.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Сними с партнёра одну вещь (кофту, футболку или ремень) максимально медленно, целуя открывшуюся кожу.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Поцелуй каждую ладонь, запястье и каждый палец партнёра по очереди.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Поцелуй каждую ладонь, запястье и каждый палец партнёра по очереди.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Лягте рядом лицом к лицу, переплетите ноги и 2 минуты просто гладьте друг друга по спине и волосам.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Лягте рядом лицом к лицу, переплетите ноги и 2 минуты просто гладьте друг друга по спине и волосам.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Прикуси нижнюю губу партнёра во время поцелуя и мягко оттяни её на секунду.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Прикуси нижнюю губу партнёра во время поцелуя и мягко оттяни её на секунду.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Проведи кончиками пальцев или ногтей еле заметно по всей спине партнёра от шеи до поясницы (чтобы пошли мурашки).', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Проведи кончиками пальцев или ногтей еле заметно по всей спине партнёра от шеи до поясницы (чтобы пошли мурашки).'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Погладь партнёра по внутренней стороне бедра поверх одежды или под ней 1 минуту, не торопясь дальше.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Погладь партнёра по внутренней стороне бедра поверх одежды или под ней 1 минуту, не торопясь дальше.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Скажи партнёру самый смелый комплимент его телу, глядя прямо в глаза в 10 сантиметрах друг от друга.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Скажи партнёру самый смелый комплимент его телу, глядя прямо в глаза в 10 сантиметрах друг от друга.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Поцелуй партнёра вдоль всего позвоночника, предварительно приподняв или сняв с него верхнюю одежду.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Поцелуй партнёра вдоль всего позвоночника, предварительно приподняв или сняв с него верхнюю одежду.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Завяжи партнёру глаза на 2 минуты и целуй его в случайные точки лица и шеи, пока он угадывает следующую.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Завяжи партнёру глаза на 2 минуты и целуй его в случайные точки лица и шеи, пока он угадывает следующую.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Прижмись к партнёру всем телом на кровати или диване и 1 минуту глубоко дышите в одном ритме.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Прижмись к партнёру всем телом на кровати или диване и 1 минуту глубоко дышите в одном ритме.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Возьми руки партнёра и сам положи их туда, куда тебе прямо сейчас хочется, чтобы он тебя обнял или погладил.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Возьми руки партнёра и сам положи их туда, куда тебе прямо сейчас хочется, чтобы он тебя обнял или погладил.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Оставь лёгкий, но жаркий поцелуй в ямочку на шее и ключице, медленно проводя языком.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Оставь лёгкий, но жаркий поцелуй в ямочку на шее и ключице, медленно проводя языком.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Сядь напротив партнёра, сними с него носки или обувь и помассируй ступни и икры 2 минуты.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Сядь напротив партнёра, сними с него носки или обувь и помассируй ступни и икры 2 минуты.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Попробуй 30 секунд целоваться, держа руки строго за спиной и не помогая ими вообще.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Попробуй 30 секунд целоваться, держа руки строго за спиной и не помогая ими вообще.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Укройся с партнёром одним одеялом, разденьтесь хотя бы по пояс и 2 минуты просто грейтесь кожей к коже.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Укройся с партнёром одним одеялом, разденьтесь хотя бы по пояс и 2 минуты просто грейтесь кожей к коже.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Сделай партнёру серию коротких дразнящих поцелуев в шею, пока он считает до десяти.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Сделай партнёру серию коротких дразнящих поцелуев в шею, пока он считает до десяти.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Сядь к партнёру максимально близко, положи его руки себе на талию и целуйтесь 1 минуту без отрыва.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Сядь к партнёру максимально близко, положи его руки себе на талию и целуйтесь 1 минуту без отрыва.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Проведи кончиками пальцев от висков партнёра через шею, плечи и до самых запястий, почти невесомо касаясь кожи.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Проведи кончиками пальцев от висков партнёра через шею, плечи и до самых запястий, почти невесомо касаясь кожи.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Прижми партнёра к себе со спины, обними за талию и 30 секунд тихо дыши ему в шею.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Прижми партнёра к себе со спины, обними за талию и 30 секунд тихо дыши ему в шею.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Сделай партнёру 5-минутный расслабляющий массаж плеч и шеи, добавив в конце три долгих поцелуя.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Сделай партнёру 5-минутный расслабляющий массаж плеч и шеи, добавив в конце три долгих поцелуя.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Закрой глаза партнёру ладонью и подари 5 неожиданных поцелуев в разные места лица и шеи.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Закрой глаза партнёру ладонью и подари 5 неожиданных поцелуев в разные места лица и шеи.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Сними с партнёра одну верхнюю вещь так медленно и нежно, будто это самая важная сцена вечера.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Сними с партнёра одну верхнюю вещь так медленно и нежно, будто это самая важная сцена вечера.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Лягте лицом друг к другу на расстоянии пары сантиметров и просто смотрите в глаза, слегка касаясь носами, 40 секунд.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Лягте лицом друг к другу на расстоянии пары сантиметров и просто смотрите в глаза, слегка касаясь носами, 40 секунд.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Поцелуй каждую ладонь партнёра изнутри и медленно прижми его руку к своей груди.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Поцелуй каждую ладонь партнёра изнутри и медленно прижми его руку к своей груди.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Прошепчи прямо в губы партнёра самую нежную фразу о том, как тебе хорошо рядом с ним, не давая сразу поцеловать тебя в ответ.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Прошепчи прямо в губы партнёра самую нежную фразу о том, как тебе хорошо рядом с ним, не давая сразу поцеловать тебя в ответ.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Погладь внутреннюю сторону предплечья и кисть партнёра круговыми движениями 1 минуту, глядя ему в глаза.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Погладь внутреннюю сторону предплечья и кисть партнёра круговыми движениями 1 минуту, глядя ему в глаза.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Уложи голову партнёра себе на грудь или колени и 2 минуты нежно перебирай его волосы.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Уложи голову партнёра себе на грудь или колени и 2 минуты нежно перебирай его волосы.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Поцелуй партнёра вдоль всей линии челюсти от подбородка до мочки уха, слегка касаясь губами кожи.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Поцелуй партнёра вдоль всей линии челюсти от подбородка до мочки уха, слегка касаясь губами кожи.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Встаньте в обнимку и медленно покачайтесь под воображаемую или включённую музыку без одежды по пояс или в домашнем.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Встаньте в обнимку и медленно покачайтесь под воображаемую или включённую музыку без одежды по пояс или в домашнем.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Дотронься губами до ключиц партнёра и проведи по ним лёгкую дорожку из десяти маленьких поцелуев.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Дотронься губами до ключиц партнёра и проведи по ним лёгкую дорожку из десяти маленьких поцелуев.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Посади партнёра к себе на колени лицом к себе, обхвати за спину и подари три глубоких поцелуя с паузами.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Посади партнёра к себе на колени лицом к себе, обхвати за спину и подари три глубоких поцелуя с паузами.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Медленно расстегни или сдвинь ворот одежды партнёра и согрей его плечи ладонями и губами.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Медленно расстегни или сдвинь ворот одежды партнёра и согрей его плечи ладонями и губами.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Прикуси нижнюю губу партнёра едва заметно и сразу смени укус мягким, долгим поцелуем.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Прикуси нижнюю губу партнёра едва заметно и сразу смени укус мягким, долгим поцелуем.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Возьми лицо партнёра в обе ладони и поцелуй его в лоб, веки, кончик носа и только потом — в губы.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Возьми лицо партнёра в обе ладони и поцелуй его в лоб, веки, кончик носа и только потом — в губы.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Попроси партнёра лечь на живот и 2 минуты рисуй пальцем узоры вдоль его позвоночника поверх кожи или тонкой футболки.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Попроси партнёра лечь на живот и 2 минуты рисуй пальцем узоры вдоль его позвоночника поверх кожи или тонкой футболки.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Обхвати бёдра партнёра руками и мягко притяни к себе так плотно, чтобы почувствовать тепло тела целиком.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Обхвати бёдра партнёра руками и мягко притяни к себе так плотно, чтобы почувствовать тепло тела целиком.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Сделай партнёру «тёплое дыхание»: подыши на запястья, шею и ключицы, затем сразу коснись этих мест губами.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Сделай партнёру «тёплое дыхание»: подыши на запястья, шею и ключицы, затем сразу коснись этих мест губами.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Поцелуй партнёра в уголок губ так долго и дразняще, чтобы ему самому захотелось повернуть твою голову к себе.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Поцелуй партнёра в уголок губ так долго и дразняще, чтобы ему самому захотелось повернуть твою голову к себе.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Сделай лёгкий массаж поясницы партнёра тёплыми руками в течение 2 минут, слегка заходя пальцами под край одежды.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Сделай лёгкий массаж поясницы партнёра тёплыми руками в течение 2 минут, слегка заходя пальцами под край одежды.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Сядь напротив партнёра, переплети ваши ноги и нежно гладь его икры и колени, глядя прямо в глаза.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Сядь напротив партнёра, переплети ваши ноги и нежно гладь его икры и колени, глядя прямо в глаза.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Проведи подушечками пальцев по губам партнёра, потом по его шее, а затем замени пальцы своими губами.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Проведи подушечками пальцев по губам партнёра, потом по его шее, а затем замени пальцы своими губами.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Прижми партнёра к стене лёгким движением без резкости и поцелуй так, будто вы только вернулись с первого удачного свидания.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Прижми партнёра к стене лёгким движением без резкости и поцелуй так, будто вы только вернулись с первого удачного свидания.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Поцелуй партнёра ровно в центр груди (или между ключиц) и задержись там губами на 15 секунд.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Поцелуй партнёра ровно в центр груди (или между ключиц) и задержись там губами на 15 секунд.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Погладь спину партнёра под футболкой/кофтой голыми ладонями, медленно спускаясь до талии и поднимаясь обратно.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Погладь спину партнёра под футболкой/кофтой голыми ладонями, медленно спускаясь до талии и поднимаясь обратно.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Сделай партнёру комплимент, глядя в упор, и за каждый комплимент подари по одному поцелую (минимум 5 подряд).', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Сделай партнёру комплимент, глядя в упор, и за каждый комплимент подари по одному поцелую (минимум 5 подряд).'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Приложи губы к пульсу на шее партнёра и просто послушай его сердцебиение, нежно обнимая за плечи.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Приложи губы к пульсу на шее партнёра и просто послушай его сердцебиение, нежно обнимая за плечи.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Проведи лёгкий кончик ногтей по спине и затылку партнёра, чтобы вызвать мурашки по всей коже.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Проведи лёгкий кончик ногтей по спине и затылку партнёра, чтобы вызвать мурашки по всей коже.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Сядь сбоку, прижмись щекой к плечу партнёра и позволь ему 1 минуту просто ласкать твои руки и шею.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Сядь сбоку, прижмись щекой к плечу партнёра и позволь ему 1 минуту просто ласкать твои руки и шею.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Попроси партнёра не двигаться 45 секунд и в это время медленно исследуй губами его лицо, шею и плечи.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Попроси партнёра не двигаться 45 секунд и в это время медленно исследуй губами его лицо, шею и плечи.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Сними с партнёра носки, согрей его стопы в своих руках и сделай лёгкий расслабляющий массаж ступней 2 минуты.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Сними с партнёра носки, согрей его стопы в своих руках и сделай лёгкий расслабляющий массаж ступней 2 минуты.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Возьми руку партнёра и проведи ей по тем местам на своём лице, шее и груди, где хочешь чувствовать его касания прямо сейчас.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Возьми руку партнёра и проведи ей по тем местам на своём лице, шее и груди, где хочешь чувствовать его касания прямо сейчас.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Поцелуй партнёра за ухом и сразу прошепчи самое откровенное слово или ласковое признание на этот вечер.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Поцелуй партнёра за ухом и сразу прошепчи самое откровенное слово или ласковое признание на этот вечер.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Сделай 3 подхода «почти поцелуй»: приближайся к губам на пару миллиметров, задерживай дыхание и на четвёртый раз целуй по-настоящему.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Сделай 3 подхода «почти поцелуй»: приближайся к губам на пару миллиметров, задерживай дыхание и на четвёртый раз целуй по-настоящему.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Лягте рядом на бок «ложечкой», плотно прижавшись всем телом, и гладь руку, живот и бедро партнёра 2 минуты.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Лягте рядом на бок «ложечкой», плотно прижавшись всем телом, и гладь руку, живот и бедро партнёра 2 минуты.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Поцелуй партнёра по одной стороне шеи и медленно спустись губами к плечу, затем повтори с другой стороны.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Поцелуй партнёра по одной стороне шеи и медленно спустись губами к плечу, затем повтори с другой стороны.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Проведи рукой от затылка до самого низа спины партнёра, каждый раз слегка сжимая талию в конце движения.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Проведи рукой от затылка до самого низа спины партнёра, каждый раз слегка сжимая талию в конце движения.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Закрой уши и глаза шуму — прижмитесь лбами, возьмитесь за руки и проведите 30 секунд в тишине, а потом поцелуйтесь максимально нежно.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Закрой уши и глаза шуму — прижмитесь лбами, возьмитесь за руки и проведите 30 секунд в тишине, а потом поцелуйтесь максимально нежно.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Попроси партнёра повернуться спиной и оставь цепочку медленных поцелуев от седьмого позвонка вниз до середины спины.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Попроси партнёра повернуться спиной и оставь цепочку медленных поцелуев от седьмого позвонка вниз до середины спины.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Погладь скулы и шею партнёра тыльной стороной ладони, затем мягко притяни за затылок к долгому поцелую.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Погладь скулы и шею партнёра тыльной стороной ладони, затем мягко притяни за затылок к долгому поцелую.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Приляг на партнёра сверху через одежду, поймай его взгляд и поцелуй в три разные точки, закончив губами.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Приляг на партнёра сверху через одежду, поймай его взгляд и поцелуй в три разные точки, закончив губами.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Сделай партнёру «танец пальцев»: 1 минуту касайся только кончиками пальцев его шеи, ключиц и боков, чтобы он чуть смеялся и заводился.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Сделай партнёру «танец пальцев»: 1 минуту касайся только кончиками пальцев его шеи, ключиц и боков, чтобы он чуть смеялся и заводился.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Поцелуй каждую фалангу пальцев одной руки партнёра, не отрывая от него тёплого взгляда.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Поцелуй каждую фалангу пальцев одной руки партнёра, не отрывая от него тёплого взгляда.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Обними партнёра за шею, прижмись грудью к груди и просто постой так 45 секунд, чувствуя тепло и ритм дыхания.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Обними партнёра за шею, прижмись грудью к груди и просто постой так 45 секунд, чувствуя тепло и ритм дыхания.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Слегка приподними подбородок партнёра одним пальцем и подари самый аккуратный, но затяжной поцелуй.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Слегка приподними подбородок партнёра одним пальцем и подари самый аккуратный, но затяжной поцелуй.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Помассируй живот партнёра мягкими круговыми движениями тёплой ладонью под одеждой.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Помассируй живот партнёра мягкими круговыми движениями тёплой ладонью под одеждой.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Поцелуй партнёра в ямочку на плече и оставь там лёгкий влажный след губами.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Поцелуй партнёра в ямочку на плече и оставь там лёгкий влажный след губами.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Положи руку на бедро партнёра чуть выше колена и плавно проведи вверх и вниз, сжимая кожу совсем чуть-чуть.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Положи руку на бедро партнёра чуть выше колена и плавно проведи вверх и вниз, сжимая кожу совсем чуть-чуть.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Сядь рядом на диван, забери обе руки партнёра и 1 минуту медленно грей их в своих ладонях с лёгкими поцелуями.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Сядь рядом на диван, забери обе руки партнёра и 1 минуту медленно грей их в своих ладонях с лёгкими поцелуями.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Попроси партнёра закрыть глаза и угадать, чем именно ты прикасаешься к его шее и рукам — пальцами, губами или кончиком носа.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Попроси партнёра закрыть глаза и угадать, чем именно ты прикасаешься к его шее и рукам — пальцами, губами или кончиком носа.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Поцелуй мочку уха партнёра, слегка прихвати губами и отпусти с мягким выдохом.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Поцелуй мочку уха партнёра, слегка прихвати губами и отпусти с мягким выдохом.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Проведи линию пальцем по центру груди партнёра вниз до пупка через одежду и нажми ладонью чуть крепче на секунду.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Проведи линию пальцем по центру груди партнёра вниз до пупка через одежду и нажми ладонью чуть крепче на секунду.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Укройся с партнёром пледом, обнимите друг друга ногами и поцелуйтесь так, будто вокруг никого нет и время остановилось.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Укройся с партнёром пледом, обнимите друг друга ногами и поцелуйтесь так, будто вокруг никого нет и время остановилось.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Сделай партнёру лёгкий массаж головы и висков 2 минуты, пока он полностью не расслабится в твоих руках.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Сделай партнёру лёгкий массаж головы и висков 2 минуты, пока он полностью не расслабится в твоих руках.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Прижми партнёра к спинке дивана или кресла, нависни сверху и целуй его губы, шею и ключицы 1 минуту.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Прижми партнёра к спинке дивана или кресла, нависни сверху и целуй его губы, шею и ключицы 1 минуту.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Потрогай внутреннюю сторону локтя и запястье партнёра, оставляя на них мягкие поцелуи.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Потрогай внутреннюю сторону локтя и запястье партнёра, оставляя на них мягкие поцелуи.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Скажи партнёру тихо на ухо, какую одну деталь в его теле прямо сейчас хочется трогать дольше всего, и сразу дотронься до неё.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Скажи партнёру тихо на ухо, какую одну деталь в его теле прямо сейчас хочется трогать дольше всего, и сразу дотронься до неё.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Возьми партнёра за талию двумя руками, притяни вплотную и сделай один очень медленный, глубокий вдох вместе.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Возьми партнёра за талию двумя руками, притяни вплотную и сделай один очень медленный, глубокий вдох вместе.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Поцелуй партнёра в шею прямо под волосами сзади, приобняв за плечи.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Поцелуй партнёра в шею прямо под волосами сзади, приобняв за плечи.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Погладь бок партнёра от подмышки до бедра плавным непрерывным движением ладони.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Погладь бок партнёра от подмышки до бедра плавным непрерывным движением ладони.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Сделай 10 маленьких лёгких поцелуев на разных точках лица, рук и шеи партнёра, не повторяя ни одного места.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Сделай 10 маленьких лёгких поцелуев на разных точках лица, рук и шеи партнёра, не повторяя ни одного места.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Прижмись щекой к груди партнёра и проведи рукой по его спине вверх-вниз 30 секунд.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Прижмись щекой к груди партнёра и проведи рукой по его спине вверх-вниз 30 секунд.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Стяни одеяло или плед с плеч партнёра, поцелуй открывшееся плечо и аккуратно укрой обратно.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Стяни одеяло или плед с плеч партнёра, поцелуй открывшееся плечо и аккуратно укрой обратно.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Возьми партнёра за руки и поставь его ладони себе на талию и бёдра, показав, как хочется, чтобы он тебя держал.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Возьми партнёра за руки и поставь его ладони себе на талию и бёдра, показав, как хочется, чтобы он тебя держал.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Поцелуй партнёра так медленно, чтобы первый поцелуй длился ровно 30 секунд без резких движений.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Поцелуй партнёра так медленно, чтобы первый поцелуй длился ровно 30 секунд без резких движений.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Погладь колени и внешнюю сторону бёдер партнёра двумя руками, постепенно поднимаясь чуть выше.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Погладь колени и внешнюю сторону бёдер партнёра двумя руками, постепенно поднимаясь чуть выше.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Наклонись к уху партнёра, слегка коснись его губами и прошепчи «ты сегодня невероятно притягиваешь меня».', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Наклонись к уху партнёра, слегка коснись его губами и прошепчи «ты сегодня невероятно притягиваешь меня».'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Обними партнёра сбоку, положи голову ему на плечо и 1 минуту мягко гладь его живот или бок.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Обними партнёра сбоку, положи голову ему на плечо и 1 минуту мягко гладь его живот или бок.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Подари партнёру «прощально-приветственный» поцелуй: глубокий, тёплый и с мягким взглядом сразу после.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Подари партнёру «прощально-приветственный» поцелуй: глубокий, тёплый и с мягким взглядом сразу после.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Заверши лёгкий раунд, плотно прижав партнёра к себе и поцеловав в губы и шею с ощущением, что градус вот-вот поднимется.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Заверши лёгкий раунд, плотно прижав партнёра к себе и поцеловав в губы и шею с ощущением, что градус вот-вот поднимется.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Обними партнёра сзади за грудь и плечи и 40 секунд нежно целуй его шею, пока ваши сердца не начнут биться в одном ритме.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Обними партнёра сзади за грудь и плечи и 40 секунд нежно целуй его шею, пока ваши сердца не начнут биться в одном ритме.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'EASY', 'Попроси партнёра положить ладонь себе на затылок и направить твой поцелуй туда, куда ему сейчас хочется больше всего.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'EASY' AND question_text = 'Попроси партнёра положить ладонь себе на затылок и направить твой поцелуй туда, куда ему сейчас хочется больше всего.'
);

-- MEDIUM
INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какое моё прикосновение вызывает у тебя самые сильные мурашки и где именно на теле?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какое моё прикосновение вызывает у тебя самые сильные мурашки и где именно на теле?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'О чём самом чувственном ты думаешь перед сном, когда особенно скучаешь по моему телу?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'О чём самом чувственном ты думаешь перед сном, когда особенно скучаешь по моему телу?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какой наш поцелуй запомнился тебе ярче всего — где мы были и что происходило дальше?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какой наш поцелуй запомнился тебе ярче всего — где мы были и что происходило дальше?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Если бы я сейчас оказался прямо перед тобой, с чего бы ты начал, а где специально не стал торопиться?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Если бы я сейчас оказался прямо перед тобой, с чего бы ты начал, а где специально не стал торопиться?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какое бельё или какой образ на мне заводит тебя сильнее всего — вплоть до полного отсутствия одежды?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какое бельё или какой образ на мне заводит тебя сильнее всего — вплоть до полного отсутствия одежды?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что тебя возбуждает больше: когда инициативу полностью беру я или когда рулишь ты?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что тебя возбуждает больше: когда инициативу полностью беру я или когда рулишь ты?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какая часть моего тела притягивает твои руки и губы в первую очередь и что тебе хочется с ней делать?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какая часть моего тела притягивает твои руки и губы в первую очередь и что тебе хочется с ней делать?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Вспомни наш самый страстный поцелуй — что тебе хочется в нём продлить или усилить в следующий раз?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Вспомни наш самый страстный поцелуй — что тебе хочется в нём продлить или усилить в следующий раз?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Если бы я на десять минут полностью отдал своё тело в твои руки и не мог двигаться, что бы ты делал?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Если бы я на десять минут полностью отдал своё тело в твои руки и не мог двигаться, что бы ты делал?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какой мой звук, вздох или шёпот моментально сносит тебе крышу?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какой мой звук, вздох или шёпот моментально сносит тебе крышу?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Если можно целовать меня где угодно, кроме губ, какие три точки на теле ты выберешь?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Если можно целовать меня где угодно, кроме губ, какие три точки на теле ты выберешь?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что тебе нравится больше: когда одежда снимается медленно и дразняще или когда её буквально срывают?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что тебе нравится больше: когда одежда снимается медленно и дразняще или когда её буквально срывают?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какой ритм секса чаще всего доводит тебя до экстаза — медленный и глубокий или резкий и быстрый?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какой ритм секса чаще всего доводит тебя до экстаза — медленный и глубокий или резкий и быстрый?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Чего тебе хочется больше в нашу первую ночь после разлуки — долгой нежности или дикой страсти без тормозов?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Чего тебе хочется больше в нашу первую ночь после разлуки — долгой нежности или дикой страсти без тормозов?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что в моих сообщениях или фото сильнее всего будит в тебе желание прямо среди обычного дня?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что в моих сообщениях или фото сильнее всего будит в тебе желание прямо среди обычного дня?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Есть ли в сексе что-то, что тебе очень хочется попробовать со мной впервые, но мы ещё не успели?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Есть ли в сексе что-то, что тебе очень хочется попробовать со мной впервые, но мы ещё не успели?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что заводит тебя сильнее в самом начале близости — долгие поцелуи и прелюдия или быстрый переход к делу?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что заводит тебя сильнее в самом начале близости — долгие поцелуи и прелюдия или быстрый переход к делу?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какие звуки и слова с моей стороны во время секса возбуждают тебя больше всего?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какие звуки и слова с моей стороны во время секса возбуждают тебя больше всего?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Если бы мы прямо сейчас разделись по видеосвязи, на чём ты попросил бы меня задержаться дольше всего?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Если бы мы прямо сейчас разделись по видеосвязи, на чём ты попросил бы меня задержаться дольше всего?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Опиши мой поцелуй так, как ты его чувствуешь: губы, язык, руки, дыхание.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Опиши мой поцелуй так, как ты его чувствуешь: губы, язык, руки, дыхание.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какое сообщение от меня прямо сейчас заставило бы тебя отложить все дела и думать только о сексе?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какое сообщение от меня прямо сейчас заставило бы тебя отложить все дела и думать только о сексе?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какая ласка руками от меня приносит тебе самое сильное удовольствие?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какая ласка руками от меня приносит тебе самое сильное удовольствие?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Нравится ли тебе, когда в постели мы смотрим друг другу прямо в глаза до самого финала, или в какие-то моменты хочется закрыть глаза?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Нравится ли тебе, когда в постели мы смотрим друг другу прямо в глаза до самого финала, или в какие-то моменты хочется закрыть глаза?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какие комплименты твоему телу во время близости заводят тебя сильнее любых прикосновений?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какие комплименты твоему телу во время близости заводят тебя сильнее любых прикосновений?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какой самый неожиданный момент или место, где у нас уже была или могла бы быть близость, кажется тебе самым горячим?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какой самый неожиданный момент или место, где у нас уже была или могла бы быть близость, кажется тебе самым горячим?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Насколько сильно на твоё возбуждение влияет свет — полная темнота, полумрак или яркий свет, чтобы видеть каждую деталь?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Насколько сильно на твоё возбуждение влияет свет — полная темнота, полумрак или яркий свет, чтобы видеть каждую деталь?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что из того, как я двигаюсь и реагирую в постели, тебе снится или вспоминается чаще всего?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что из того, как я двигаюсь и реагирую в постели, тебе снится или вспоминается чаще всего?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что в моих поцелуях в шею или за ухом заставляет тебя терять концентрацию за секунду?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что в моих поцелуях в шею или за ухом заставляет тебя терять концентрацию за секунду?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Как ты относишься к долгой прелюдии без проникновения — когда мы 20 минут только целуемся и трогаем друг друга?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Как ты относишься к долгой прелюдии без проникновения — когда мы 20 минут только целуемся и трогаем друг друга?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Где тебе нравится, чтобы мои руки находились, когда мы стоим в обнимку и страстно целуемся?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Где тебе нравится, чтобы мои руки находились, когда мы стоим в обнимку и страстно целуемся?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что заводит тебя сильнее: лёгкое скольжение кончиками пальцев по коже или уверенное крепкое сжатие?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что заводит тебя сильнее: лёгкое скольжение кончиками пальцев по коже или уверенное крепкое сжатие?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Нравится ли тебе, когда во время поцелуя я прикусываю твою нижнюю губу и слегка оттягиваю её?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Нравится ли тебе, когда во время поцелуя я прикусываю твою нижнюю губу и слегка оттягиваю её?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какая зона на твоём теле реагирует на язык и тёплое дыхание быстрее остальных, кроме интимных мест?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какая зона на твоём теле реагирует на язык и тёплое дыхание быстрее остальных, кроме интимных мест?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что тебя возбуждает больше: когда мы флиртуем в людном месте, зная, что дома разденемся, или когда напряжение начинается уже в спальне?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что тебя возбуждает больше: когда мы флиртуем в людном месте, зная, что дома разденемся, или когда напряжение начинается уже в спальне?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какой самый смелый намёк от меня посреди обычного разговора заставляет тебя моментально завестись?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какой самый смелый намёк от меня посреди обычного разговора заставляет тебя моментально завестись?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Если бы мы устроили эротический массаж с маслом прямо сейчас, с какой части тела ты бы начал и где бы закончил?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Если бы мы устроили эротический массаж с маслом прямо сейчас, с какой части тела ты бы начал и где бы закончил?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Насколько тебе важна атмосфера перед сексом — свечи, музыка, душ вдвоём — или достаточно просто одного взгляда?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Насколько тебе важна атмосфера перед сексом — свечи, музыка, душ вдвоём — или достаточно просто одного взгляда?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что тебя больше заводит в первом прикосновении через одежду: рука под футболкой, скольжение по бёдрам или объятие сзади вплотную?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что тебя больше заводит в первом прикосновении через одежду: рука под футболкой, скольжение по бёдрам или объятие сзади вплотную?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какой мой взгляд во время флирта или близости действует на тебя сильнее любых слов?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какой мой взгляд во время флирта или близости действует на тебя сильнее любых слов?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Нравится ли тебе дразнить друг друга через ткань белья, не снимая его сразу до конца?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Нравится ли тебе дразнить друг друга через ткань белья, не снимая его сразу до конца?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что бы ты сделал первым делом, если бы мы оказались вдвоём в лифте и знали, что у нас есть 30 секунд?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что бы ты сделал первым делом, если бы мы оказались вдвоём в лифте и знали, что у нас есть 30 секунд?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Как меняется твоё дыхание и ощущение в теле, когда я шепчу что-то откровенное прямо на ухо?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Как меняется твоё дыхание и ощущение в теле, когда я шепчу что-то откровенное прямо на ухо?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что тебе нравится больше: раздевать меня самостоятельно предмет за предметом или смотреть, как я медленно раздеваюсь перед тобой?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что тебе нравится больше: раздевать меня самостоятельно предмет за предметом или смотреть, как я медленно раздеваюсь перед тобой?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какая часть нашего обычного, несексуального общения вдруг может завести тебя сильнее, чем откровенный флирт?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какая часть нашего обычного, несексуального общения вдруг может завести тебя сильнее, чем откровенный флирт?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Нравится ли тебе, когда в процессе близости мы много целуемся в губы, или в какой-то момент хочется переключиться только на тело?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Нравится ли тебе, когда в процессе близости мы много целуемся в губы, или в какой-то момент хочется переключиться только на тело?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какие прикосновения к внутренней стороне твоих бёдер и живота сводят тебя с ума быстрее всего?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какие прикосновения к внутренней стороне твоих бёдер и живота сводят тебя с ума быстрее всего?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что заводит тебя больше: когда я глажу тебя по спине и пояснице или когда сжимаю ягодицы и притягиваю ближе?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что заводит тебя больше: когда я глажу тебя по спине и пояснице или когда сжимаю ягодицы и притягиваю ближе?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Вспомни момент, когда мы просто лежали в нижнем белье и всё напряжение висело в воздухе — что запомнилось ярче всего?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Вспомни момент, когда мы просто лежали в нижнем белье и всё напряжение висело в воздухе — что запомнилось ярче всего?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какой наш совместный душ был или мог бы быть самым чувственным — что хочется делать под горячей водой?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какой наш совместный душ был или мог бы быть самым чувственным — что хочется делать под горячей водой?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Насколько легко ты открываешься в постели, когда слышишь, как сильно партнёр тебя хочет?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Насколько легко ты открываешься в постели, когда слышишь, как сильно партнёр тебя хочет?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что в моей коже, её тепле или мягкости притягивает твои губы сильнее всего?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что в моей коже, её тепле или мягкости притягивает твои губы сильнее всего?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Нравится ли тебе начинать секс лениво и медленно, чтобы потом темп нарастал сам собой?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Нравится ли тебе начинать секс лениво и медленно, чтобы потом темп нарастал сам собой?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какое твоё любимое время суток для близости — раннее утро, день на адреналине или глубокая ночь?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какое твоё любимое время суток для близости — раннее утро, день на адреналине или глубокая ночь?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что тебе хочется услышать от меня в первые минуты после того, как мы разделись и легли рядом?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что тебе хочется услышать от меня в первые минуты после того, как мы разделись и легли рядом?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Как ты относишься к лёгкому флирту по видеозвонку — когда оба в одежде, но взгляд и слова уже максимально откровенные?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Как ты относишься к лёгкому флирту по видеозвонку — когда оба в одежде, но взгляд и слова уже максимально откровенные?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какая одежда из твоего или моего гардероба кажется тебе самой соблазнительной дома?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какая одежда из твоего или моего гардероба кажется тебе самой соблазнительной дома?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что тебя возбуждает больше: когда партнёр нежно целует всё тело сверху вниз или сразу фокусируется на самых горячих точках?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что тебя возбуждает больше: когда партнёр нежно целует всё тело сверху вниз или сразу фокусируется на самых горячих точках?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Нравится ли тебе чувствовать вес партнёра всем телом сверху, когда даже невозможно пошевелиться?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Нравится ли тебе чувствовать вес партнёра всем телом сверху, когда даже невозможно пошевелиться?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какой наш разговор о сексе на расстоянии заставил тебя дольше всего не спать ночью?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какой наш разговор о сексе на расстоянии заставил тебя дольше всего не спать ночью?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что в твоём теле хочется, чтобы я целовал и гладил дольше обычного при нашей следующей встрече?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что в твоём теле хочется, чтобы я целовал и гладил дольше обычного при нашей следующей встрече?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Насколько тебя заводит идея устроить вечер без секса — только поцелуи, прикосновения и раздевание, чтобы накопить максимум желания?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Насколько тебя заводит идея устроить вечер без секса — только поцелуи, прикосновения и раздевание, чтобы накопить максимум желания?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какое движение бёдрами во время близости приносит тебе самый яркий отклик?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какое движение бёдрами во время близости приносит тебе самый яркий отклик?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что для тебя важнее в хорошем сексе: попадание в один ритм, эмоциональный контакт или постоянные эксперименты?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что для тебя важнее в хорошем сексе: попадание в один ритм, эмоциональный контакт или постоянные эксперименты?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Нравится ли тебе, когда партнёр сам берёт твою руку и показывает, где и как именно его сейчас ласкать?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Нравится ли тебе, когда партнёр сам берёт твою руку и показывает, где и как именно его сейчас ласкать?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что тебя возбуждает сильнее: шёпот в полной тишине или тихие стоны сквозь музыку на фоне?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что тебя возбуждает сильнее: шёпот в полной тишине или тихие стоны сквозь музыку на фоне?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Если бы у нас было свидание в отеле, с чего бы начался наш вечер сразу после того, как принесли ключи?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Если бы у нас было свидание в отеле, с чего бы начался наш вечер сразу после того, как принесли ключи?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какая деталь в моих прикосновениях сразу даёт тебе понять, что я не просто нежничаю, а уже дико хочу тебя?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какая деталь в моих прикосновениях сразу даёт тебе понять, что я не просто нежничаю, а уже дико хочу тебя?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Насколько тебе нравится, когда тебя целуют в плечи, ключицы и грудь в самом начале?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Насколько тебе нравится, когда тебя целуют в плечи, ключицы и грудь в самом начале?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что заводит тебя быстрее: смелое откровенное сообщение с текстом или интригующее полуобнажённое фото?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что заводит тебя быстрее: смелое откровенное сообщение с текстом или интригующее полуобнажённое фото?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Как ты относишься к тому, чтобы пробовать новые позы и менять углы во время одного захода, а не оставаться в одной позе до конца?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Как ты относишься к тому, чтобы пробовать новые позы и менять углы во время одного захода, а не оставаться в одной позе до конца?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что в поведении партнёра сразу после секса делает момент особенно интимным и тёплым?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что в поведении партнёра сразу после секса делает момент особенно интимным и тёплым?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какая твоя самая сильная эрогенная зона, о которой важно не забывать даже в быстром сексе?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какая твоя самая сильная эрогенная зона, о которой важно не забывать даже в быстром сексе?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Нравится ли тебе, когда в постели тебя слегка дразнят и заставляют просить о продолжении?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Нравится ли тебе, когда в постели тебя слегка дразнят и заставляют просить о продолжении?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что тебя заводит сильнее: мягкие поцелуи вдоль позвоночника или когда руками прижимают к себе сзади?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что тебя заводит сильнее: мягкие поцелуи вдоль позвоночника или когда руками прижимают к себе сзади?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Опиши момент, когда от одного моего поцелуя по всему телу пробежала горячая волна.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Опиши момент, когда от одного моего поцелуя по всему телу пробежала горячая волна.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Как ты относишься к тому, чтобы засыпать голыми в обнимку сразу после близости?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Как ты относишься к тому, чтобы засыпать голыми в обнимку сразу после близости?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что в нашем первом сексе при новой встрече будет для тебя самым волнующим?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что в нашем первом сексе при новой встрече будет для тебя самым волнующим?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Нравится ли тебе, когда во время близости партнёр описывает вслух, насколько сильно ему хорошо прямо сейчас?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Нравится ли тебе, когда во время близости партнёр описывает вслух, насколько сильно ему хорошо прямо сейчас?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какая твоя фантазия про нас звучит не слишком жёстко, но невероятно чувственно и кинематографично?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какая твоя фантазия про нас звучит не слишком жёстко, но невероятно чувственно и кинематографично?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что тебя быстрее включает: зрительный контакт, запах тела или прикосновение тёплых губ к шее?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что тебя быстрее включает: зрительный контакт, запах тела или прикосновение тёплых губ к шее?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Если бы мы играли в «нельзя дотрагиваться руками» первые 10 минут — только губами и дыханием — насколько быстро ты бы сдался?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Если бы мы играли в «нельзя дотрагиваться руками» первые 10 минут — только губами и дыханием — насколько быстро ты бы сдался?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Нравится ли тебе, когда во время поцелуя пальцы путаются в волосах и слегка тянут голову на себя?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Нравится ли тебе, когда во время поцелуя пальцы путаются в волосах и слегка тянут голову на себя?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что для тебя самое красивое в теле партнёра, когда свет приглушён и виден только силуэт?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что для тебя самое красивое в теле партнёра, когда свет приглушён и виден только силуэт?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Как ты относишься к танцу или стриптизу вдвоём без лишней серьёзности — просто ради флирта и возбуждения?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Как ты относишься к танцу или стриптизу вдвоём без лишней серьёзности — просто ради флирта и возбуждения?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что тебя заводит больше: медленные глубокие движения или паузы, когда партнёр замирает внутри на несколько секунд?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что тебя заводит больше: медленные глубокие движения или паузы, когда партнёр замирает внутри на несколько секунд?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какой мой комплимент о твоей сексуальности заставил бы тебя улыбнуться и сразу возбудиться?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какой мой комплимент о твоей сексуальности заставил бы тебя улыбнуться и сразу возбудиться?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Нравится ли тебе, когда одежда слетает по пути от коридора до кровати, или лучше раздеться спокойно и красиво?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Нравится ли тебе, когда одежда слетает по пути от коридора до кровати, или лучше раздеться спокойно и красиво?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что в наших голосовых сообщениях на ночь будит в тебе больше желания — тембр голоса, дыхание или сами слова?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что в наших голосовых сообщениях на ночь будит в тебе больше желания — тембр голоса, дыхание или сами слова?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Как ты относишься к сексу без всякого плана: когда просто лежите рядом, начинаете гладить друг друга, и через минуту уже не остановиться?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Как ты относишься к сексу без всякого плана: когда просто лежите рядом, начинаете гладить друг друга, и через минуту уже не остановиться?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что тебе нравится делать со мной сразу после первого оргазма, пока оба ещё тяжело дышат?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что тебе нравится делать со мной сразу после первого оргазма, пока оба ещё тяжело дышат?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какой самый приятный сюрприз в постели от меня мог бы удивить тебя и попасть в точку?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какой самый приятный сюрприз в постели от меня мог бы удивить тебя и попасть в точку?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Нравится ли тебе чувствовать, как быстро бьётся сердце партнёра прямо под твоей ладонью во время близости?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Нравится ли тебе чувствовать, как быстро бьётся сердце партнёра прямо под твоей ладонью во время близости?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что в моей манере целовать тебя заводит сильнее всего — напор, нежность или смена темпа?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что в моей манере целовать тебя заводит сильнее всего — напор, нежность или смена темпа?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Если бы мы сейчас встретились на пару часов посреди дня, что бы ты выбрал: сходить в кафе или сразу закрыться в комнате?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Если бы мы сейчас встретились на пару часов посреди дня, что бы ты выбрал: сходить в кафе или сразу закрыться в комнате?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Как ты относишься к смелым играм на раздевание вдвоём на расстоянии по видеосвязи?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Как ты относишься к смелым играм на раздевание вдвоём на расстоянии по видеосвязи?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что тебя возбуждает больше: вид красивого белья, которое скоро снимут, или то, как оно сидит прямо во время ласк?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что тебя возбуждает больше: вид красивого белья, которое скоро снимут, или то, как оно сидит прямо во время ласк?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какое воспоминание о нашем телесном контакте всплывает в голове чаще других, когда мы давно не виделись?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какое воспоминание о нашем телесном контакте всплывает в голове чаще других, когда мы давно не виделись?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Нравится ли тебе, когда тебя гладят и целуют по всему телу перед тем, как перейти к главной части?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Нравится ли тебе, когда тебя гладят и целуют по всему телу перед тем, как перейти к главной части?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что для тебя делает секс по-настоящему запоминающимся, а не просто обычной разрядкой?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что для тебя делает секс по-настоящему запоминающимся, а не просто обычной разрядкой?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какой звук или слово с моей стороны сразу даёт тебе зелёный свет: «да, делай именно так»?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какой звук или слово с моей стороны сразу даёт тебе зелёный свет: «да, делай именно так»?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Как ты относишься к тому, чтобы заранее обговорить по переписке, что именно сделаем друг с другом при встрече?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Как ты относишься к тому, чтобы заранее обговорить по переписке, что именно сделаем друг с другом при встрече?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что в моих прикосновениях к твоим губам, груди или бёдрам заставляет тебя выгибаться навстречу?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что в моих прикосновениях к твоим губам, груди или бёдрам заставляет тебя выгибаться навстречу?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Нравится ли тебе спонтанный секс ранним утром, когда ещё никто не проснулся до конца, а тела уже тянутся друг к другу?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Нравится ли тебе спонтанный секс ранним утром, когда ещё никто не проснулся до конца, а тела уже тянутся друг к другу?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что бы ты почувствовал, если бы я прислал тебе длинное чувственное описание того, как хочу тебя прямо сейчас?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что бы ты почувствовал, если бы я прислал тебе длинное чувственное описание того, как хочу тебя прямо сейчас?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какая деталь в моём образе (парфюм, украшения, одежда, взгляд) делает меня для тебя максимально желанным?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какая деталь в моём образе (парфюм, украшения, одежда, взгляд) делает меня для тебя максимально желанным?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что для тебя сильнее всего усиливает страсть: долгое ожидание, ревность, искреннее восхищение или полная свобода в словах?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что для тебя сильнее всего усиливает страсть: долгое ожидание, ревность, искреннее восхищение или полная свобода в словах?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Нравится ли тебе, когда партнёр оставляет лёгкие следы от поцелуев на шее или ключицах, или предпочитаешь без следов?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Нравится ли тебе, когда партнёр оставляет лёгкие следы от поцелуев на шее или ключицах, или предпочитаешь без следов?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какой момент близости кажется тебе самым нежным, даже если сам секс был очень страстным?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какой момент близости кажется тебе самым нежным, даже если сам секс был очень страстным?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что тебя больше привлекает в прелюдии: когда тебя раздевают взглядом и словами или когда сразу переходят к рукам и губам?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что тебя больше привлекает в прелюдии: когда тебя раздевают взглядом и словами или когда сразу переходят к рукам и губам?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Как ты реагируешь, когда в обычной переписке я внезапно перехожу на откровенный флирт?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Как ты реагируешь, когда в обычной переписке я внезапно перехожу на откровенный флирт?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Нравится ли тебе пробовать разный темп — от почти незаметных касаний до полной отдачи за пару минут?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Нравится ли тебе пробовать разный темп — от почти незаметных касаний до полной отдачи за пару минут?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что в том, как я смотрю на тебя без одежды, заставляет тебя чувствовать себя самым желанным человеком?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что в том, как я смотрю на тебя без одежды, заставляет тебя чувствовать себя самым желанным человеком?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какая точка между шеей и бедром на твоём теле самая недооценённая, но от ласк там сразу бегут мурашки?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какая точка между шеей и бедром на твоём теле самая недооценённая, но от ласк там сразу бегут мурашки?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что тебе нравится в нашем сексе больше всего прямо сейчас — и что хочется делать ещё чаще, когда будем рядом?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что тебе нравится в нашем сексе больше всего прямо сейчас — и что хочется делать ещё чаще, когда будем рядом?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Если бы мы прямо сейчас могли обменяться тремя желаниями на следующую совместную ночь, каким бы было твоё первое?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Если бы мы прямо сейчас могли обменяться тремя желаниями на следующую совместную ночь, каким бы было твоё первое?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Как ты относишься к тому, чтобы включать красивую музыку для секса, чтобы двигаться в её ритме?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Как ты относишься к тому, чтобы включать красивую музыку для секса, чтобы двигаться в её ритме?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что в поведении партнёра в постели вызывает у тебя самое сильное доверие и желание отпустить все тормоза?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что в поведении партнёра в постели вызывает у тебя самое сильное доверие и желание отпустить все тормоза?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Нравится ли тебе, когда тебя притягивают за талию или бёдра максимально близко, чтобы не оставалось ни миллиметра воздуха?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Нравится ли тебе, когда тебя притягивают за талию или бёдра максимально близко, чтобы не оставалось ни миллиметра воздуха?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какой наш прошлый поцелуй или объятие хочется повторить с теми же ощущениями, только без спешки?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какой наш прошлый поцелуй или объятие хочется повторить с теми же ощущениями, только без спешки?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что для тебя самое приятное в утреннем душе вдвоём — когда вода смывает следы прошлой ночи, а руки снова тянутся друг к другу?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что для тебя самое приятное в утреннем душе вдвоём — когда вода смывает следы прошлой ночи, а руки снова тянутся друг к другу?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Если бы можно было описать нашу химию в постели тремя словами, какие три слова ты бы выбрал?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Если бы можно было описать нашу химию в постели тремя словами, какие три слова ты бы выбрал?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что тебя сильнее всего сближает со мной во время откровенных разговоров на расстоянии?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что тебя сильнее всего сближает со мной во время откровенных разговоров на расстоянии?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какая ласка в финале — когда оба уже на пике — приносит тебе самый яркий и красивый оргазм?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какая ласка в финале — когда оба уже на пике — приносит тебе самый яркий и красивый оргазм?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какое откровенное признание о твоих желаниях ты давно держишь в голове и хочешь наконец сказать мне прямо сейчас?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какое откровенное признание о твоих желаниях ты давно держишь в голове и хочешь наконец сказать мне прямо сейчас?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Как ты относишься к долгим поцелуям в шею, плечи и грудь, когда руки уже скользят под бельё?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Как ты относишься к долгим поцелуям в шею, плечи и грудь, когда руки уже скользят под бельё?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что в моих губах или языке во время поцелуя делает тебя максимально податливым и заведённым?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что в моих губах или языке во время поцелуя делает тебя максимально податливым и заведённым?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Нравится ли тебе, когда во время близости партнёр шепчет, как сильно соскучился по твоему телу?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Нравится ли тебе, когда во время близости партнёр шепчет, как сильно соскучился по твоему телу?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какой самый смелый наряд или комплект белья ты хотел бы увидеть в нашей следующей встрече?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какой самый смелый наряд или комплект белья ты хотел бы увидеть в нашей следующей встрече?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что тебя заводит сильнее в самом начале ночи: медленный раздевающий взгляд или тёплые руки под одеждой?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что тебя заводит сильнее в самом начале ночи: медленный раздевающий взгляд или тёплые руки под одеждой?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Если бы я попросил тебя описать наш идеальный секс одним коротким сценарием на 15 минут, как бы он выглядел?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Если бы я попросил тебя описать наш идеальный секс одним коротким сценарием на 15 минут, как бы он выглядел?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Нравится ли тебе, когда в постели мы чередуем нежные ласки по всему телу с внезапным напором?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Нравится ли тебе, когда в постели мы чередуем нежные ласки по всему телу с внезапным напором?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какой комплимент от меня о том, как ты двигаешься или целуешься, действует на тебя сильнее всего?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какой комплимент от меня о том, как ты двигаешься или целуешься, действует на тебя сильнее всего?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что в моём дыхании у тебя на ухе или шее вызывает мгновенную дрожь по коже?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что в моём дыхании у тебя на ухе или шее вызывает мгновенную дрожь по коже?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Нравится ли тебе, когда после долгой разлуки первый секс получается слегка сумбурным, горячим и без лишних церемоний?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Нравится ли тебе, когда после долгой разлуки первый секс получается слегка сумбурным, горячим и без лишних церемоний?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Как ты относишься к тому, чтобы дразнить друг друга лёгкими касаниями в обычной одежде, пока вокруг никого нет?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Как ты относишься к тому, чтобы дразнить друг друга лёгкими касаниями в обычной одежде, пока вокруг никого нет?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что тебя возбуждает больше: ощущение тёплой кожи под ладонями или взгляд партнёра, который буквально раздевает тебя?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что тебя возбуждает больше: ощущение тёплой кожи под ладонями или взгляд партнёра, который буквально раздевает тебя?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Нравится ли тебе, когда во время прелюдии руки крепко держат тебя за талию и прижимают к стене или к кровати?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Нравится ли тебе, когда во время прелюдии руки крепко держат тебя за талию и прижимают к стене или к кровати?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какой наш разговор по видеосвязи поздней ночью заводил тебя сильнее, чем ты тогда признался?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какой наш разговор по видеосвязи поздней ночью заводил тебя сильнее, чем ты тогда признался?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что ты чувствуешь, когда понимаешь по моему голосу, что я прямо сейчас очень тебя хочу?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что ты чувствуешь, когда понимаешь по моему голосу, что я прямо сейчас очень тебя хочу?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Нравится ли тебе, когда в постели оба двигаются максимально близко, почти не отрывая губ друг от друга?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Нравится ли тебе, когда в постели оба двигаются максимально близко, почти не отрывая губ друг от друга?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какое прикосновение к пояснице, животу или бёдрам действует на тебя как мгновенный переключатель в режим страсти?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какое прикосновение к пояснице, животу или бёдрам действует на тебя как мгновенный переключатель в режим страсти?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что для тебя важнее в прелюдии перед сексом: не торопиться и растянуть ожидание или побыстрее перейти к близости?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что для тебя важнее в прелюдии перед сексом: не торопиться и растянуть ожидание или побыстрее перейти к близости?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Нравится ли тебе получать от меня внезапные голосовые шёпотом посреди дня, от которых сразу сбивается ритм?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Нравится ли тебе получать от меня внезапные голосовые шёпотом посреди дня, от которых сразу сбивается ритм?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какой запах на коже партнёра — чистый после душа или тёплый от возбуждения — заводит тебя сильнее?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какой запах на коже партнёра — чистый после душа или тёплый от возбуждения — заводит тебя сильнее?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что в твоих собственных ощущениях во время поцелуев и объятий меняется, когда мы долго не виделись?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что в твоих собственных ощущениях во время поцелуев и объятий меняется, когда мы долго не виделись?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Нравится ли тебе, когда партнёр начинает целовать тебя снизу вверх — от щиколоток и бёдер к животу и губам?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Нравится ли тебе, когда партнёр начинает целовать тебя снизу вверх — от щиколоток и бёдер к животу и губам?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какую маленькую игру или правило на вечер вдвоём (например, «нельзя целоваться первыми 5 минут») ты хотел бы попробовать?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какую маленькую игру или правило на вечер вдвоём (например, «нельзя целоваться первыми 5 минут») ты хотел бы попробовать?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Что тебе нравится в нашем флирте на расстоянии больше всего — намёки, прямые желания или воспоминания о прошлых ночах?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Что тебе нравится в нашем флирте на расстоянии больше всего — намёки, прямые желания или воспоминания о прошлых ночах?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Какой момент близости заставляет тебя забыть обо всём вокруг и чувствовать только наши тела?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Какой момент близости заставляет тебя забыть обо всём вокруг и чувствовать только наши тела?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'MEDIUM', 'Если бы прямо сейчас мы легли рядом без одежды и у нас был целый час без спешки, чем бы мы занялись?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'MEDIUM' AND question_text = 'Если бы прямо сейчас мы легли рядом без одежды и у нас был целый час без спешки, чем бы мы занялись?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Секс в полумраке под медленную музыку, где всё внимание только на ритме и дыхании', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Секс в полумраке под медленную музыку, где всё внимание только на ритме и дыхании'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Принять вместе горячий душ и устроить долгие оральные ласки прямо под водой', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Принять вместе горячий душ и устроить долгие оральные ласки прямо под водой'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать секс с повязкой на глазах, чтобы обострить каждое прикосновение и звук', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать секс с повязкой на глазах, чтобы обострить каждое прикосновение и звук'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Устроить эротический массаж, который медленно и дразняще переходит в секс без спешки', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Устроить эротический массаж, который медленно и дразняще переходит в секс без спешки'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Весь вечер флиртовать в людном месте, а потом сорвать одежду сразу за порогом дома', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Весь вечер флиртовать в людном месте, а потом сорвать одежду сразу за порогом дома'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать взаимную мастурбацию по видеосвязи на расстоянии в одном ритме до одновременного финала', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать взаимную мастурбацию по видеосвязи на расстоянии в одном ритме до одновременного финала'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Оставить на теле партнёра несколько заметных следов — засосов на шее, груди или бёдрах', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Оставить на теле партнёра несколько заметных следов — засосов на шее, груди или бёдрах'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Секс перед большим зеркалом, чтобы видеть, как двигаются тела и меняются выражения лиц', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Секс перед большим зеркалом, чтобы видеть, как двигаются тела и меняются выражения лиц'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Целую ночь чередовать долгую прелюдию с перерывами и внезапными горячими заходами', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Целую ночь чередовать долгую прелюдию с перерывами и внезапными горячими заходами'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать лёгкое связывание рук ремнём, галстуком или шёлковой лентой', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать лёгкое связывание рук ремнём, галстуком или шёлковой лентой'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Девушка весь вечер без трусиков под платьем или юбкой, а парень знает об этом с самого начала', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Девушка весь вечер без трусиков под платьем или юбкой, а парень знает об этом с самого начала'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Секс на кухонном столе или на краю дивана сразу после ужина, не доходя до спальни', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Секс на кухонном столе или на краю дивана сразу после ужина, не доходя до спальни'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Использовать кубик льда, тёплое масло или перо, чтобы дразнить соски, шею и внутреннюю сторону бёдер', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Использовать кубик льда, тёплое масло или перо, чтобы дразнить соски, шею и внутреннюю сторону бёдер'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Устроить соревнование на выдержку: дразнить партнёра руками и ртом, не давая кончить 15 минут', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Устроить соревнование на выдержку: дразнить партнёра руками и ртом, не давая кончить 15 минут'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Снять длинное приватное видео только для партнёра, где ты ласкаешь себя и шепчешь его имя', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Снять длинное приватное видео только для партнёра, где ты ласкаешь себя и шепчешь его имя'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Утренний сонный секс сзади в позе ложки, не вставая из-под одеяла', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Утренний сонный секс сзади в позе ложки, не вставая из-под одеяла'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Провести вечер, где один из партнёров полностью командует, а второй беспрекословно выполняет желания', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Провести вечер, где один из партнёров полностью командует, а второй беспрекословно выполняет желания'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Добавить в секс вибратор или игрушку, чтобы усилить оргазм во время проникновения', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Добавить в секс вибратор или игрушку, чтобы усилить оргазм во время проникновения'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Секс на балконе номера в отеле или у панорамного окна ночью с выключенным светом', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Секс на балконе номера в отеле или у панорамного окна ночью с выключенным светом'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Быстрый спонтанный секс среди дня, когда есть ровно 10 минут и максимум адреналина', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Быстрый спонтанный секс среди дня, когда есть ровно 10 минут и максимум адреналина'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Устроить секс в тишине отеля или когда за стеной кто-то есть — сдерживать стоны и зажимать рот рукой', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Устроить секс в тишине отеля или когда за стеной кто-то есть — сдерживать стоны и зажимать рот рукой'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать медленный тантрический секс почти без движений, глядя прямо в глаза друг другу', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать медленный тантрический секс почти без движений, глядя прямо в глаза друг другу'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Сделать эротические фото в кружевном или полупрозрачном белье прямо перед зеркалом и скинуть днём', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Сделать эротические фото в кружевном или полупрозрачном белье прямо перед зеркалом и скинуть днём'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать секс с тёплым массажным маслом на всём теле, чтобы кожа блестела и скользила', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать секс с тёплым массажным маслом на всём теле, чтобы кожа блестела и скользила'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Устроить вечер, когда один из партнёров полностью пассивен 20 минут, а второй делает всё, что хочет', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Устроить вечер, когда один из партнёров полностью пассивен 20 минут, а второй делает всё, что хочет'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Целовать и посасывать внутреннюю сторону бёдер, специально не касаясь интимных мест первые 10 минут', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Целовать и посасывать внутреннюю сторону бёдер, специально не касаясь интимных мест первые 10 минут'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Секс в необычном месте квартиры — на стиральной машинке, на полу на ковре или у подоконника', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Секс в необычном месте квартиры — на стиральной машинке, на полу на ковре или у подоконника'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать игру в «можно трогать только ниже пояса» или наоборот «только выше пояса» 15 минут', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать игру в «можно трогать только ниже пояса» или наоборот «только выше пояса» 15 минут'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Снять красивое чёрно-белое видео вдвоём в полумраке, чтобы в кадре были только силуэты и руки', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Снять красивое чёрно-белое видео вдвоём в полумраке, чтобы в кадре были только силуэты и руки'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Устроить долгий петтинг через кружевное или тонкое хлопковое бельё, пока оно не станет мокрым', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Устроить долгий петтинг через кружевное или тонкое хлопковое бельё, пока оно не станет мокрым'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать чередовать нежные поцелуи в губы с резкими толчками в миссионерской позе', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать чередовать нежные поцелуи в губы с резкими толчками в миссионерской позе'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Использовать мягкую плётку или ладонь для лёгких игривых шлепков по попе и бёдрам', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Использовать мягкую плётку или ладонь для лёгких игривых шлепков по попе и бёдрам'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Отправить партнёру голосовое прямо во время мастурбации на расстоянии, описывая каждое движение', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Отправить партнёру голосовое прямо во время мастурбации на расстоянии, описывая каждое движение'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Надеть под пальто или тренч только красивое бельё и чулки и приехать в таком виде в гости', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Надеть под пальто или тренч только красивое бельё и чулки и приехать в таком виде в гости'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Секс на диване в гостиной под включённый фильм, который никто в итоге не смотрит', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Секс на диване в гостиной под включённый фильм, который никто в итоге не смотрит'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать позу наездницы максимально медленно, двигая бёдрами по кругу и упираясь руками в грудь', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать позу наездницы максимально медленно, двигая бёдрами по кругу и упираясь руками в грудь'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Ласкать партнёра языком по всему телу сверху вниз, оставляя влажные дорожки слюны', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Ласкать партнёра языком по всему телу сверху вниз, оставляя влажные дорожки слюны'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Устроить игру с таймером: каждые 3 минуты менять позу по звонку будильника', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Устроить игру с таймером: каждые 3 минуты менять позу по звонку будильника'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Секс сразу после тренировки или жаркого лета, когда тела слегка влажные и разгорячённые', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Секс сразу после тренировки или жаркого лета, когда тела слегка влажные и разгорячённые'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать лёгкое прикусывание шеи, плеч, мочек ушей и ягодиц прямо перед самым оргазмом', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать лёгкое прикусывание шеи, плеч, мочек ушей и ягодиц прямо перед самым оргазмом'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Сделать друг другу серию поцелуев через тонкую простыню или шёлк, чтобы усилить ожидание', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Сделать друг другу серию поцелуев через тонкую простыню или шёлк, чтобы усилить ожидание'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Устроить длинный вечерний секстинг с пошаговыми инструкциями: «сними это, потрогай здесь, запиши звук»', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Устроить длинный вечерний секстинг с пошаговыми инструкциями: «сними это, потрогай здесь, запиши звук»'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать секс в позе «ножницы» или сбоку лицом к лицу, переплетая ноги', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать секс в позе «ножницы» или сбоку лицом к лицу, переплетая ноги'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Оставить руки партнёра прижатыми над головой к подушке на протяжении всего секса в миссионерской', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Оставить руки партнёра прижатыми над головой к подушке на протяжении всего секса в миссионерской'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Включить громкий басовый плейлист и двигаться в постели чётко в такт музыке', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Включить громкий басовый плейлист и двигаться в постели чётко в такт музыке'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать прелюдию исключительно ртом и руками на диване, прежде чем перебраться в кровать', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать прелюдию исключительно ртом и руками на диване, прежде чем перебраться в кровать'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Подразнить партнёра лёгким вибромассажёром или кольцом для эрекции', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Подразнить партнёра лёгким вибромассажёром или кольцом для эрекции'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Устроить секс в чужом городе в новом съёмном номере в первые же полчаса после заселения', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Устроить секс в чужом городе в новом съёмном номере в первые же полчаса после заселения'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать лёгкие шёлковые наручники или повязку на руки, которые можно легко снять в любой момент', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать лёгкие шёлковые наручники или повязку на руки, которые можно легко снять в любой момент'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Раздевать партнёра очень медленно, целуя каждый открытый сантиметр кожи по очереди', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Раздевать партнёра очень медленно, целуя каждый открытый сантиметр кожи по очереди'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Секс с зажжёнными ароматическими свечами вокруг кровати и большим количеством комплиментов вслух', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Секс с зажжёнными ароматическими свечами вокруг кровати и большим количеством комплиментов вслух'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Провести утро выходного дня с двумя заходами секса подряд с перерывом на 15 минут в обнимку', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Провести утро выходного дня с двумя заходами секса подряд с перерывом на 15 минут в обнимку'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать позу, где партнёр сидит на краю кресла или кровати, а второй садится сверху лицом к лицу', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать позу, где партнёр сидит на краю кресла или кровати, а второй садится сверху лицом к лицу'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Начать ласки под тёплым пледом, пока рядом кто-то звонит по обычной связи или ничего не подозревает', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Начать ласки под тёплым пледом, пока рядом кто-то звонит по обычной связи или ничего не подозревает'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Сделать партнёру неожиданный чувственный подарок — танец в полумраке с постепенным раздеванием', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Сделать партнёру неожиданный чувственный подарок — танец в полумраке с постепенным раздеванием'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать эротические игры с кубиками или карточками заданий на поцелуи и прикосновения', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать эротические игры с кубиками или карточками заданий на поцелуи и прикосновения'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Устроить вечер «без рук»: ласкать партнёра до сильного возбуждения только губами, языком и дыханием', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Устроить вечер «без рук»: ласкать партнёра до сильного возбуждения только губами, языком и дыханием'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Секс на прохладной кожаной или шёлковой поверхности ради контраста с горячим телом', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Секс на прохладной кожаной или шёлковой поверхности ради контраста с горячим телом'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Довести партнёра до оргазма исключительно руками (фингеринг или дрочка), целуя в губы в этот момент', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Довести партнёра до оргазма исключительно руками (фингеринг или дрочка), целуя в губы в этот момент'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать позу сбоку «ложка» с глубоким проникновением и рукой на шее или груди партнёра', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать позу сбоку «ложка» с глубоким проникновением и рукой на шее или груди партнёра'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Устроить созвон по видео перед сном только в нижнем белье и довести друг друга словами и взглядом', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Устроить созвон по видео перед сном только в нижнем белье и довести друг друга словами и взглядом'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать использовать ароматный съедобный лубрикант или взбитые сливки во время оральных ласк', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать использовать ароматный съедобный лубрикант или взбитые сливки во время оральных ласк'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать секс при свете только одной ночной лампы с тенями на стене', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать секс при свете только одной ночной лампы с тенями на стене'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Весь вечер говорить партнёру на ухо короткие откровенные фразы о том, что хочется сделать с ним ночью', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Весь вечер говорить партнёру на ухо короткие откровенные фразы о том, что хочется сделать с ним ночью'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать позу «мостик» или с подушкой под тазом для более глубокого контакта', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать позу «мостик» или с подушкой под тазом для более глубокого контакта'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Секс после пары бокалов вина или шампанского, когда все зажимы уходят сами собой', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Секс после пары бокалов вина или шампанского, когда все зажимы уходят сами собой'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать дразнить клитор или головку члена самым кончиком языка на минимальной скорости', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать дразнить клитор или головку члена самым кончиком языка на минимальной скорости'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Устроить свидание с дресс-кодом: один в строгой рубашке/пиджаке, второй в кружевном белье и чулках', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Устроить свидание с дресс-кодом: один в строгой рубашке/пиджаке, второй в кружевном белье и чулках'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Секс в полной тишине, где слышно только сбившееся дыхание и скольжение тел', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Секс в полной тишине, где слышно только сбившееся дыхание и скольжение тел'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать раздельный старт: сначала 15 минут полностью посвятить удовольствию одного, потом второго', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать раздельный старт: сначала 15 минут полностью посвятить удовольствию одного, потом второго'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Прижать партнёра спиной к стене в прихожей и начать срывать одежду ещё до спальни', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Прижать партнёра спиной к стене в прихожей и начать срывать одежду ещё до спальни'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Секс на огромной куче подушек на полу посреди комнаты', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Секс на огромной куче подушек на полу посреди комнаты'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать мягко контролировать дыхание и ритм партнёра, положив ладонь на грудь или живот', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать мягко контролировать дыхание и ритм партнёра, положив ладонь на грудь или живот'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Устроить «горячий челлендж» на расстоянии: прислать 3 всё более откровенных фото за один час', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Устроить «горячий челлендж» на расстоянии: прислать 3 всё более откровенных фото за один час'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать в миссионерской позе положить обе ноги партнёра себе на плечи для максимальной глубины', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать в миссионерской позе положить обе ноги партнёра себе на плечи для максимальной глубины'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Сделать долгий массаж ягодиц и внутренней поверхности бёдер, плавно переходящий к ласкам половых губ/мошонки', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Сделать долгий массаж ягодиц и внутренней поверхности бёдер, плавно переходящий к ласкам половых губ/мошонки'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать секс в новом ракурсе — например, лёжа на самом краю кровати с опорой ногами в пол', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать секс в новом ракурсе — например, лёжа на самом краю кровати с опорой ногами в пол'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Заранее договориться, что сегодня на секс нет никаких ограничений по времени — хоть два часа с перерывами', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Заранее договориться, что сегодня на секс нет никаких ограничений по времени — хоть два часа с перерывами'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать во время поцелуев слегка потягивать партнёра за волосы у затылка', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать во время поцелуев слегка потягивать партнёра за волосы у затылка'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Устроить флирт-квест по квартире: оставлять записки с откровенными заданиями в разных комнатах', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Устроить флирт-квест по квартире: оставлять записки с откровенными заданиями в разных комнатах'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать одновременно ласкать грудь и целовать шею, задавая медленный вязкий темп бёдрами', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать одновременно ласкать грудь и целовать шею, задавая медленный вязкий темп бёдрами'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Провести целый час вдвоём в тёплой воде, пробуя разные углы и ласки руками', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Провести целый час вдвоём в тёплой воде, пробуя разные углы и ласки руками'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать после долгой разлуки устроить первый секс не спеша, заново изучая тело руками', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать после долгой разлуки устроить первый секс не спеша, заново изучая тело руками'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Секс в джакузи отеля с пузырьками и горячим паром', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Секс в джакузи отеля с пузырьками и горячим паром'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать использовать перышко или шёлковый платок по всему голому телу с завязанными глазами', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать использовать перышко или шёлковый платок по всему голому телу с завязанными глазами'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Устроить вечер, когда оба без одежды готовят ужин или смотрят фильм, пока напряжение не взорвётся', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Устроить вечер, когда оба без одежды готовят ужин или смотрят фильм, пока напряжение не взорвётся'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать одновременный оргазм с акцентом на стимуляцию клитора пальцами во время секса', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать одновременный оргазм с акцентом на стимуляцию клитора пальцами во время секса'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать завести партнёра исключительно голосовыми сообщениями в течение вечера без единого фото', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать завести партнёра исключительно голосовыми сообщениями в течение вечера без единого фото'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Сделать партнёру сюрприз в душе: зайти тихо сзади, обнять и начать целовать мокрую спину и шею', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Сделать партнёру сюрприз в душе: зайти тихо сзади, обнять и начать целовать мокрую спину и шею'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать секс на рассвете, когда в комнату уже попадает первый утренний свет', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать секс на рассвете, когда в комнату уже попадает первый утренний свет'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать сменить привычную роль: кто обычно пассивный — берёт полный контроль на всю ночь', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать сменить привычную роль: кто обычно пассивный — берёт полный контроль на всю ночь'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Устроить вечер с красивым комплектом чулок на поясе и туфлями на каблуке прямо в постели', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Устроить вечер с красивым комплектом чулок на поясе и туфлями на каблуке прямо в постели'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать дразнить партнёра через одежду в такси или поезде по пути домой', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать дразнить партнёра через одежду в такси или поезде по пути домой'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать прелюдию с поцелуями каждого пальца, ладони, запястья, постепенно поднимаясь к телу', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать прелюдию с поцелуями каждого пальца, ладони, запястья, постепенно поднимаясь к телу'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Устроить секс в гамаке или большом кресле-кровати на веранде ночью', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Устроить секс в гамаке или большом кресле-кровати на веранде ночью'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать во время близости шептать конкретные комплименты о вкусе и тепле кожи партнёра', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать во время близости шептать конкретные комплименты о вкусе и тепле кожи партнёра'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Провести ночной видеозвонок с бокалом вина и откровенной игрой в «правда или действие» на раздевание', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Провести ночной видеозвонок с бокалом вина и откровенной игрой в «правда или действие» на раздевание'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать после финала не вставать 20 минут, а остаться тесно прижатыми и перейти ко второму заходу', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать после финала не вставать 20 минут, а остаться тесно прижатыми и перейти ко второму заходу'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Устроить вечер с шёлковым халатом на голое тело, который развязывается буквально одним движением', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Устроить вечер с шёлковым халатом на голое тело, который развязывается буквально одним движением'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'MEDIUM', 'Попробовать целоваться в горячей сауне или бане, а потом резко остыть под прохладным душем и снова в кровать', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'MEDIUM' AND question_text = 'Попробовать целоваться в горячей сауне или бане, а потом резко остыть под прохладным душем и снова в кровать'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Какое бельё (или его отсутствие) на партнёре заводит тебя сильнее всего с одного взгляда?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Какое бельё (или его отсутствие) на партнёре заводит тебя сильнее всего с одного взгляда?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Опиши самое горячее место на моём теле, которое тебе хочется целовать дольше остальных.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Опиши самое горячее место на моём теле, которое тебе хочется целовать дольше остальных.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Что быстрее всего заводит тебя в переписке: смелые фото, голосовые шёпотом или прямое описание желаний?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Что быстрее всего заводит тебя в переписке: смелые фото, голосовые шёпотом или прямое описание желаний?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Какой наш поцелуй был самым страстным и почти перешёл грань в неподходящем месте?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Какой наш поцелуй был самым страстным и почти перешёл грань в неподходящем месте?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Что ты чувствуешь, когда я внезапно трогаю или сжимаю тебя под одеждой?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Что ты чувствуешь, когда я внезапно трогаю или сжимаю тебя под одеждой?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Какая ласка руками от партнёра гарантированно вызывает у тебя сбившееся дыхание?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Какая ласка руками от партнёра гарантированно вызывает у тебя сбившееся дыхание?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Когда у нас в последний раз был секс — что в нём запомнилось тебе ярче всего?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Когда у нас в последний раз был секс — что в нём запомнилось тебе ярче всего?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Тебе больше нравится брать инициативу в постели или полностью отдаваться партнёру?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Тебе больше нравится брать инициативу в постели или полностью отдаваться партнёру?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Какой самый откровенный комплимент тебе хотелось бы услышать от меня прямо в процессе секса?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Какой самый откровенный комплимент тебе хотелось бы услышать от меня прямо в процессе секса?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Что тебя возбуждает сильнее: долгий медленный темп или быстрый напор с первых минут?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Что тебя возбуждает сильнее: долгий медленный темп или быстрый напор с первых минут?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Бывало ли, что ты возбуждался от обычного разговора со мной посреди дня? Что это был за момент?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Бывало ли, что ты возбуждался от обычного разговора со мной посреди дня? Что это был за момент?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Насколько для тебя важен зрительный контакт во время близости и оргазма?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Насколько для тебя важен зрительный контакт во время близости и оргазма?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Какая твоя эрогенная зона, кроме самых очевидных, реагирует на язык быстрее всего?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Какая твоя эрогенная зона, кроме самых очевидных, реагирует на язык быстрее всего?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Что бы ты выбрал прямо сейчас: 30 минут нежных поцелуев и массажа или 15 минут дикой страсти?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Что бы ты выбрал прямо сейчас: 30 минут нежных поцелуев и массажа или 15 минут дикой страсти?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Какой момент раздевания партнёра заводит тебя больше всего — снятие верха, белья или всё вместе?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Какой момент раздевания партнёра заводит тебя больше всего — снятие верха, белья или всё вместе?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'О чём самом откровенном ты фантазировал перед сном на этой неделе?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'О чём самом откровенном ты фантазировал перед сном на этой неделе?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Нравится ли тебе, когда во время поцелуев тебя прикусывают за губы или шею?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Нравится ли тебе, когда во время поцелуев тебя прикусывают за губы или шею?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Какой звук или вздох от меня в постели сносит тебе крышу быстрее всего?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Какой звук или вздох от меня в постели сносит тебе крышу быстрее всего?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Если бы у нас было свидание в отеле сегодня вечером, с чего бы начались первые 10 минут в номере?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Если бы у нас было свидание в отеле сегодня вечером, с чего бы начались первые 10 минут в номере?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Что тебя заводит больше: когда свет полностью выключен, полумрак от свечи или всё видно?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Что тебя заводит больше: когда свет полностью выключен, полумрак от свечи или всё видно?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Какая поза в сексе даёт тебе самое сильное ощущение близости и контакта тел?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Какая поза в сексе даёт тебе самое сильное ощущение близости и контакта тел?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Есть ли желание, которое ты немного стеснялся предложить вслух, но очень хочешь попробовать со мной?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Есть ли желание, которое ты немного стеснялся предложить вслух, но очень хочешь попробовать со мной?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Что тебе нравится делать с моим телом сразу после того, как всё уже закончилось?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Что тебе нравится делать с моим телом сразу после того, как всё уже закончилось?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Какое моё фото или видео из личной переписки до сих пор заводит тебя мгновенно?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Какое моё фото или видео из личной переписки до сих пор заводит тебя мгновенно?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Что для тебя самое горячее в утреннем сексе, когда оба ещё полусонные под одеялом?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Что для тебя самое горячее в утреннем сексе, когда оба ещё полусонные под одеялом?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'В какой момент обычного разговора со мной у тебя вдруг просыпается острое желание прижать меня к стене?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'В какой момент обычного разговора со мной у тебя вдруг просыпается острое желание прижать меня к стене?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Какая часть моего тела притягивает твои руки первой, как только с нас падает одежда?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Какая часть моего тела притягивает твои руки первой, как только с нас падает одежда?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'О чём ты чаще всего фантазируешь, когда мы давно не виделись и ложишься спать один?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'О чём ты чаще всего фантазируешь, когда мы давно не виделись и ложишься спать один?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Какой темп ласк в самом начале прелюдии сводит тебя с ума быстрее всего?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Какой темп ласк в самом начале прелюдии сводит тебя с ума быстрее всего?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Что тебя больше заводит: когда я беру инициативу жёстко и уверенно или когда медленно довожу тебя дразнящими движениями?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Что тебя больше заводит: когда я беру инициативу жёстко и уверенно или когда медленно довожу тебя дразнящими движениями?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Есть ли у тебя любимый способ раздевать меня — неспешно или срывая всё в порыве страсти?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Есть ли у тебя любимый способ раздевать меня — неспешно или срывая всё в порыве страсти?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Какое прикосновение в районе бедёр, живота или поясницы заставляет тебя выгибаться?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Какое прикосновение в районе бедёр, живота или поясницы заставляет тебя выгибаться?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'О какой позе или сценарии близости ты думаешь чаще, чем признаёшься вслух?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'О какой позе или сценарии близости ты думаешь чаще, чем признаёшься вслух?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Что во время прелюдии даёт тебе понять, что я уже на грани и хочу большего?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Что во время прелюдии даёт тебе понять, что я уже на грани и хочу большего?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Какую роль в постели тебе интереснее примерять: того, кто ведёт и контролирует, или того, кто полностью отдаётся?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Какую роль в постели тебе интереснее примерять: того, кто ведёт и контролирует, или того, кто полностью отдаётся?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Какой мой стон, вздох или звук в близости отключает твою голову мгновенно?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Какой мой стон, вздох или звук в близости отключает твою голову мгновенно?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Если бы у нас было ровно 20 минут до прихода посторонних, как бы ты ими распорядился?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Если бы у нас было ровно 20 минут до прихода посторонних, как бы ты ими распорядился?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Что тебя возбуждает в идее секса в полумраке при свечах или наоборот при включённом свете и зеркале?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Что тебя возбуждает в идее секса в полумраке при свечах или наоборот при включённом свете и зеркале?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Какое бельё или отсутствие белья на мне вызывает у тебя самую сильную реакцию?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Какое бельё или отсутствие белья на мне вызывает у тебя самую сильную реакцию?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Нравится ли тебе, когда я разговариваю с тобой во время ласк и описываю, что хочу сделать дальше?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Нравится ли тебе, когда я разговариваю с тобой во время ласк и описываю, что хочу сделать дальше?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Какой сценарий долгого разогрева в течение всего дня — через сообщения, намёки и лёгкие касания — завёл бы тебя сильнее всего?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Какой сценарий долгого разогрева в течение всего дня — через сообщения, намёки и лёгкие касания — завёл бы тебя сильнее всего?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Где на твоём теле есть скрытая чувствительная зона, которую можно целовать и кусать гораздо чаще?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Где на твоём теле есть скрытая чувствительная зона, которую можно целовать и кусать гораздо чаще?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Что для тебя важнее в страстной ночи: долгий марафон с паузами или мощный быстрый всплеск страсти?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Что для тебя важнее в страстной ночи: долгий марафон с паузами или мощный быстрый всплеск страсти?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Как ты относишься к лёгким укусам, поцелуям с прикусыванием кожи и следам страсти там, где не видно под одеждой?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Как ты относишься к лёгким укусам, поцелуям с прикусыванием кожи и следам страсти там, где не видно под одеждой?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'В какой комнате квартиры, кроме спальни, тебе сильнее всего хотелось бы устроить внезапную близость?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'В какой комнате квартиры, кроме спальни, тебе сильнее всего хотелось бы устроить внезапную близость?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Что тебе нравится слышать от меня в ту секунду, когда руки уже скользят под одежду?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Что тебе нравится слышать от меня в ту секунду, когда руки уже скользят под одежду?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Какое твоё желание в постели кажется тебе немного дерзким, но ты уверен, что со мной оно зайдёт идеально?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Какое твоё желание в постели кажется тебе немного дерзким, но ты уверен, что со мной оно зайдёт идеально?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Когда ты последний раз возбуждался просто от воспоминания о нашей предыдущей ночи или горячем звонке?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Когда ты последний раз возбуждался просто от воспоминания о нашей предыдущей ночи или горячем звонке?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Что заводит тебя больше: мои губы, скользящие по твоей шее и груди, или уверенные руки между бёдер?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Что заводит тебя больше: мои губы, скользящие по твоей шее и груди, или уверенные руки между бёдер?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Какая игра с запретом — например, «нельзя двигаться», «нельзя шуметь» или «нельзя кончать» — будоражит тебя сильнее всего?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Какая игра с запретом — например, «нельзя двигаться», «нельзя шуметь» или «нельзя кончать» — будоражит тебя сильнее всего?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'О какой сцене в душе или в ванной вдвоём ты бы не отказался прямо сегодня?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'О какой сцене в душе или в ванной вдвоём ты бы не отказался прямо сегодня?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Что тебя сильнее всего цепляет в лёгкой ревности или собственнических прикосновениях?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Что тебя сильнее всего цепляет в лёгкой ревности или собственнических прикосновениях?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Как тебе идея, чтобы в один из вечеров один партнёр полностью управлял темпом и повязкой на глазах другого?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Как тебе идея, чтобы в один из вечеров один партнёр полностью управлял темпом и повязкой на глазах другого?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Какая деталь в моём поведении сразу после секса делает момент особенно интимным и горячим?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Какая деталь в моём поведении сразу после секса делает момент особенно интимным и горячим?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Если бы мы сняли приватный ролик или фото только на один просмотр для двоих, что бы там происходило?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Если бы мы сняли приватный ролик или фото только на один просмотр для двоих, что бы там происходило?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Что тебя заводит сильнее в онлайн-флирте: короткое голосовое с тяжёлым дыханием или подробное сообщение о том, как ты меня хочешь?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Что тебя заводит сильнее в онлайн-флирте: короткое голосовое с тяжёлым дыханием или подробное сообщение о том, как ты меня хочешь?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Есть ли время, когда твоё желание становится почти невыносимым — ночью, утром или посреди дня?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Есть ли время, когда твоё желание становится почти невыносимым — ночью, утром или посреди дня?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Какой аромат, вкус или напиток в прелюдии ты бы хотел попробовать на коже друг друга?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Какой аромат, вкус или напиток в прелюдии ты бы хотел попробовать на коже друг друга?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Нравится ли тебе, когда я удерживаю твои запястья или направляю твою голову туда, куда мне хочется?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Нравится ли тебе, когда я удерживаю твои запястья или направляю твою голову туда, куда мне хочется?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Что самое откровенное ты когда-либо хотел сделать со мной на заднем сиденье машины или в отеле?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Что самое откровенное ты когда-либо хотел сделать со мной на заднем сиденье машины или в отеле?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Какой комплимент твоему телу в разгар близости заводит тебя так, что хочется двигаться ещё глубже и быстрее?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Какой комплимент твоему телу в разгар близости заводит тебя так, что хочется двигаться ещё глубже и быстрее?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Что тебя в большей степени распаляет: визуальный контакт глаза в глаза во время секса или вид со спины?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Что тебя в большей степени распаляет: визуальный контакт глаза в глаза во время секса или вид со спины?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Если бы ты мог выбрать только одно движение или ласку на следующие 10 минут без перехода к финалу, что бы это было?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Если бы ты мог выбрать только одно движение или ласку на следующие 10 минут без перехода к финалу, что бы это было?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Как ты реагируешь, когда я неожиданно провожу рукой по твоему паху или внутренней стороне бедра в тихий момент?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Как ты реагируешь, когда я неожиданно провожу рукой по твоему паху или внутренней стороне бедра в тихий момент?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Какое условие в нашей интимной игре сделало бы тебя максимально послушным или максимально дерзким?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Какое условие в нашей интимной игре сделало бы тебя максимально послушным или максимально дерзким?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Что ты чувствуешь, когда я дышу тебе прямо в губы, но специально выдерживаю паузу перед поцелуем?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Что ты чувствуешь, когда я дышу тебе прямо в губы, но специально выдерживаю паузу перед поцелуем?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Какая фантазия с элементами лёгкого доминирования кажется тебе одновременно безопасной и жутко возбуждающей?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Какая фантазия с элементами лёгкого доминирования кажется тебе одновременно безопасной и жутко возбуждающей?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Что бы ты попросил меня надеть или снять прямо перед видеозвонком, если бы мы были в разных городах?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Что бы ты попросил меня надеть или снять прямо перед видеозвонком, если бы мы были в разных городах?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Когда тебе хочется близости больше: после долгого напряжённого дня для разрядки или в спокойный ленивый выходной?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Когда тебе хочется близости больше: после долгого напряжённого дня для разрядки или в спокойный ленивый выходной?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Какое место на мне тебе хочется целовать медленно, спускаясь всё ниже и ниже?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Какое место на мне тебе хочется целовать медленно, спускаясь всё ниже и ниже?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Что в моих руках вызывает у тебя самую сильную дрожь по коже?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Что в моих руках вызывает у тебя самую сильную дрожь по коже?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Нравится ли тебе, когда партнёр командует, какую позу принять и как дышать?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Нравится ли тебе, когда партнёр командует, какую позу принять и как дышать?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Какой наш разговор с намёками заставил тебя буквально ерзать от нетерпения?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Какой наш разговор с намёками заставил тебя буквально ерзать от нетерпения?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Есть ли поза, в которой ты чувствуешь максимальное слияние и глубину чувств одновременно?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Есть ли поза, в которой ты чувствуешь максимальное слияние и глубину чувств одновременно?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Что тебя заводит в моменте, когда приходится вести себя максимально тихо, чтобы никто не услышал?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Что тебя заводит в моменте, когда приходится вести себя максимально тихо, чтобы никто не услышал?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Какую ласку через одежду ты находишь даже более дразнящей, чем прикосновение к голому телу?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Какую ласку через одежду ты находишь даже более дразнящей, чем прикосновение к голому телу?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'О чём ты думаешь в секунды, когда раздеваешься передо мной, зная, что я внимательно на тебя смотрю?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'О чём ты думаешь в секунды, когда раздеваешься передо мной, зная, что я внимательно на тебя смотрю?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Как тебе нравится, чтобы я заканчивал долгую прелюдию: резким переходом или плавным растворением в сексе?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Как тебе нравится, чтобы я заканчивал долгую прелюдию: резким переходом или плавным растворением в сексе?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Какой вид или ракурс партнёра в момент близости ты готов запоминать надолго?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Какой вид или ракурс партнёра в момент близости ты готов запоминать надолго?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Что бы ты добавил к нашему обычному сценарию вечера, чтобы сердце колотилось вдвое быстрее?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Что бы ты добавил к нашему обычному сценарию вечера, чтобы сердце колотилось вдвое быстрее?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Какие слова в постели кажутся тебе чересчур банальными, а какие, наоборот, бьют точно в цель?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Какие слова в постели кажутся тебе чересчур банальными, а какие, наоборот, бьют точно в цель?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Когда ты фантазируешь о нашем первом поцелуе после долгой разлуки, чем он заканчивается в твоей голове?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Когда ты фантазируешь о нашем первом поцелуе после долгой разлуки, чем он заканчивается в твоей голове?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Что сильнее всего возбуждает тебя в идее провести целый выходной в постели почти не одеваясь?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Что сильнее всего возбуждает тебя в идее провести целый выходной в постели почти не одеваясь?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Какую часть прелюдии тебе часто хочется растянуть минимум в два раза дольше?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Какую часть прелюдии тебе часто хочется растянуть минимум в два раза дольше?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Что ты выберешь: страстный поцелуй, от которого кружится голова, или медленные круговые ласки в самом чувствительном месте?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Что ты выберешь: страстный поцелуй, от которого кружится голова, или медленные круговые ласки в самом чувствительном месте?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Есть ли поза, о которой ты вспоминаешь с особенным теплом и лёгким головокружением?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Есть ли поза, о которой ты вспоминаешь с особенным теплом и лёгким головокружением?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Как бы ты описал своё состояние за секунду до оргазма, если сравнивать его со стихией?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Как бы ты описал своё состояние за секунду до оргазма, если сравнивать его со стихией?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Что тебе нравится делать с моим телом сразу после того, как желание достигло пика?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Что тебе нравится делать с моим телом сразу после того, как желание достигло пика?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Какое откровенное сообщение ты бы хотел получить от меня прямо завтра утром, едва открыв глаза?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Какое откровенное сообщение ты бы хотел получить от меня прямо завтра утром, едва открыв глаза?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Что заводит тебя больше: когда я шепчу тебе команды или когда прошу тебя взять меня прямо сейчас?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Что заводит тебя больше: когда я шепчу тебе команды или когда прошу тебя взять меня прямо сейчас?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Какая музыка, темп или свет делают атмосферу вокруг нас по-настоящему порочной и притягательной?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Какая музыка, темп или свет делают атмосферу вокруг нас по-настоящему порочной и притягательной?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Что бы ты сделал со мной прямо сейчас, если бы нас заперли в одном номере до утра без телефонов?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Что бы ты сделал со мной прямо сейчас, если бы нас заперли в одном номере до утра без телефонов?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Насколько сильно тебя заводит мысль о том, чтобы мастурбировать передо мной или смотреть, как я делаю это для тебя?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Насколько сильно тебя заводит мысль о том, чтобы мастурбировать передо мной или смотреть, как я делаю это для тебя?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Какое прикосновение языка по коже действует на тебя безотказно в любом настроении?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Какое прикосновение языка по коже действует на тебя безотказно в любом настроении?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Есть ли деталь в моей походке, голосе или движениях, которая моментально переключает твои мысли на секс?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Есть ли деталь в моей походке, голосе или движениях, которая моментально переключает твои мысли на секс?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Что для тебя значит «потерять контроль» в постели с тем, кому полностью доверяешь?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Что для тебя значит «потерять контроль» в постели с тем, кому полностью доверяешь?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Какую свою скрытую страсть ты бы хотел раскрыть со мной шаг за шагом в ближайший месяц?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Какую свою скрытую страсть ты бы хотел раскрыть со мной шаг за шагом в ближайший месяц?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Если бы сегодня ночью мы играли без единого тормоза в пределах нашего доверия, с чего бы ты начал?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Если бы сегодня ночью мы играли без единого тормоза в пределах нашего доверия, с чего бы ты начал?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Какую ласку партнёра ты считаешь самым точным способом разжечь в тебе желание с нуля за две минуты?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Какую ласку партнёра ты считаешь самым точным способом разжечь в тебе желание с нуля за две минуты?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'MEDIUM', 'Что тебе нравится сильнее в долгих поцелуях в шею и грудь: лёгкое касание губ или уверенные прикусы кожи?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'MEDIUM' AND question_text = 'Что тебе нравится сильнее в долгих поцелуях в шею и грудь: лёгкое касание губ или уверенные прикусы кожи?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Запиши голосовое шёпотом на 15 секунд: опиши, как ты медленно снимаешь с меня одежду при встрече.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Запиши голосовое шёпотом на 15 секунд: опиши, как ты медленно снимаешь с меня одежду при встрече.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Отправь смелое фото в нижнем белье или с открытыми плечами/прессом/ключицами (на твой выбор).', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Отправь смелое фото в нижнем белье или с открытыми плечами/прессом/ключицами (на твой выбор).'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Сними короткий кружочек в полумраке, медленно проведя рукой по своей шее и груди, глядя в камеру.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Сними короткий кружочек в полумраке, медленно проведя рукой по своей шее и груди, глядя в камеру.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Напиши откровенное сообщение, что именно ты хочешь целовать и лизать на моём теле первые 10 минут.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Напиши откровенное сообщение, что именно ты хочешь целовать и лизать на моём теле первые 10 минут.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Погладь себя рукой под одеждой 30 секунд и сразу запиши голосовое со своим сбившимся дыханием.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Погладь себя рукой под одеждой 30 секунд и сразу запиши голосовое со своим сбившимся дыханием.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Сфотографируй крупным планом свою шею, ключицы или внутреннюю сторону бедра с подписью «поцелуй здесь».', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Сфотографируй крупным планом свою шею, ключицы или внутреннюю сторону бедра с подписью «поцелуй здесь».'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Напиши пошаговый сценарий нашего идеального 15-минутного поцелуя с переходом к раздеванию.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Напиши пошаговый сценарий нашего идеального 15-минутного поцелуя с переходом к раздеванию.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Сними на видео или фото, как ты медленно расстёгиваешь пуговицу или сдвигаешь бретельку/резинку белья.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Сними на видео или фото, как ты медленно расстёгиваешь пуговицу или сдвигаешь бретельку/резинку белья.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Запиши аудио: произнеси моё имя так, как произносишь его в самый горячий момент в постели.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Запиши аудио: произнеси моё имя так, как произносишь его в самый горячий момент в постели.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Сделай 2 фото в зеркале: одно в обычной одежде, второе — уже без верха или в белье.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Сделай 2 фото в зеркале: одно в обычной одежде, второе — уже без верха или в белье.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Придумай для меня один смелый приказ на вечер на расстоянии — и я обязан его выполнить.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Придумай для меня один смелый приказ на вечер на расстоянии — и я обязан его выполнить.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Напиши 5 откровенных слов или фраз, которые хочешь услышать от меня в постели.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Напиши 5 откровенных слов или фраз, которые хочешь услышать от меня в постели.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Запиши 10-секундное голосовое с тем, как ты тяжело дышишь и шепчешь, как сильно меня хочешь.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Запиши 10-секундное голосовое с тем, как ты тяжело дышишь и шепчешь, как сильно меня хочешь.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Отправь фото без лица: только ноги, талия или силуэт под одеялом/в простыне.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Отправь фото без лица: только ноги, талия или силуэт под одеялом/в простыне.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Опиши мне в 4 предложениях, что бы ты делал с моими руками и губами прямо сейчас, будь я рядом.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Опиши мне в 4 предложениях, что бы ты делал с моими руками и губами прямо сейчас, будь я рядом.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Надень самую сексуальную вещь из своего шкафа (или разденься по пояс) и отправь быстрое селфи.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Надень самую сексуальную вещь из своего шкафа (или разденься по пояс) и отправь быстрое селфи.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Прикуси нижнюю губу на фото или кружочке так, как делаешь перед страстным поцелуем.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Прикуси нижнюю губу на фото или кружочке так, как делаешь перед страстным поцелуем.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Напиши откровенное признание: какая поза из нашего прошлого снилась или вспоминалась на этой неделе.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Напиши откровенное признание: какая поза из нашего прошлого снилась или вспоминалась на этой неделе.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Проведи кубиком льда (или холодным пальцем) по своей шее и груди и опиши ощущения в голосовом.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Проведи кубиком льда (или холодным пальцем) по своей шее и груди и опиши ощущения в голосовом.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Отправь фото своей кровати прямо сейчас с подписью, где и в какой позе хотел бы видеть меня на ней.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Отправь фото своей кровати прямо сейчас с подписью, где и в какой позе хотел бы видеть меня на ней.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Сними короткое видео (5–7 секунд), как медленно проводишь языком по губам, глядя прямо в объектив.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Сними короткое видео (5–7 секунд), как медленно проводишь языком по губам, глядя прямо в объектив.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Распиши в деталях идеальную прелюдию на 20 минут без проникновения — только руки, губы и язык.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Распиши в деталях идеальную прелюдию на 20 минут без проникновения — только руки, губы и язык.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Напиши мне одно пошлое обещание на нашу первую ночь при встрече, которое точно сдержишь.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Напиши мне одно пошлое обещание на нашу первую ночь при встрече, которое точно сдержишь.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Запиши шёпотом голосовое, в котором отдаёшь мне три нежных, но властных команды перед сном.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Запиши шёпотом голосовое, в котором отдаёшь мне три нежных, но властных команды перед сном.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Включи на телефоне таймер на 1 минуту, закрой глаза и трогай себя сквозь бельё, потом честно опиши, как завёлся.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Включи на телефоне таймер на 1 минуту, закрой глаза и трогай себя сквозь бельё, потом честно опиши, как завёлся.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Сфотографируй изгиб своей шеи и груди/торса без верха или в одном белье и отправь на один просмотр или в чат.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Сфотографируй изгиб своей шеи и груди/торса без верха или в одном белье и отправь на один просмотр или в чат.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Запиши голосовое на 20 секунд, где дышишь чуть тяжелее обычного и подробно говоришь, что бы сейчас снимал с партнёра первым.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Запиши голосовое на 20 секунд, где дышишь чуть тяжелее обычного и подробно говоришь, что бы сейчас снимал с партнёра первым.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Сделай кружочек, где медленно расстёгиваешь или приподнимаешь верх одежды на пару секунд и загадочно улыбаешься.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Сделай кружочек, где медленно расстёгиваешь или приподнимаешь верх одежды на пару секунд и загадочно улыбаешься.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Напиши партнёру текстовый приказ из трёх действий прямо сейчас (например, снять одну вещь, лечь и сделать вдох), а партнёр пусть выполнит.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Напиши партнёру текстовый приказ из трёх действий прямо сейчас (например, снять одну вещь, лечь и сделать вдох), а партнёр пусть выполнит.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Сфотографируй внутреннюю сторону бедра или живот чуть выше резинки белья крупным планом.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Сфотографируй внутреннюю сторону бедра или живот чуть выше резинки белья крупным планом.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Запиши аудио шёпотом, в котором описываешь 1 минутой, как целуешь тело партнёра сверху вниз до самой талии.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Запиши аудио шёпотом, в котором описываешь 1 минутой, как целуешь тело партнёра сверху вниз до самой талии.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Сделай фото в зеркале в одном белье или расстёгнутой рубашке без лишнего света — только силуэт и соблазнительные линии.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Сделай фото в зеркале в одном белье или расстёгнутой рубашке без лишнего света — только силуэт и соблазнительные линии.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Напиши откровенное сообщение, что именно хочешь сделать с руками и губами партнёра в первые 10 минут вашей следующей встречи.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Напиши откровенное сообщение, что именно хочешь сделать с руками и губами партнёра в первые 10 минут вашей следующей встречи.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Запиши кружочек на 10 секунд, где проводишь ладонью по своему животу к резинке белья и резко останавливаешься.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Запиши кружочек на 10 секунд, где проводишь ладонью по своему животу к резинке белья и резко останавливаешься.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Отправь партнёру фото своей спины или поясницы полуобнажённой и подпиши, где хочешь почувствовать ногти или губы.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Отправь партнёру фото своей спины или поясницы полуобнажённой и подпиши, где хочешь почувствовать ногти или губы.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Включи диктофон на 30 секунд, ласкай себя сквозь одежду и отправь запись своего дыхания без лишних слов.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Включи диктофон на 30 секунд, ласкай себя сквозь одежду и отправь запись своего дыхания без лишних слов.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Напиши мини-рассказ на 5–6 строк от первого лица о том, как вы прямо сейчас остаётесь одни в тёмном номере отеля.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Напиши мини-рассказ на 5–6 строк от первого лица о том, как вы прямо сейчас остаётесь одни в тёмном номере отеля.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Сделай фото в белье с таким ракурсом, чтобы оно дразнило воображение, но оставляло место для фантазии.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Сделай фото в белье с таким ракурсом, чтобы оно дразнило воображение, но оставляло место для фантазии.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Запиши голосовое, где медленно и раздельно произносишь 3 фразы, от которых у тебя самого сразу мурашки.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Запиши голосовое, где медленно и раздельно произносишь 3 фразы, от которых у тебя самого сразу мурашки.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Отправь партнёру короткое видео, где снимаешь с себя одну деталь одежды, глядя прямо в камеру.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Отправь партнёру короткое видео, где снимаешь с себя одну деталь одежды, глядя прямо в камеру.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Придумай для партнёра «игру на терпение» до следующего хода — например, снять нижнюю часть одежды или провести рукой по себе и описать ощущения.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Придумай для партнёра «игру на терпение» до следующего хода — например, снять нижнюю часть одежды или провести рукой по себе и описать ощущения.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Сфотографируй свои губы, слегка прикусившие палец или край футболки, и подпиши, чего тебе сейчас не хватает.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Сфотографируй свои губы, слегка прикусившие палец или край футболки, и подпиши, чего тебе сейчас не хватает.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Запиши шёпотом в голосовом свою самую смелую прелюдию на 20 минут, расписанную по шагам.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Запиши шёпотом в голосовом свою самую смелую прелюдию на 20 минут, расписанную по шагам.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Отправь текстовый вызов: назови одну часть своего тела, которую партнёр должен похвалить в голосовом максимально горячо.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Отправь текстовый вызов: назови одну часть своего тела, которую партнёр должен похвалить в голосовом максимально горячо.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Сделай фото своих бёдер сбоку при приглушённом свете лампы или экрана телевизора.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Сделай фото своих бёдер сбоку при приглушённом свете лампы или экрана телевизора.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Запиши кружочек, в котором рассказываешь, как сильно тебя тянет прижать партнёра к кровати прямо сейчас.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Запиши кружочек, в котором рассказываешь, как сильно тебя тянет прижать партнёра к кровати прямо сейчас.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'В течение 1 минуты погладь себя в самых чувствительных зонах через бельё, а затем опиши голосом каждое ощущение.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'В течение 1 минуты погладь себя в самых чувствительных зонах через бельё, а затем опиши голосом каждое ощущение.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Сделай фото своего отражения в душевом стекле или в зеркале после тёплого душа с полотенцем на бёдрах.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Сделай фото своего отражения в душевом стекле или в зеркале после тёплого душа с полотенцем на бёдрах.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Напиши 3 откровенных желания в категории «попробуем при следующей встрече обязательно», без стеснения.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Напиши 3 откровенных желания в категории «попробуем при следующей встрече обязательно», без стеснения.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Запиши голосовое, в котором отдаёшь партнёру приказ, в какой позе он должен ждать тебя в комнате в следующий раз.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Запиши голосовое, в котором отдаёшь партнёру приказ, в какой позе он должен ждать тебя в комнате в следующий раз.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Отправь фото руки, сжимающей край простыни или подушки, с подписью о том, о чём ты сейчас мечтаешь.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Отправь фото руки, сжимающей край простыни или подушки, с подписью о том, о чём ты сейчас мечтаешь.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Запиши 15-секундный кружочек, медленно облизнув губы и прошептав «хочу тебя ближе».', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Запиши 15-секундный кружочек, медленно облизнув губы и прошептав «хочу тебя ближе».'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Попроси партнёра выбрать любую часть твоей одежды, сфотографируйся без неё (в пределах уровня) и отправь результат.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Попроси партнёра выбрать любую часть твоей одежды, сфотографируйся без неё (в пределах уровня) и отправь результат.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Напиши подробную пошаговую инструкцию для партнёра, как ласкать себя 2 минуты прямо во время вашей переписки.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Напиши подробную пошаговую инструкцию для партнёра, как ласкать себя 2 минуты прямо во время вашей переписки.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Запиши аудио с тихим стоном или глубоким выдохом, представив поцелуи партнёра в самом чувствительном месте.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Запиши аудио с тихим стоном или глубоким выдохом, представив поцелуи партнёра в самом чувствительном месте.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Сделай крупное фото своей ключицы, соска под тонкой тканью или линии живота и отправь на оценку.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Сделай крупное фото своей ключицы, соска под тонкой тканью или линии живота и отправь на оценку.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Опиши в чате свой идеальный сценарий быстрого спонтанного секса у стены или на столе в 4–5 предложениях.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Опиши в чате свой идеальный сценарий быстрого спонтанного секса у стены или на столе в 4–5 предложениях.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Запиши кружочек в темноте со вспышкой или мягкой подсветкой, проведя пальцами от шеи до середины груди.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Запиши кружочек в темноте со вспышкой или мягкой подсветкой, проведя пальцами от шеи до середины груди.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Отправь партнёру голосовое признание о том, в какой момент сегодняшнего дня ты сильнее всего завёлся от мыслей о нём.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Отправь партнёру голосовое признание о том, в какой момент сегодняшнего дня ты сильнее всего завёлся от мыслей о нём.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Сделай фото своих ягодиц или бёдер в белье со спины или в полоборота и подпиши короткой дерзкой фразой.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Сделай фото своих ягодиц или бёдер в белье со спины или в полоборота и подпиши короткой дерзкой фразой.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Напиши три фразы, которые хочешь услышать шёпотом в ухо во время вашей следующей горячей ночи.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Напиши три фразы, которые хочешь услышать шёпотом в ухо во время вашей следующей горячей ночи.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Запиши аудио на 20 секунд, где дразнишь партнёра: говоришь, что сделаешь с ним, но специально обрываешь на самом интересном месте.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Запиши аудио на 20 секунд, где дразнишь партнёра: говоришь, что сделаешь с ним, но специально обрываешь на самом интересном месте.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Сфотографируй свои ноги на кровати без штанов — в одном белье или длинной футболке — и позови партнёра в чат.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Сфотографируй свои ноги на кровати без штанов — в одном белье или длинной футболке — и позови партнёра в чат.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Отправь короткий кружочек, где ты на пару секунд оттягиваешь резинку белья и отпускаешь с хитрой улыбкой.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Отправь короткий кружочек, где ты на пару секунд оттягиваешь резинку белья и отпускаешь с хитрой улыбкой.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Напиши партнёру текстовый приказ: например, отправить прямо сейчас кружочек со взглядом, от которого невозможно отвернуться.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Напиши партнёру текстовый приказ: например, отправить прямо сейчас кружочек со взглядом, от которого невозможно отвернуться.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Запиши голосовое на 15 секунд, описывая только один момент прелюдии — например, как ты медленно стягиваешь с партнёра бельё.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Запиши голосовое на 15 секунд, описывая только один момент прелюдии — например, как ты медленно стягиваешь с партнёра бельё.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Сделай фото груди/торса сверху вниз так, как будто партнёр лежит прямо под тобой.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Сделай фото груди/торса сверху вниз так, как будто партнёр лежит прямо под тобой.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Погладь свою шею, грудь и живот 30 секунд с закрытыми глазами, потом расскажи в голосовом, что представлял в этот момент.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Погладь свою шею, грудь и живот 30 секунд с закрытыми глазами, потом расскажи в голосовом, что представлял в этот момент.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Напиши короткое «грязное» (на среднем уровне страсти) сообщение без знаков препинания, как будто торопишься раздеться.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Напиши короткое «грязное» (на среднем уровне страсти) сообщение без знаков препинания, как будто торопишься раздеться.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Запиши кружочек, в котором имитируешь шёпотом, как будешь кусать партнёра за мочку уха и шею.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Запиши кружочек, в котором имитируешь шёпотом, как будешь кусать партнёра за мочку уха и шею.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Отправь фото своего силуэта в комнате с выключенным светом, где видна только линия тела на просвет.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Отправь фото своего силуэта в комнате с выключенным светом, где видна только линия тела на просвет.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Напиши 2 вещи, которые партнёр может прямо сейчас приказать тебе сделать в рамках вашего онлайн-вечера.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Напиши 2 вещи, которые партнёр может прямо сейчас приказать тебе сделать в рамках вашего онлайн-вечера.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Запиши голосовое, в котором честно оцениваешь своё возбуждение прямо сейчас по шкале от 1 до 10 и объясняешь почему.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Запиши голосовое, в котором честно оцениваешь своё возбуждение прямо сейчас по шкале от 1 до 10 и объясняешь почему.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Сделай фото с акцентом на талию и линию белья, без лица, как соблазнительный тизер.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Сделай фото с акцентом на талию и линию белья, без лица, как соблазнительный тизер.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Отправь партнёру в чате «чек на одно страстное действие» при встрече — чётко сформулируй, что именно заберёшь и сделаешь.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Отправь партнёру в чате «чек на одно страстное действие» при встрече — чётко сформулируй, что именно заберёшь и сделаешь.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Запиши кружочек, где лежишь на животе и смотришь через плечо в камеру максимально соблазнительным взглядом.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Запиши кружочек, где лежишь на животе и смотришь через плечо в камеру максимально соблазнительным взглядом.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Опиши текстом в 4 предложениях, как бы ты завёл партнёра без единого прикосновения к паху в первые 5 минут.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Опиши текстом в 4 предложениях, как бы ты завёл партнёра без единого прикосновения к паху в первые 5 минут.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Запиши аудио, где перечисляешь 3 места на теле партнёра, которые точно доведёшь до мурашек губами и языком.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Запиши аудио, где перечисляешь 3 места на теле партнёра, которые точно доведёшь до мурашек губами и языком.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Сфотографируй, как приподнимаешь футболку или рубашку одной рукой, оставляя в кадре обнажённый пресс или грудь.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Сфотографируй, как приподнимаешь футболку или рубашку одной рукой, оставляя в кадре обнажённый пресс или грудь.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Напиши партнёру голосовую или текстовую мини-фантазию про совместный душ, в котором заканчивается горячая вода, но страсть только начинается.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Напиши партнёру голосовую или текстовую мини-фантазию про совместный душ, в котором заканчивается горячая вода, но страсть только начинается.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Запиши 10-секундный кружочек, где с лёгким прикусом губы говоришь партнёру, что уже скучаешь по его рукам на своей попе.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Запиши 10-секундный кружочек, где с лёгким прикусом губы говоришь партнёру, что уже скучаешь по его рукам на своей попе.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Сделай фото в белье, сидя на краю кровати или дивана, максимально естественное и горячее.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Сделай фото в белье, сидя на краю кровати или дивана, максимально естественное и горячее.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Отправь сообщение с тремя словами-триггерами, после которых партнёр сразу понимает, что ты хочешь страсти.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Отправь сообщение с тремя словами-триггерами, после которых партнёр сразу понимает, что ты хочешь страсти.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Запиши голосовое на 20 секунд, где даёшь партнёру задание потрогать себя в одной выбранной тобой точке прямо сейчас.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Запиши голосовое на 20 секунд, где даёшь партнёру задание потрогать себя в одной выбранной тобой точке прямо сейчас.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Сфотографируй край своего белья и обнажённую кожу рядом — кадр на 2–3 секунды воображения.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Сфотографируй край своего белья и обнажённую кожу рядом — кадр на 2–3 секунды воображения.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Опиши голосом, каким ты видишь идеальное продолжение этой игры, если бы вы сейчас были в одной комнате.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Опиши голосом, каким ты видишь идеальное продолжение этой игры, если бы вы сейчас были в одной комнате.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Запиши кружочек в полулёжачем положении, закинув одну руку за голову, и брось партнёру фразу «не заставляй меня ждать».', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Запиши кружочек в полулёжачем положении, закинув одну руку за голову, и брось партнёру фразу «не заставляй меня ждать».'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Сделай фото со спины, как снимаешь верх одежды или поправляешь бретельку/резинку.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Сделай фото со спины, как снимаешь верх одежды или поправляешь бретельку/резинку.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Напиши партнёру тайную деталь о том, какая его поза или жест возбуждает тебя сильнее всего даже в обычной одежде.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Напиши партнёру тайную деталь о том, какая его поза или жест возбуждает тебя сильнее всего даже в обычной одежде.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Запиши аудио, в котором изображаешь звук страстного шёпота прямо у микрофона на расстоянии миллиметра.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Запиши аудио, в котором изображаешь звук страстного шёпота прямо у микрофона на расстоянии миллиметра.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Отправь фото своего отражения, где на тебе осталась только одна вещь из одежды, которую ты выберешь сам.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Отправь фото своего отражения, где на тебе осталась только одна вещь из одежды, которую ты выберешь сам.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Напиши 3 быстрых приказа партнёру для следующего часа переписки (например: без верха, только шёпот, честные ответы).', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Напиши 3 быстрых приказа партнёру для следующего часа переписки (например: без верха, только шёпот, честные ответы).'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Запиши кружочек, где медленно касаешься кончиком пальца нижней губы и чуть слышно вздыхаешь.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Запиши кружочек, где медленно касаешься кончиком пальца нижней губы и чуть слышно вздыхаешь.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Сделай фото с близкого расстояния того места на своём теле, где прямо сейчас больше всего хочется почувствовать руки партнёра.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Сделай фото с близкого расстояния того места на своём теле, где прямо сейчас больше всего хочется почувствовать руки партнёра.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Отправь голосовое с детальным описанием 10-минутного разогрева, от которого у партнёра не останется сомнений, чем закончится ночь.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Отправь голосовое с детальным описанием 10-минутного разогрева, от которого у партнёра не останется сомнений, чем закончится ночь.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Придумай пароль для перехода в «самый жаркий режим» и запиши его в голосовом максимально низким, бархатным тоном.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Придумай пароль для перехода в «самый жаркий режим» и запиши его в голосовом максимально низким, бархатным тоном.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Сфотографируй себя в зеркале с расстёгнутой или приспущенной одеждой и подпиши: «твой ход».', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Сфотографируй себя в зеркале с расстёгнутой или приспущенной одеждой и подпиши: «твой ход».'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Запиши финальный провокационный кружочек этой группы: улыбнись, скажи шёпотом «раздень меня мысленно» и отправь без подписи.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Запиши финальный провокационный кружочек этой группы: улыбнись, скажи шёпотом «раздень меня мысленно» и отправь без подписи.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Сделай фото с близкого ракурса своей шеи и ключицы сразу после прикосновения льдом или холодной ладонью, чтобы были видны мурашки.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Сделай фото с близкого ракурса своей шеи и ключицы сразу после прикосновения льдом или холодной ладонью, чтобы были видны мурашки.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'MEDIUM', 'Запиши голосовое на 15 секунд, в котором называешь три точки на своём теле, где прямо сейчас больше всего нужны губы партнёра.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'MEDIUM' AND question_text = 'Запиши голосовое на 15 секунд, в котором называешь три точки на своём теле, где прямо сейчас больше всего нужны губы партнёра.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Сними с партнёра верхнюю одежду и оставь его только в нижнем белье, целуя каждый открытый участок.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Сними с партнёра верхнюю одежду и оставь его только в нижнем белье, целуя каждый открытый участок.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Медленно сними бельё с партнёра (оставляя его полностью голым снизу или целиком), используя только зубы и губы или одну руку.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Медленно сними бельё с партнёра (оставляя его полностью голым снизу или целиком), используя только зубы и губы или одну руку.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Сделай партнёру 3-минутный эротический массаж бёдер, ягодиц и низа живота тёплыми руками или с маслом.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Сделай партнёру 3-минутный эротический массаж бёдер, ягодиц и низа живота тёплыми руками или с маслом.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Поцелуй и оближи внутреннюю сторону бёдер партнёра, подбираясь максимально близко к паху, но не трогая его 1 минуту.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Поцелуй и оближи внутреннюю сторону бёдер партнёра, подбираясь максимально близко к паху, но не трогая его 1 минуту.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Разреши партнёру 2 минуты делать с твоим телом любые ласки руками и губами, пока ты лежишь с закрытыми глазами и не двигаешься.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Разреши партнёру 2 минуты делать с твоим телом любые ласки руками и губами, пока ты лежишь с закрытыми глазами и не двигаешься.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Ласкай грудь и соски партнёра губами, языком и мягкими укусами целую минуту.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Ласкай грудь и соски партнёра губами, языком и мягкими укусами целую минуту.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Посади партнёра на край кровати, встань перед ним на колени и медленно проведи губами и руками по низу живота и паху через бельё.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Посади партнёра на край кровати, встань перед ним на колени и медленно проведи губами и руками по низу живота и паху через бельё.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Сделай так, чтобы бельё партнёра намокло/поднялось от твоих прикосновений — работай только руками и шепотом на ухо 2 минуты.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Сделай так, чтобы бельё партнёра намокло/поднялось от твоих прикосновений — работай только руками и шепотом на ухо 2 минуты.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Поставь партнёра у стены, прижми его бёдрами к себе и страстно целуй 1 минуту, сжимая ягодицы и поясницу.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Поставь партнёра у стены, прижми его бёдрами к себе и страстно целуй 1 минуту, сжимая ягодицы и поясницу.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Принеси кусочек льда (или набери глоток холодной/тёплой воды) и проведи губами по шее, груди и животу партнёра.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Принеси кусочек льда (или набери глоток холодной/тёплой воды) и проведи губами по шее, груди и животу партнёра.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Оставь заметный засос или след от укуса на шее, груди или ягодице партнёра (в том месте, которое он разрешит).', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Оставь заметный засос или след от укуса на шее, груди или ягодице партнёра (в том месте, которое он разрешит).'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Сделай партнёру серию игривых шлепков по попе и сразу же погладь и поцелуй это место.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Сделай партнёру серию игривых шлепков по попе и сразу же погладь и поцелуй это место.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Потрись телом о партнёра (бёдрами и грудью) в нижнем белье или без него 1 минуту, не переходя к проникновению.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Потрись телом о партнёра (бёдрами и грудью) в нижнем белье или без него 1 минуту, не переходя к проникновению.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Завяжи партнёру руки мягким платком или ремнём над головой на 3 минуты и дразни поцелуями по всему телу.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Завяжи партнёру руки мягким платком или ремнём над головой на 3 минуты и дразни поцелуями по всему телу.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Положи руку партнёру в трусы и ласкай его интимную зону ровно 2 минуты, глядя ему прямо в глаза.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Положи руку партнёру в трусы и ласкай его интимную зону ровно 2 минуты, глядя ему прямо в глаза.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Сядь сверху на бёдра партнёра (в белье или без) и медленно двигайся, пока оба не заведётесь до предела.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Сядь сверху на бёдра партнёра (в белье или без) и медленно двигайся, пока оба не заведётесь до предела.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Проведи языком влажную дорожку от пупка до шеи партнёра, а потом вернись обратно губами.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Проведи языком влажную дорожку от пупка до шеи партнёра, а потом вернись обратно губами.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Шепни партнёру прямо на ухо самую грязную вещь, которую хочешь сделать с ним в ближайшие 10 минут.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Шепни партнёру прямо на ухо самую грязную вещь, которую хочешь сделать с ним в ближайшие 10 минут.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Сделай партнёру 2-минутный массаж ягодиц, мягко раздвигая их и целуя кожу на бёдрах.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Сделай партнёру 2-минутный массаж ягодиц, мягко раздвигая их и целуя кожу на бёдрах.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Выключи основной свет, оставь только слабую подсветку или телефон и разденьтесь оба полностью, встав друг напротив друга.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Выключи основной свет, оставь только слабую подсветку или телефон и разденьтесь оба полностью, встав друг напротив друга.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Прикусывай мочку уха, шею и плечо партнёра, одновременно гладя его между ног рукой 1 минуту.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Прикусывай мочку уха, шею и плечо партнёра, одновременно гладя его между ног рукой 1 минуту.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Попроси партнёра лечь на живот, сядь сверху на ноги и медленно целуй всю спину от плеч до самой попы.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Попроси партнёра лечь на живот, сядь сверху на ноги и медленно целуй всю спину от плеч до самой попы.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Дразни интимную зону партнёра сквозь кружево/ткань белья языком и дыханием 1 минуту, не снимая белья.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Дразни интимную зону партнёра сквозь кружево/ткань белья языком и дыханием 1 минуту, не снимая белья.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Поиграйте 2 минуты в «нельзя кончать»: один ласкает второго рукой на средней скорости, а второй старается не сорваться.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Поиграйте 2 минуты в «нельзя кончать»: один ласкает второго рукой на средней скорости, а второй старается не сорваться.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Встаньте вдвоём перед большим зеркалом без одежды и обнимитесь так, чтобы видеть оба тела и руки на себе.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Встаньте вдвоём перед большим зеркалом без одежды и обнимитесь так, чтобы видеть оба тела и руки на себе.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Сними с партнёра всю одежду, кроме нижнего белья, и 2 минуты исследуй тело руками и губами, не трогая пах.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Сними с партнёра всю одежду, кроме нижнего белья, и 2 минуты исследуй тело руками и губами, не трогая пах.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Завяжи партнёру глаза повязкой или шарфом на 3 минуты и целуй произвольные места на теле от шеи до середины бедра.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Завяжи партнёру глаза повязкой или шарфом на 3 минуты и целуй произвольные места на теле от шеи до середины бедра.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Посади партнёра на край кровати, встань между его ног и медленно целуй внутреннюю сторону бёдер, подходя всё ближе к белью.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Посади партнёра на край кровати, встань между его ног и медленно целуй внутреннюю сторону бёдер, подходя всё ближе к белью.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Сделай партнёру 3-минутный эротический массаж ягодиц и поясницы с маслом или кремом, слегка сжимая и разводя бёдра.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Сделай партнёру 3-минутный эротический массаж ягодиц и поясницы с маслом или кремом, слегка сжимая и разводя бёдра.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Прижми партнёра к стене или двери, закинь одну его ногу себе на бедро и 1 минуту страстно целуйтесь, прижимаясь пахом к паху.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Прижми партнёра к стене или двери, закинь одну его ногу себе на бедро и 1 минуту страстно целуйтесь, прижимаясь пахом к паху.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Проведи языком влажную дорожку от груди партнёра вниз до самой резинки трусов и подуй на кожу.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Проведи языком влажную дорожку от груди партнёра вниз до самой резинки трусов и подуй на кожу.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Попроси партнёра лечь на спину, зажми его запястья одной рукой над головой, а второй 2 минуты дразняще ласкай грудь, живот и бедра.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Попроси партнёра лечь на спину, зажми его запястья одной рукой над головой, а второй 2 минуты дразняще ласкай грудь, живот и бедра.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Ласкай соски и грудь партнёра губами, языком и мягкими прикусами в течение 90 секунд, периодически переходя на поцелуи в губы.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Ласкай соски и грудь партнёра губами, языком и мягкими прикусами в течение 90 секунд, периодически переходя на поцелуи в губы.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Потритесь друг о друга в одном белье (или без него, без проникновения) 2 минуты в таком ритме, чтобы дыхание сбилось у обоих.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Потритесь друг о друга в одном белье (или без него, без проникновения) 2 минуты в таком ритме, чтобы дыхание сбилось у обоих.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Сними с партнёра трусы зубами или без помощи рук на столько, насколько получится красиво и дразняще.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Сними с партнёра трусы зубами или без помощи рук на столько, насколько получится красиво и дразняще.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Прошепчи партнёру на ухо три вещи, которые прямо сейчас хочешь сделать с его телом, одновременно проводя рукой по его паху поверх белья.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Прошепчи партнёру на ухо три вещи, которые прямо сейчас хочешь сделать с его телом, одновременно проводя рукой по его паху поверх белья.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Уложи партнёра на живот, раздень до белья и пройдись губами и кончиком языка вдоль позвоночника, останавливаясь на ягодицах.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Уложи партнёра на живот, раздень до белья и пройдись губами и кончиком языка вдоль позвоночника, останавливаясь на ягодицах.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Поиграйте 2 минуты в «стой на месте»: партнёру нельзя двигаться, пока ты целуешь и покусываешь его шею, бока и бёдра.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Поиграйте 2 минуты в «стой на месте»: партнёру нельзя двигаться, пока ты целуешь и покусываешь его шею, бока и бёдра.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Возьми кубик льда (или прохладный предмет) и проведи им по груди, животу и бёдрам партнёра, сразу согревая следом горячим языком и губами.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Возьми кубик льда (или прохладный предмет) и проведи им по груди, животу и бёдрам партнёра, сразу согревая следом горячим языком и губами.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Сядь на партнёра сверху в одном белье, упрись ладонями ему в грудь и медленно двигай бёдрами, пока он целует твой живот и талию.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Сядь на партнёра сверху в одном белье, упрись ладонями ему в грудь и медленно двигай бёдрами, пока он целует твой живот и талию.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Дай партнёру свои руки и позволь ему 2 минуты гладить любые части твоего тела через бельё так жёстко или нежно, как сам захочет.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Дай партнёру свои руки и позволь ему 2 минуты гладить любые части твоего тела через бельё так жёстко или нежно, как сам захочет.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Оставь 3 лёгких чувственных засоса или следа от прикуса там, где их скроет обычная одежда — на бедре, под ключицей или на боку.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Оставь 3 лёгких чувственных засоса или следа от прикуса там, где их скроет обычная одежда — на бедре, под ключицей или на боку.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Прижмись к спине партнёра голым торсом и проведи руками по его груди и паху, притягивая ягодицы плотнее к себе.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Прижмись к спине партнёра голым торсом и проведи руками по его груди и паху, притягивая ягодицы плотнее к себе.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Зажми партнёру глаза, погладь его тело пером, платком или кончиками волос 1 минуту, а потом резко притяни за талию и страстно поцелуй.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Зажми партнёру глаза, погладь его тело пером, платком или кончиками волос 1 минуту, а потом резко притяни за талию и страстно поцелуй.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Сделай партнёру интенсивный разогрев руками в паху сквозь тонкую ткань белья ровно 2 минуты, меняя давление и темп.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Сделай партнёру интенсивный разогрев руками в паху сквозь тонкую ткань белья ровно 2 минуты, меняя давление и темп.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Лягте на бок, раздвинув и переплетя ноги, и 2 минуты целуйтесь с языком, сжимая ягодицы и бедра друг друга.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Лягте на бок, раздвинув и переплетя ноги, и 2 минуты целуйтесь с языком, сжимая ягодицы и бедра друг друга.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Попроси партнёра встать на колени на кровати и медленно снимай с него оставшуюся одежду с поцелуями на каждом открывшемся сантиметре.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Попроси партнёра встать на колени на кровати и медленно снимай с него оставшуюся одежду с поцелуями на каждом открывшемся сантиметре.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Положи руку партнёра к себе под резинку белья и держи её там 1 минуту, задавая нужный ритм движениями своих бёдер.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Положи руку партнёра к себе под резинку белья и держи её там 1 минуту, задавая нужный ритм движениями своих бёдер.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Покусай мочку уха, шею и плечо партнёра, оставляя влажные поцелуи, чтобы довести его до мелкой дрожи.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Покусай мочку уха, шею и плечо партнёра, оставляя влажные поцелуи, чтобы довести его до мелкой дрожи.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Проведи губами по внутренней стороне бедра партнёра максимально близко к паху, задержись на 10 секунд на грани и переключись на другое бедро.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Проведи губами по внутренней стороне бедра партнёра максимально близко к паху, задержись на 10 секунд на грани и переключись на другое бедро.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Сядьте лицом к лицу, чтобы ваши колени соприкасались, и 2 минуты ласкайте грудь, шею и губы друг друга в зеркальном ритме.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Сядьте лицом к лицу, чтобы ваши колени соприкасались, и 2 минуты ласкайте грудь, шею и губы друг друга в зеркальном ритме.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Удерживай партнёра за бёдра или волосы во время долгого страстного поцелуя на 90 секунд, не давая отстраниться.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Удерживай партнёра за бёдра или волосы во время долгого страстного поцелуя на 90 секунд, не давая отстраниться.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Раздень партнёра полностью выше пояса и 2 минуты целуй только грудь, живот, рёбра и спину, прижимая к матрасу.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Раздень партнёра полностью выше пояса и 2 минуты целуй только грудь, живот, рёбра и спину, прижимая к матрасу.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Налей немного тёплого масла для тела на живот и ягодицы партнёра и растирай руками так медленно, чтобы каждое прикосновение жгло кожу.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Налей немного тёплого масла для тела на живот и ягодицы партнёра и растирай руками так медленно, чтобы каждое прикосновение жгло кожу.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Сделай партнёру «дразнящий отсчёт»: целуй его от ключиц вниз 30 секунд, останавливайся у самого края белья и начинай заново.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Сделай партнёру «дразнящий отсчёт»: целуй его от ключиц вниз 30 секунд, останавливайся у самого края белья и начинай заново.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Встань за спиной партнёра перед зеркалом, раздень его до белья и целуй шею, пока ваши глаза смотрят в отражение.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Встань за спиной партнёра перед зеркалом, раздень его до белья и целуй шею, пока ваши глаза смотрят в отражение.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Попроси партнёра лечь на спину с завязанными руками мягким шарфом на 2 минуты и просто дразни его шею, соски и внутреннюю поверхность бёдер.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Попроси партнёра лечь на спину с завязанными руками мягким шарфом на 2 минуты и просто дразни его шею, соски и внутреннюю поверхность бёдер.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Обними партнёра ногами за талию в положении лёжа и прижми к себе вплотную на 90 секунд, двигаясь всем телом.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Обними партнёра ногами за талию в положении лёжа и прижми к себе вплотную на 90 секунд, двигаясь всем телом.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Положи партнёра поперёк кровати, встань на пол рядом на колени и целуй его живот, тазовые косточки и бёдра 2 минуты.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Положи партнёра поперёк кровати, встань на пол рядом на колени и целуй его живот, тазовые косточки и бёдра 2 минуты.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Возьми ладони партнёра и проведи ими по своей голой спине и ягодицам с лёгким шлепком в конце.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Возьми ладони партнёра и проведи ими по своей голой спине и ягодицам с лёгким шлепком в конце.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Шлёпни партнёра по ягодицам 3–5 раз с нарастающей силой (по его комфорту) и каждый шлепок сразу перекрывай горячим поцелуем и поглаживанием.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Шлёпни партнёра по ягодицам 3–5 раз с нарастающей силой (по его комфорту) и каждый шлепок сразу перекрывай горячим поцелуем и поглаживанием.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Сядь на бёдра партнёра, приподними его руки над головой и дразняще скользи по его телу грудью и животом.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Сядь на бёдра партнёра, приподними его руки над головой и дразняще скользи по его телу грудью и животом.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Попроси партнёра 1 минуту издавать только те звуки, которые хочется от твоих прикосновений — без стеснения и сдерживания.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Попроси партнёра 1 минуту издавать только те звуки, которые хочется от твоих прикосновений — без стеснения и сдерживания.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Проведи языком круг вокруг пупка партнёра, опустись ниже под резинку трусов на пару сантиметров и замри на 15 секунд.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Проведи языком круг вокруг пупка партнёра, опустись ниже под резинку трусов на пару сантиметров и замри на 15 секунд.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Погладь интимную зону партнёра поверх белья тёплой ладонью с мягким давлением 60 секунд, глядя прямо в глаза.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Погладь интимную зону партнёра поверх белья тёплой ладонью с мягким давлением 60 секунд, глядя прямо в глаза.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Устрой «обмен ролями на 2 минуты»: тот, кто обычно мягче, прямо сейчас берёт партнёра жёстко за подбородок, шею и бёдра и целует первым.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Устрой «обмен ролями на 2 минуты»: тот, кто обычно мягче, прямо сейчас берёт партнёра жёстко за подбородок, шею и бёдра и целует первым.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Сделай партнёру расслабляющий, а затем возбуждающий массаж ягодиц и задней поверхности бёдер, раздвигая ноги в стороны.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Сделай партнёру расслабляющий, а затем возбуждающий массаж ягодиц и задней поверхности бёдер, раздвигая ноги в стороны.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Лягте вдвоём под одно одеяло без верха и устройте 2 минуты слепых прикосновений только губами и руками.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Лягте вдвоём под одно одеяло без верха и устройте 2 минуты слепых прикосновений только губами и руками.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Прижми партнёра бедром к спинке дивана или стене, чуть сдвинь бельё набок и подразни рукой на грани фола 45 секунд.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Прижми партнёра бедром к спинке дивана или стене, чуть сдвинь бельё набок и подразни рукой на грани фола 45 секунд.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Сними с партнёра бельё только с одной стороны или полностью и проведи пальцами по самой линии чувствительной кожи без прямого входа.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Сними с партнёра бельё только с одной стороны или полностью и проведи пальцами по самой линии чувствительной кожи без прямого входа.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Попроси партнёра принять соблазнительную позу на кровати по твоему выбору, 30 секунд просто любуйся телом, а потом набросься с поцелуями.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Попроси партнёра принять соблазнительную позу на кровати по твоему выбору, 30 секунд просто любуйся телом, а потом набросься с поцелуями.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Ляг на партнёра сбоку, перекинь через него ногу и трись внутренней частью бедра о его бедро и пах во время поцелуя.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Ляг на партнёра сбоку, перекинь через него ногу и трись внутренней частью бедра о его бедро и пах во время поцелуя.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Задержи дыхание над кожей чуть ниже пупка партнёра, легко коснись губами и медленно стяни трусы на пару сантиметров вниз.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Задержи дыхание над кожей чуть ниже пупка партнёра, легко коснись губами и медленно стяни трусы на пару сантиметров вниз.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Проведи мягкой тканью (шёлком, футболкой или полотенцем) по обнажённой груди, животу и бёдрам партнёра, чередуя её с поцелуями.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Проведи мягкой тканью (шёлком, футболкой или полотенцем) по обнажённой груди, животу и бёдрам партнёра, чередуя её с поцелуями.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Удерживай партнёра за затылок одной рукой и веди глубокий, влажный поцелуй с языком, пока второй рукой сжимаешь его ягодицы.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Удерживай партнёра за затылок одной рукой и веди глубокий, влажный поцелуй с языком, пока второй рукой сжимаешь его ягодицы.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Сделай партнёру «горячий душ дыханием»: прислонись губами к шее, соску или паху через ткань и выдыхай горячий воздух 30 секунд.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Сделай партнёру «горячий душ дыханием»: прислонись губами к шее, соску или паху через ткань и выдыхай горячий воздух 30 секунд.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Разведи колени партнёра руками, расположись между ними и 1 минуту целуй только живот, бока и линию бикини.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Разведи колени партнёра руками, расположись между ними и 1 минуту целуй только живот, бока и линию бикини.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Попроси партнёра закрыть глаза и тихо комментировать каждое твоё движение в течение 90 секунд, пока ты ласкаешь его грудь и бёдра.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Попроси партнёра закрыть глаза и тихо комментировать каждое твоё движение в течение 90 секунд, пока ты ласкаешь его грудь и бёдра.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Положи голову себе между ног партнёра (поверх или без одежды, без орала на этом уровне — или лёгкое касание сквозь ткань) и дразни дыханием 40 секунд.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Положи голову себе между ног партнёра (поверх или без одежды, без орала на этом уровне — или лёгкое касание сквозь ткань) и дразни дыханием 40 секунд.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Сделай партнёру серию из 5 быстрых укусов и 5 долгих поцелуев вдоль линии талии и тазовых косточек.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Сделай партнёру серию из 5 быстрых укусов и 5 долгих поцелуев вдоль линии талии и тазовых косточек.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Притяни партнёра к себе за ремень, край трусов или талию и прошепчи на ухо прямое описание того, что произойдёт в «горячем» раунде.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Притяни партнёра к себе за ремень, край трусов или талию и прошепчи на ухо прямое описание того, что произойдёт в «горячем» раунде.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Поменяйтесь: закрой глаза сам и позволь партнёру 2 минуты делать с твоим телом любые ласки средней жёсткости.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Поменяйтесь: закрой глаза сам и позволь партнёру 2 минуты делать с твоим телом любые ласки средней жёсткости.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Сделай партнёру массаж внутренней поверхности бёдер тёплыми пальцами, постепенно ускоряя ритм, но не пересекая границу 18+.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Сделай партнёру массаж внутренней поверхности бёдер тёплыми пальцами, постепенно ускоряя ритм, но не пересекая границу 18+.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Прижми тело партнёра к полу, ковру или кровати, зафиксируй оба бедра руками и целуй от ключиц до низа живота.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Прижми тело партнёра к полу, ковру или кровати, зафиксируй оба бедра руками и целуй от ключиц до низа живота.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Потритесь голыми животами и грудью друг о друга в течение 1 минуты с глубокими поцелуями, не используя руки.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Потритесь голыми животами и грудью друг о друга в течение 1 минуты с глубокими поцелуями, не используя руки.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Разверни партнёра спиной к себе, наклони немного вперёд и проведи губами и руками по спине, талии и ягодицам.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Разверни партнёра спиной к себе, наклони немного вперёд и проведи губами и руками по спине, талии и ягодицам.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Дотронься языком до кожи сразу под грудью партнёра и проведи линию вверх к соску и ключице.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Дотронься языком до кожи сразу под грудью партнёра и проведи линию вверх к соску и ключице.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Попроси партнёра положить твои руки туда, где прямо сейчас больше всего не хватает сжатия и тепла.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Попроси партнёра положить твои руки туда, где прямо сейчас больше всего не хватает сжатия и тепла.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Завяжи партнёру глаза, сними одну вещь одежды и дай 1 минуту угадывать, что именно изменилось, одними прикосновениями рук к тебе.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Завяжи партнёру глаза, сними одну вещь одежды и дай 1 минуту угадывать, что именно изменилось, одними прикосновениями рук к тебе.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Сделай партнёру ритмичные круговые поглаживания в области низа живота, от которых сразу становится жарко внутри.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Сделай партнёру ритмичные круговые поглаживания в области низа живота, от которых сразу становится жарко внутри.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Нависни над партнёром вплотную и 45 секунд дразни поцелуями — только касаясь губами на секунду и отстраняясь чуть назад.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Нависни над партнёром вплотную и 45 секунд дразни поцелуями — только касаясь губами на секунду и отстраняясь чуть назад.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Попроси партнёра лечь без белья (или прикрыв пах ладонью) и 1 минуту медленно любуйся и целуй его ноги, талию и грудь.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Попроси партнёра лечь без белья (или прикрыв пах ладонью) и 1 минуту медленно любуйся и целуй его ноги, талию и грудь.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Соедини губы с партнёром в длинном глубоком поцелуе, одновременно проводя ногтями по внутренней стороне его бедра.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Соедини губы с партнёром в длинном глубоком поцелуе, одновременно проводя ногтями по внутренней стороне его бедра.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Возьми партнёра за бёдра и посади на стол или комод, чтобы лица оказались на одном уровне, и целуйтесь 1 минуту.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Возьми партнёра за бёдра и посади на стол или комод, чтобы лица оказались на одном уровне, и целуйтесь 1 минуту.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Проведи ладонью под резинкой трусов по самой верхней границе лобка 30 секунд лёгкими кругами, глядя в глаза.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Проведи ладонью под резинкой трусов по самой верхней границе лобка 30 секунд лёгкими кругами, глядя в глаза.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Скажи партнёру 2 запретные для вас обоих дразнящие фразы вполголоса, плотно прижимаясь всем телом к нему.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Скажи партнёру 2 запретные для вас обоих дразнящие фразы вполголоса, плотно прижимаясь всем телом к нему.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Почувствуйте пульс друг друга вплотную, прижавшись голыми телами в обнимку на кровати на 1 минуту перед жарой.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Почувствуйте пульс друг друга вплотную, прижавшись голыми телами в обнимку на кровати на 1 минуту перед жарой.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Оставь на партнёре минимум одежды и поцелуями покажи, какое именно место следующим перейдёт в полный 18+ режим.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Оставь на партнёре минимум одежды и поцелуями покажи, какое именно место следующим перейдёт в полный 18+ режим.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Сделай партнёру 1 минуту глубоких поцелуев с языком, одновременно сжимая его ягодицы и притягивая вплотную к своему паху.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Сделай партнёру 1 минуту глубоких поцелуев с языком, одновременно сжимая его ягодицы и притягивая вплотную к своему паху.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'MEDIUM', 'Проведи горячими губами вдоль всей внутренней стороны бедра партнёра, оставляя влажный след и лёгкие укусы у самого белья.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'MEDIUM' AND question_text = 'Проведи горячими губами вдоль всей внутренней стороны бедра партнёра, оставляя влажный след и лёгкие укусы у самого белья.'
);

-- HOT
INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Что из нашей прошлой близости до сих пор заставляет тебя мгновенно возбуждаться при одном воспоминании?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Что из нашей прошлой близости до сих пор заставляет тебя мгновенно возбуждаться при одном воспоминании?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Опиши по шагам свою самую смелую сексуальную фантазию со мной, которую мы можем воплотить при встрече.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Опиши по шагам свою самую смелую сексуальную фантазию со мной, которую мы можем воплотить при встрече.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Что я могу написать, сказать в голосовом или показать по камере прямо сейчас, чтобы у тебя возникло острое желание кончить?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Что я могу написать, сказать в голосовом или показать по камере прямо сейчас, чтобы у тебя возникло острое желание кончить?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'От чего на расстоянии у тебя чаще всего возникает желание мастурбировать и какие мысли обо мне добивают быстрее всего?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'От чего на расстоянии у тебя чаще всего возникает желание мастурбировать и какие мысли обо мне добивают быстрее всего?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Расскажи честно, как ты обычно доводишь себя до оргазма, когда думаешь обо мне — с чего начинаешь и на какой фантазии кончаешь?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Расскажи честно, как ты обычно доводишь себя до оргазма, когда думаешь обо мне — с чего начинаешь и на какой фантазии кончаешь?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Тебе больше нравится классический секс в миссионерской позе, сверху или раком — и что именно тебя так цепляет в любимой позе?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Тебе больше нравится классический секс в миссионерской позе, сверху или раком — и что именно тебя так цепляет в любимой позе?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Что тебя больше заводит в позе догги-стайл: глубокое проникновение, шлепки, хватка за бёдра или вид сзади?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Что тебя больше заводит в позе догги-стайл: глубокое проникновение, шлепки, хватка за бёдра или вид сзади?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Какую позу для секса ты считаешь самой откровенной и грязной — ту, в которой крышу сносит быстрее всего?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Какую позу для секса ты считаешь самой откровенной и грязной — ту, в которой крышу сносит быстрее всего?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Есть ли поза, которую ты мечтаешь опробовать со мной при встрече, и как именно всё должно происходить?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Есть ли поза, которую ты мечтаешь опробовать со мной при встрече, и как именно всё должно происходить?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Что тебя заводит сильнее в оральном сексе — делать мне или получать самому, и почему?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Что тебя заводит сильнее в оральном сексе — делать мне или получать самому, и почему?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Опиши идеальный минет: темп, глубина, работа языком и руками, зрительный контакт — что именно доводит до сумасшествия?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Опиши идеальный минет: темп, глубина, работа языком и руками, зрительный контакт — что именно доводит до сумасшествия?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Опиши идеальный куни: на чём нужно сосредоточиться языком и губами, какой ритм выбрать и какие прикосновения добавить?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Опиши идеальный куни: на чём нужно сосредоточиться языком и губами, какой ритм выбрать и какие прикосновения добавить?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Как тебе больше нравится кончать после оральных ласк или секса — и что для тебя самое горячее в моменте оргазма?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Как тебе больше нравится кончать после оральных ласк или секса — и что для тебя самое горячее в моменте оргазма?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Возбуждает ли тебя грязный разговор прямо во время траха, и какие слова или команды от меня звучат для тебя максимально горячо?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Возбуждает ли тебя грязный разговор прямо во время траха, и какие слова или команды от меня звучат для тебя максимально горячо?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Хочется ли тебе иногда жёсткого доминирования в постели — с прижиманием к кровати, удержанием рук или лёгким придушиванием?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Хочется ли тебе иногда жёсткого доминирования в постели — с прижиманием к кровати, удержанием рук или лёгким придушиванием?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Как ты относишься к игрушкам или вибраторам во время секса вдвоём или по видеосвязи на расстоянии?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Как ты относишься к игрушкам или вибраторам во время секса вдвоём или по видеосвязи на расстоянии?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Хотелось бы тебе заняться сексом где-нибудь, где есть риск, что нас могут услышать или почти увидеть? Где именно?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Хотелось бы тебе заняться сексом где-нибудь, где есть риск, что нас могут услышать или почти увидеть? Где именно?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Какой наш секс на расстоянии по видео или телефону был бы для тебя самым горячим — что бы мы делали одновременно?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Какой наш секс на расстоянии по видео или телефону был бы для тебя самым горячим — что бы мы делали одновременно?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Что тебе нравится делать с членом или вагиной партнёра руками и ртом до того, как начнётся сам секс?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Что тебе нравится делать с членом или вагиной партнёра руками и ртом до того, как начнётся сам секс?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Нравится ли тебе, когда во время позы сверху партнёр полностью контролирует ритм, или когда второй помогает снизу и держит за талию?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Нравится ли тебе, когда во время позы сверху партнёр полностью контролирует ритм, или когда второй помогает снизу и держит за талию?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Какой у тебя рекорд или идеальный сценарий по количеству заходов за одну ночь — и чем хочется заполнять паузы между ними?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Какой у тебя рекорд или идеальный сценарий по количеству заходов за одну ночь — и чем хочется заполнять паузы между ними?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Возбуждает ли тебя лёгкая грубость во время секса — шлепки, укусы, царапины, тяга за волосы? Где грань, за которой уже перебор?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Возбуждает ли тебя лёгкая грубость во время секса — шлепки, укусы, царапины, тяга за волосы? Где грань, за которой уже перебор?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Опиши в деталях, как выглядит мой оргазм со стороны и что ты чувствуешь в эту секунду.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Опиши в деталях, как выглядит мой оргазм со стороны и что ты чувствуешь в эту секунду.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Есть ли у тебя фетиш или триггер на конкретную часть тела, одежду или действие, от которого мгновенно встаёт или всё внутри сжимается?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Есть ли у тебя фетиш или триггер на конкретную часть тела, одежду или действие, от которого мгновенно встаёт или всё внутри сжимается?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Что бы ты выбрал прямо сейчас: долгий жёсткий трах до изнеможения или неторопливый, вязкий секс с перерывами на оральные ласки?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Что бы ты выбрал прямо сейчас: долгий жёсткий трах до изнеможения или неторопливый, вязкий секс с перерывами на оральные ласки?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Какую сцену 18+ с нашим участием ты прокручиваешь в голове чаще всего, когда особенно хочется трахаться?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Какую сцену 18+ с нашим участием ты прокручиваешь в голове чаще всего, когда особенно хочется трахаться?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Как ты относишься к сексу перед зеркалом, чтобы видеть, как двигаются наши тела и как мы выглядим в процессе?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Как ты относишься к сексу перед зеркалом, чтобы видеть, как двигаются наши тела и как мы выглядим в процессе?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Если бы мы могли прямо сейчас телепортироваться друг к другу ровно на один час только ради секса — что бы мы успели сделать?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Если бы мы могли прямо сейчас телепортироваться друг к другу ровно на один час только ради секса — что бы мы успели сделать?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Куда для тебя самое горячее, когда парень кончает: в рот, на лицо, на грудь, на живот или внутрь — и почему именно туда?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Куда для тебя самое горячее, когда парень кончает: в рот, на лицо, на грудь, на живот или внутрь — и почему именно туда?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Как ты относишься к тому, чтобы кончить в рот и проглотить сперму — возбуждает ли сама мысль, вкус или реакция партнёра?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Как ты относишься к тому, чтобы кончить в рот и проглотить сперму — возбуждает ли сама мысль, вкус или реакция партнёра?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Возбуждает ли тебя идея окончания прямо на лицо (камшот), чтобы сперма осталась на губах и коже, пока вы смотрите друг другу в глаза?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Возбуждает ли тебя идея окончания прямо на лицо (камшот), чтобы сперма осталась на губах и коже, пока вы смотрите друг другу в глаза?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Что тебе нравится больше во время глубокого минета: когда партнёр сам задаёт ритм и берёт член глубоко в горло, или когда его слегка направляют за голову?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Что тебе нравится больше во время глубокого минета: когда партнёр сам задаёт ритм и берёт член глубоко в горло, или когда его слегка направляют за голову?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Нравится ли тебе, когда слюны при минете много и всё становится максимально мокрым и грязным, или предпочитаешь более аккуратный темп?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Нравится ли тебе, когда слюны при минете много и всё становится максимально мокрым и грязным, или предпочитаешь более аккуратный темп?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Что тебя сильнее заводит при куни: когда вылизывают клитор быстрыми движениями, когда сосут половые губы или когда одновременно добавляют пальцы внутрь?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Что тебя сильнее заводит при куни: когда вылизывают клитор быстрыми движениями, когда сосут половые губы или когда одновременно добавляют пальцы внутрь?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Насколько сильно тебя заводит поза 69 — нравится ли концентрироваться одновременно на члене и на киске, или лучше получать кайф по очереди?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Насколько сильно тебя заводит поза 69 — нравится ли концентрироваться одновременно на члене и на киске, или лучше получать кайф по очереди?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Возбуждает ли тебя фейс-ситтинг (когда девушка садится лицом на рот) и как долго хочется, чтобы он длился перед сексом?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Возбуждает ли тебя фейс-ситтинг (когда девушка садится лицом на рот) и как долго хочется, чтобы он длился перед сексом?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Насколько тебе нравится, когда киска максимально мокрая, и заводит ли тебя вкус и запах собственной или партнёрской смазки на губах и пальцах?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Насколько тебе нравится, когда киска максимально мокрая, и заводит ли тебя вкус и запах собственной или партнёрской смазки на губах и пальцах?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Как ты относишься к тому, чтобы трахаться несколько раз подряд, не вытираясь, или продолжать минет/дрочку сразу после первого оргазма?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Как ты относишься к тому, чтобы трахаться несколько раз подряд, не вытираясь, или продолжать минет/дрочку сразу после первого оргазма?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Хочется ли тебе попробовать секс с игрушкой внутри киски или анала одновременно с обычным трахом или минетом?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Хочется ли тебе попробовать секс с игрушкой внутри киски или анала одновременно с обычным трахом или минетом?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Как ты относишься к ласкам анала языком, пальцем или к анальному сексу — это твоё «да», «только аккуратно» или «хочу попробовать»?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Как ты относишься к ласкам анала языком, пальцем или к анальному сексу — это твоё «да», «только аккуратно» или «хочу попробовать»?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Что для тебя самое грязное и заводное в звуках во время минета или куни — чавканье, стоны, сбившееся дыхание или грязные комментарии?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Что для тебя самое грязное и заводное в звуках во время минета или куни — чавканье, стоны, сбившееся дыхание или грязные комментарии?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Нравится ли тебе дрочить прямо на сперму или на влажную киску партнёра после финала, или смотреть, как партнёр кончает у тебя на глазах без прикосновений?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Нравится ли тебе дрочить прямо на сперму или на влажную киску партнёра после финала, или смотреть, как партнёр кончает у тебя на глазах без прикосновений?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Что бы ты хотел услышать от меня в ту самую секунду, когда чувствуешь, что вот-вот кончишь?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Что бы ты хотел услышать от меня в ту самую секунду, когда чувствуешь, что вот-вот кончишь?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Какой самый откровенный и грязный кружочек или видео в Telegram ты хотел бы получить от меня сегодня ночью?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Какой самый откровенный и грязный кружочек или видео в Telegram ты хотел бы получить от меня сегодня ночью?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Какой самый горячий наш секс из прошлого ты до сих пор пересматриваешь в голове, когда дрочишь или трогаешь себя?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Какой самый горячий наш секс из прошлого ты до сих пор пересматриваешь в голове, когда дрочишь или трогаешь себя?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Вспомни самый грязный и влажный минет между нами — что именно в нём снесло крышу сильнее всего?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Вспомни самый грязный и влажный минет между нами — что именно в нём снесло крышу сильнее всего?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Вспомни момент, когда куни довёл до трясущихся ног — сколько раз тогда получилось кончить и что делал язык?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Вспомни момент, когда куни довёл до трясущихся ног — сколько раз тогда получилось кончить и что делал язык?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Какая наша совместная ночь запомнилась тем, что кровать буквально ходила ходуном — опиши самые яркие 30 секунд из неё.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Какая наша совместная ночь запомнилась тем, что кровать буквально ходила ходуном — опиши самые яркие 30 секунд из неё.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'О чём ты думаешь в первую очередь, когда вспоминаешь, как я двигаюсь на тебе или под тобой в полном экстазе?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'О чём ты думаешь в первую очередь, когда вспоминаешь, как я двигаюсь на тебе или под тобой в полном экстазе?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Что тебе нравится больше: когда парень трахает рот резкими толчками (фейсфакинг) или когда партнёр сам медленно насаживается на член до упора?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Что тебе нравится больше: когда парень трахает рот резкими толчками (фейсфакинг) или когда партнёр сам медленно насаживается на член до упора?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Нравится ли тебе, когда во время минета член упирается глубоко в горло и выступают слёзы от глубины?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Нравится ли тебе, когда во время минета член упирается глубоко в горло и выступают слёзы от глубины?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Заводит ли тебя, когда партнёр не выпускает член изо рта после окончания и вылизывает его до последней капли спермы?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Заводит ли тебя, когда партнёр не выпускает член изо рта после окончания и вылизывает его до последней капли спермы?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Какой момент при окончании в рот тебя возбуждает сильнее: первые горячие толчки спермы на язык или когда партнёр показывает рот перед тем, как проглотить?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Какой момент при окончании в рот тебя возбуждает сильнее: первые горячие толчки спермы на язык или когда партнёр показывает рот перед тем, как проглотить?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Куда на лицо тебе кажется самым пошлым и горячим кончить — прямо на губы и язык, на щёки или чтобы сперма стекала по подбородку и груди?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Куда на лицо тебе кажется самым пошлым и горячим кончить — прямо на губы и язык, на щёки или чтобы сперма стекала по подбородку и груди?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Возбуждает ли тебя идея, чтобы парень кончил на грудь, а потом размазать сперму ладонями или слизать её вместе?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Возбуждает ли тебя идея, чтобы парень кончил на грудь, а потом размазать сперму ладонями или слизать её вместе?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Что тебя заводит сильнее: кончить глубоко внутрь киски и лежать так не вынимая, или вытащить в последний момент и залить живот, попу или лицо?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Что тебя заводит сильнее: кончить глубоко внутрь киски и лежать так не вынимая, или вытащить в последний момент и залить живот, попу или лицо?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Как ты относишься к кримпаю (окончанию внутрь), чтобы потом сперма медленно вытекала из киски?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Как ты относишься к кримпаю (окончанию внутрь), чтобы потом сперма медленно вытекала из киски?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Заводит ли тебя идея после того, как парень кончил в киску, сразу продолжить куни или пальцами втирать сперму внутрь?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Заводит ли тебя идея после того, как парень кончил в киску, сразу продолжить куни или пальцами втирать сперму внутрь?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Нравится ли тебе минет сразу после обычного секса, чтобы на члене смешались твоя смазка и слюна?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Нравится ли тебе минет сразу после обычного секса, чтобы на члене смешались твоя смазка и слюна?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Что ты чувствуешь от идеи поцелуя сразу после того, как парень кончил в рот или после долгого куни с мокрыми губами?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Что ты чувствуешь от идеи поцелуя сразу после того, как парень кончил в рот или после долгого куни с мокрыми губами?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Какой ритм куни сводит с ума быстрее всего: широкие медленные проходы языком снизу вверх или точечная быстрая вибрация прямо по клитору?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Какой ритм куни сводит с ума быстрее всего: широкие медленные проходы языком снизу вверх или точечная быстрая вибрация прямо по клитору?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Нравится ли тебе куни в позе раком, когда ягодицы разведены руками и язык достаёт сразу и до клитора, и глубже?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Нравится ли тебе куни в позе раком, когда ягодицы разведены руками и язык достаёт сразу и до клитора, и глубже?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Возбуждает ли тебя, когда во время куни партнёр откровенно смотрит снизу вверх прямо в глаза и не останавливается, пока ты не кончишь?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Возбуждает ли тебя, когда во время куни партнёр откровенно смотрит снизу вверх прямо в глаза и не останавливается, пока ты не кончишь?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Насколько сильно заводит, когда девушка сама прижимает голову партнёра к своей киске и трётся об лицо в нужном ей ритме?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Насколько сильно заводит, когда девушка сама прижимает голову партнёра к своей киске и трётся об лицо в нужном ей ритме?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Что тебе нравится больше: когда во время минета руки плотно обхватывают основание члена и гладят яйца, или когда пальцы сжимают бёдра партнёра?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Что тебе нравится больше: когда во время минета руки плотно обхватывают основание члена и гладят яйца, или когда пальцы сжимают бёдра партнёра?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Заводит ли тебя, когда член трут о губы, щёки и грудь ещё до того, как взять его в рот или войти?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Заводит ли тебя, когда член трут о губы, щёки и грудь ещё до того, как взять его в рот или войти?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Какая пошлая фраза перед тем, как встать на колени для минета, заводит тебя с полуслова?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Какая пошлая фраза перед тем, как встать на колени для минета, заводит тебя с полуслова?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Что для тебя круче в миссионерской позе: когда ноги закинуты на плечи для максимально глубокого проникновения или когда тела прижаты вплотную и можно целоваться?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Что для тебя круче в миссионерской позе: когда ноги закинуты на плечи для максимально глубокого проникновения или когда тела прижаты вплотную и можно целоваться?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Возбуждает ли тебя в миссионерской позе, когда под поясницу подкладывают подушку, чтобы член входил под другим углом и задевал самые чувствительные точки?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Возбуждает ли тебя в миссионерской позе, когда под поясницу подкладывают подушку, чтобы член входил под другим углом и задевал самые чувствительные точки?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Насколько глубоко и жёстко тебе хочется в позе раком — когда слышны громкие шлепки бёдер о попу и член входит до самого основания?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Насколько глубоко и жёстко тебе хочется в позе раком — когда слышны громкие шлепки бёдер о попу и член входит до самого основания?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Нравится ли тебе в позе догги-стайл, когда партнёр тянет за волосы назад, выгибая спину, или крепко сжимает шею одной рукой?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Нравится ли тебе в позе догги-стайл, когда партнёр тянет за волосы назад, выгибая спину, или крепко сжимает шею одной рукой?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Что заводит сильнее в позе раком: когда одна рука держит за талию, а другая шлёпает по ягодицам или ласкает клитор в такт толчкам?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Что заводит сильнее в позе раком: когда одна рука держит за талию, а другая шлёпает по ягодицам или ласкает клитор в такт толчкам?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Как ты относишься к позе «сплющенный догги» (лёжа на животе с приподнятым тазом), когда вход кажется максимально тесным?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Как ты относишься к позе «сплющенный догги» (лёжа на животе с приподнятым тазом), когда вход кажется максимально тесным?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Что тебе больше нравится в позе наездницы: быстрые скачки вверх-вниз или плотное трение клитором о лобок круговыми движениями?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Что тебе больше нравится в позе наездницы: быстрые скачки вверх-вниз или плотное трение клитором о лобок круговыми движениями?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Возбуждает ли тебя обратная наездница (спиной к лицу партнёра), когда полностью видна попа, вход члена и можно шлёпать по ягодицам?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Возбуждает ли тебя обратная наездница (спиной к лицу партнёра), когда полностью видна попа, вход члена и можно шлёпать по ягодицам?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Нравится ли тебе секс стоя — например, когда одну ногу закидывают на талию или прижимают девушку спиной к стене?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Нравится ли тебе секс стоя — например, когда одну ногу закидывают на талию или прижимают девушку спиной к стене?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Хотелось бы тебе, чтобы парень поднял девушку на руки и трахал на весу у стены — и как долго вы бы так выдержали?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Хотелось бы тебе, чтобы парень поднял девушку на руки и трахал на весу у стены — и как долго вы бы так выдержали?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Какая поза с края кровати или на кухонном столе тебя заводит больше всего, когда один стоит на ногах, а второй лежит на самом краю?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Какая поза с края кровати или на кухонном столе тебя заводит больше всего, когда один стоит на ногах, а второй лежит на самом краю?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Заводит ли тебя секс в душе или ванной с мокрыми телами, когда скользит кожа и пар мешает дышать?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Заводит ли тебя секс в душе или ванной с мокрыми телами, когда скользит кожа и пар мешает дышать?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Хочется ли тебе попробовать позу, где оба видят проникновение крупным планом — например, сбоку, сидя вплотную или перед большим зеркалом?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Хочется ли тебе попробовать позу, где оба видят проникновение крупным планом — например, сбоку, сидя вплотную или перед большим зеркалом?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Опиши, какая наша прошлая встреча закончилась самым жёстким трахом, после которого болели ноги или срывался голос.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Опиши, какая наша прошлая встреча закончилась самым жёстким трахом, после которого болели ноги или срывался голос.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Вспомни наш самый неожиданный быстрый трах (квики) — где он был и что сделало его таким острым?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Вспомни наш самый неожиданный быстрый трах (квики) — где он был и что сделало его таким острым?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Что тебе хочется сделать со мной в первую минуту, как закроется входная дверь при встрече — даже не доходя до спальни?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Что тебе хочется сделать со мной в первую минуту, как закроется входная дверь при встрече — даже не доходя до спальни?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Если бы у нас была целая ночь без сна, сколько раз ты бы хотел трахаться и в каких позах по очереди?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Если бы у нас была целая ночь без сна, сколько раз ты бы хотел трахаться и в каких позах по очереди?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Насколько сильно тебя заводит утренний сонный секс — когда только открыли глаза, ещё в полудреме, без лишних слов сразу вставить член в мокрую киску?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Насколько сильно тебя заводит утренний сонный секс — когда только открыли глаза, ещё в полудреме, без лишних слов сразу вставить член в мокрую киску?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Нравится ли тебе, когда парень будит партнёршу ласками руками, куни или утренним стояком, который трётся о попу в позе ложки?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Нравится ли тебе, когда парень будит партнёршу ласками руками, куни или утренним стояком, который трётся о попу в позе ложки?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Что тебя сильнее возбуждает в сексе сбоку (в позе ложки): нежный ленивый темп или когда одну ногу поднимают и начинают трахать резко?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Что тебя сильнее возбуждает в сексе сбоку (в позе ложки): нежный ленивый темп или когда одну ногу поднимают и начинают трахать резко?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Как ты относишься к двойной стимуляции руками — например, один или два пальца в киску и одновременно лёгкая ласка попки вокруг или внутри?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Как ты относишься к двойной стимуляции руками — например, один или два пальца в киску и одновременно лёгкая ласка попки вокруг или внутри?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Возбуждает ли тебя мысль о сквирте или о том, чтобы довести партнёршу до такой разрядки, когда простынь насквозь мокрая?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Возбуждает ли тебя мысль о сквирте или о том, чтобы довести партнёршу до такой разрядки, когда простынь насквозь мокрая?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Что тебя больше всего возбуждает в голосе партнёра на аудио или в голосовом сообщении, когда вы дрочите друг для друга?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Что тебя больше всего возбуждает в голосе партнёра на аудио или в голосовом сообщении, когда вы дрочите друг для друга?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Какой самый пошлый сценарий секстинга с голосовыми заводит тебя на расстоянии сильнее любых фото?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Какой самый пошлый сценарий секстинга с голосовыми заводит тебя на расстоянии сильнее любых фото?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Если я прямо сейчас попрошу тебя раздеться и записать видео, как ты трогаешь себя и шепчешь моё имя, что именно ты сделаешь в кадре?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Если я прямо сейчас попрошу тебя раздеться и записать видео, как ты трогаешь себя и шепчешь моё имя, что именно ты сделаешь в кадре?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Что ты хочешь видеть на фото или видео от меня чаще всего: крупный план киски/члена, момент мастурбации, попку раком или лицо в момент оргазма?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Что ты хочешь видеть на фото или видео от меня чаще всего: крупный план киски/члена, момент мастурбации, попку раком или лицо в момент оргазма?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Насколько сильно тебя заводит, когда партнёр присылает фото возбуждённой киски или стоячего члена посреди рабочего дня с подписью «хочу тебя прямо сейчас»?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Насколько сильно тебя заводит, когда партнёр присылает фото возбуждённой киски или стоячего члена посреди рабочего дня с подписью «хочу тебя прямо сейчас»?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Если бы мы сейчас дрочили по видеосвязи одновременно, что бы ты приказал мне делать, чтобы кончить вместе со мной на счёт три?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Если бы мы сейчас дрочили по видеосвязи одновременно, что бы ты приказал мне делать, чтобы кончить вместе со мной на счёт три?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Заводит ли тебя мысль о том, чтобы записать совместное хоум-видео только для нас двоих — и пересматривать его на расстоянии во время дрочки?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Заводит ли тебя мысль о том, чтобы записать совместное хоум-видео только для нас двоих — и пересматривать его на расстоянии во время дрочки?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Какой наш момент из старых фото или интимных переписок до сих пор поднимает возбуждение за пару секунд?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Какой наш момент из старых фото или интимных переписок до сих пор поднимает возбуждение за пару секунд?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Какие именно грязные слова о твоём теле («мокрая киска», «твёрдый член», «моя шлюшка», «кончи для меня» и т.п.) заводят тебя сильнее всего, а какие вообще не нравятся?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Какие именно грязные слова о твоём теле («мокрая киска», «твёрдый член», «моя шлюшка», «кончи для меня» и т.п.) заводят тебя сильнее всего, а какие вообще не нравятся?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Нравится ли тебе, когда во время жёсткого секса тебя называют пошлыми прозвищами или отдают прямые команды вроде «встань раком», «возьми в рот», «смотри на меня»?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Нравится ли тебе, когда во время жёсткого секса тебя называют пошлыми прозвищами или отдают прямые команды вроде «встань раком», «возьми в рот», «смотри на меня»?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Возбуждает ли тебя ролевая игра в начальника/подчинённую, незнакомцев в отеле или строгую пару без запретов?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Возбуждает ли тебя ролевая игра в начальника/подчинённую, незнакомцев в отеле или строгую пару без запретов?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Как ты относишься к лёгкой связке рук ремнём, верёвкой или наручниками, чтобы полностью отдаться партнёру без права пошевелиться?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Как ты относишься к лёгкой связке рук ремнём, верёвкой или наручниками, чтобы полностью отдаться партнёру без права пошевелиться?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Хочется ли тебе попробовать повязку на глаза во время минета, куни или секса, чтобы чувствовать только язык, руки и толчки?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Хочется ли тебе попробовать повязку на глаза во время минета, куни или секса, чтобы чувствовать только язык, руки и толчки?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Насколько сильно заводит момент, когда один из нас оставляет засосы, следы от шлепков на попе или царапины на спине?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Насколько сильно заводит момент, когда один из нас оставляет засосы, следы от шлепков на попе или царапины на спине?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Любишь ли ты кусать или когда тебя прикусывают за шею, соски, внутреннюю сторону бедра или ягодицы прямо перед оргазмом?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Любишь ли ты кусать или когда тебя прикусывают за шею, соски, внутреннюю сторону бедра или ягодицы прямо перед оргазмом?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Что тебе нравится делать с сосками партнёра — посасывать, прикусывать, сжимать или дразнить холодным/горячим?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Что тебе нравится делать с сосками партнёра — посасывать, прикусывать, сжимать или дразнить холодным/горячим?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Возбуждает ли тебя, когда парень прижимает девушку лицом в подушку в позе раком и трахает сзади в полном доминировании?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Возбуждает ли тебя, когда парень прижимает девушку лицом в подушку в позе раком и трахает сзади в полном доминировании?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'А наоборот — заводит ли тебя, когда девушка полностью доминирует: связывает, садится на лицо, диктует ритм и запрещает кончать без разрешения?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'А наоборот — заводит ли тебя, когда девушка полностью доминирует: связывает, садится на лицо, диктует ритм и запрещает кончать без разрешения?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Как ты относишься к эджингу (доведению до самого края оргазма и резкой остановке несколько раз подряд), чтобы потом кончить в разы сильнее?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Как ты относишься к эджингу (доведению до самого края оргазма и резкой остановке несколько раз подряд), чтобы потом кончить в разы сильнее?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Что тебя возбуждает больше: быстрый, животный оргазм за 5 минут или долгий марафон на 40–60 минут с постоянной сменой поз?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Что тебя возбуждает больше: быстрый, животный оргазм за 5 минут или долгий марафон на 40–60 минут с постоянной сменой поз?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Насколько важна для тебя смазка — нравится ли использовать лубрикант или слюну, чтобы всё хлюпало и скользило на максимум?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Насколько важна для тебя смазка — нравится ли использовать лубрикант или слюну, чтобы всё хлюпало и скользило на максимум?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Заводит ли тебя момент, когда партнёр плюёт на член или на киску прямо перед тем, как войти или начать дрочить?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Заводит ли тебя момент, когда партнёр плюёт на член или на киску прямо перед тем, как войти или начать дрочить?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Что тебе кажется самым сексуальным в том, как я раздеваюсь или снимаю нижнее бельё перед сексом?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Что тебе кажется самым сексуальным в том, как я раздеваюсь или снимаю нижнее бельё перед сексом?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Нравится ли тебе рвать или сдвигать в сторону трусики или чулки прямо во время секса, не снимая их полностью?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Нравится ли тебе рвать или сдвигать в сторону трусики или чулки прямо во время секса, не снимая их полностью?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Какая одежда в постели заводит сильнее, чем полное обнажение — чулки, кружевные трусики, короткая юбка без белья или твоя футболка на голом теле?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Какая одежда в постели заводит сильнее, чем полное обнажение — чулки, кружевные трусики, короткая юбка без белья или твоя футболка на голом теле?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Возбуждает ли тебя секс в машине на заднем сиденье или на безлюдной парковке ночью?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Возбуждает ли тебя секс в машине на заднем сиденье или на безлюдной парковке ночью?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Хотелось бы тебе заняться сексом на балконе, в лифте, примерочной или туалете клуба/ресторана на адреналине?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Хотелось бы тебе заняться сексом на балконе, в лифте, примерочной или туалете клуба/ресторана на адреналине?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Что тебя больше заводит: когда во время секса тихо и нужно сдерживать стоны, чтобы никто не услышал, или когда можно кричать в голос?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Что тебя больше заводит: когда во время секса тихо и нужно сдерживать стоны, чтобы никто не услышал, или когда можно кричать в голос?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Как ты относишься к тому, чтобы девушка мастурбировала себе на клиторе пальцами или вибратором прямо во время секса в миссионерской или раком?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Как ты относишься к тому, чтобы девушка мастурбировала себе на клиторе пальцами или вибратором прямо во время секса в миссионерской или раком?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Заводит ли тебя анальная пробка во время обычного вагинального секса или минета?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Заводит ли тебя анальная пробка во время обычного вагинального секса или минета?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Как тебе идея: один делает минет или куни, а второй в это время гладит, шлёпает или снимает крупным планом?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Как тебе идея: один делает минет или куни, а второй в это время гладит, шлёпает или снимает крупным планом?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Что для тебя круче после долгой разлуки: сразу жёстко трахнуться, едва зайдя в комнату, или сначала полчаса вылизывать и дразнить друг друга?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Что для тебя круче после долгой разлуки: сразу жёстко трахнуться, едва зайдя в комнату, или сначала полчаса вылизывать и дразнить друг друга?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Вспомни позу, в которой ты кончал со мной ярче всего — что мы тогда делали руками и губами в последние секунды?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Вспомни позу, в которой ты кончал со мной ярче всего — что мы тогда делали руками и губами в последние секунды?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Есть ли у тебя тайное желание, связанное с моей попой (массаж, поцелуи ягодиц, римминг, палец или секс) — о котором хочется рассказать честно?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Есть ли у тебя тайное желание, связанное с моей попой (массаж, поцелуи ягодиц, римминг, палец или секс) — о котором хочется рассказать честно?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Насколько тебя возбуждает мысль, чтобы я кончил тебе прямо в руку, а потом мы продолжили ласки с этой спермой?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Насколько тебя возбуждает мысль, чтобы я кончил тебе прямо в руку, а потом мы продолжили ласки с этой спермой?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Нравится ли тебе, когда при сексе сзади партнёр раздвигает ягодицы руками, чтобы видеть, как член входит и выходит из мокрой киски?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Нравится ли тебе, когда при сексе сзади партнёр раздвигает ягодицы руками, чтобы видеть, как член входит и выходит из мокрой киски?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Что тебя заводит больше в позе «лодочка» или на коленях лицом к лицу: возможность глубоко целоваться, держать за попу и задавать общий темп?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Что тебя заводит больше в позе «лодочка» или на коленях лицом к лицу: возможность глубоко целоваться, держать за попу и задавать общий темп?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Как тебе идея секса на краю стола или дивана, когда можно одновременно трахать, целовать грудь и сжимать горло?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Как тебе идея секса на краю стола или дивана, когда можно одновременно трахать, целовать грудь и сжимать горло?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Что возбуждает тебя сильнее: вид того, как с члена капает предэякулят перед входом, или вид того, как киска блестит и набухает от желания?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Что возбуждает тебя сильнее: вид того, как с члена капает предэякулят перед входом, или вид того, как киска блестит и набухает от желания?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Насколько откровенно ты хочешь, чтобы мы общались о сексе на расстоянии — каждый день с грязными подробностями или оставляя на самые жаркие вечера?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Насколько откровенно ты хочешь, чтобы мы общались о сексе на расстоянии — каждый день с грязными подробностями или оставляя на самые жаркие вечера?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Опиши, что именно ты хочешь сделать со мной языком, руками и членом/киской, если у нас не будет никаких запретов целую ночь.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Опиши, что именно ты хочешь сделать со мной языком, руками и членом/киской, если у нас не будет никаких запретов целую ночь.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Какая самая смелая вещь, которую ты хотел бы услышать, что я сделал сам с собой, думая о тебе вчера или сегодня?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Какая самая смелая вещь, которую ты хотел бы услышать, что я сделал сам с собой, думая о тебе вчера или сегодня?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Что тебя заводит больше в минете стоя на коленях перед кроватью или стеной — ощущение власти, угол проникновения или взгляд снизу?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Что тебя заводит больше в минете стоя на коленях перед кроватью или стеной — ощущение власти, угол проникновения или взгляд снизу?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Нравится ли тебе, когда во время куни партнёр чередует быстрый темп с моментами, когда просто мягко сосёт и дышит прямо на мокрую киску?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Нравится ли тебе, когда во время куни партнёр чередует быстрый темп с моментами, когда просто мягко сосёт и дышит прямо на мокрую киску?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Что для тебя самое горячее после того, как оба кончили: остаться в обнимку голыми и пойти на второй заход через 15 минут или сразу устроить грязный душ вдвоём?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Что для тебя самое горячее после того, как оба кончили: остаться в обнимку голыми и пойти на второй заход через 15 минут или сразу устроить грязный душ вдвоём?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Хотелось бы тебе попробовать секс с небольшим контролем дыхания или шлепками по внутренней стороне бёдер прямо перед финалом?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Хотелось бы тебе попробовать секс с небольшим контролем дыхания или шлепками по внутренней стороне бёдер прямо перед финалом?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Что в твоём теле сейчас наиболее чувствительно и от какого прикосновения в первые же секунды у тебя срывает крышу?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Что в твоём теле сейчас наиболее чувствительно и от какого прикосновения в первые же секунды у тебя срывает крышу?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Если бы прямо сейчас я оказался в твоей постели совершенно голым и возбуждённым — с какого места ты бы начал лизать или целовать в первую очередь?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Если бы прямо сейчас я оказался в твоей постели совершенно голым и возбуждённым — с какого места ты бы начал лизать или целовать в первую очередь?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Как ты относишься к сексу под включённое порно на фоне — заводит ли это дополнительно или предпочитаешь концентрироваться только на нас?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Как ты относишься к сексу под включённое порно на фоне — заводит ли это дополнительно или предпочитаешь концентрироваться только на нас?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Какой жанр или сцена в порно для взрослых совпадает с твоими реальными желаниями в нашей постели больше всего?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Какой жанр или сцена в порно для взрослых совпадает с твоими реальными желаниями в нашей постели больше всего?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Возбуждает ли тебя идея, чтобы девушка села сверху, сама взяла член и направила его внутрь, не отводя взгляд от твоих глаз?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Возбуждает ли тебя идея, чтобы девушка села сверху, сама взяла член и направила его внутрь, не отводя взгляд от твоих глаз?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Что тебе кажется самым развратным из того, что мы уже делали в постели вдвоём?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Что тебе кажется самым развратным из того, что мы уже делали в постели вдвоём?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'А что самое развратное мы ещё ни разу не делали, но ты уверен, что обоим это дико зайдёт?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'А что самое развратное мы ещё ни разу не делали, но ты уверен, что обоим это дико зайдёт?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Заводит ли тебя мысль о том, чтобы весь вечер ходить дома без трусов под одеждой, зная, что в любой момент можно нагнуться или раздвинуть ноги?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Заводит ли тебя мысль о том, чтобы весь вечер ходить дома без трусов под одеждой, зная, что в любой момент можно нагнуться или раздвинуть ноги?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Нравится ли тебе, когда парень аккуратно тянет член до самого выхода и резко вколачивает обратно на всю длину?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Нравится ли тебе, когда парень аккуратно тянет член до самого выхода и резко вколачивает обратно на всю длину?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Что тебя возбуждает сильнее всего в самом моменте оргазма партнёра: дрожь бедер, сжатие мышц внутри, выражение лица или громкий стон?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Что тебя возбуждает сильнее всего в самом моменте оргазма партнёра: дрожь бедер, сжатие мышц внутри, выражение лица или громкий стон?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Опиши свой идеальный «грязный вечер на расстоянии» прямо сегодня: с какого фото начнём, какие голосовые запишем и чем каждый кончит.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Опиши свой идеальный «грязный вечер на расстоянии» прямо сегодня: с какого фото начнём, какие голосовые запишем и чем каждый кончит.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Что ты хочешь, чтобы я сделал с тобой первым делом при встрече — вылизать до дрожи, взять в рот до упора или сразу поставить раком и трахнуть без прелюдий?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Что ты хочешь, чтобы я сделал с тобой первым делом при встрече — вылизать до дрожи, взять в рот до упора или сразу поставить раком и трахнуть без прелюдий?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Если бы твоё тело сейчас было полностью в моём распоряжении, что бы ты прошептал мне на ухо: «делай со мной всё что хочешь» или конкретную пошлую команду?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Если бы твоё тело сейчас было полностью в моём распоряжении, что бы ты прошептал мне на ухо: «делай со мной всё что хочешь» или конкретную пошлую команду?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Что тебя заводит сильнее, когда сперма остаётся внутри киски: ощущение тепла, вид капель на бёдрах или сам факт, что всё произошло без защиты и тормозов?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Что тебя заводит сильнее, когда сперма остаётся внутри киски: ощущение тепла, вид капель на бёдрах или сам факт, что всё произошло без защиты и тормозов?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'intimate_night', 'HOT', 'Какую нашу самую пошлую ночь ты хотел бы повторить ровно один в один, только ещё дольше, громче и с финалом прямо на лицо или в рот?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'intimate_night' AND level = 'HOT' AND question_text = 'Какую нашу самую пошлую ночь ты хотел бы повторить ровно один в один, только ещё дольше, громче и с финалом прямо на лицо или в рот?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Долгий глубокий минет с обильной слюной, зрительным контактом и финалом прямо в рот', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Долгий глубокий минет с обильной слюной, зрительным контактом и финалом прямо в рот'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Окончание прямо на лицо (камшот), на губы и грудь с поцелуями сразу после финала', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Окончание прямо на лицо (камшот), на губы и грудь с поцелуями сразу после финала'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Фейс-ситтинг без ограничений по времени, пока партнёрша не кончит прямо на лице', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Фейс-ситтинг без ограничений по времени, пока партнёрша не кончит прямо на лице'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Жёсткий секс раком (догги-стайл) с громкими шлепками по попе и тягой за волосы', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Жёсткий секс раком (догги-стайл) с громкими шлепками по попе и тягой за волосы'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Секс в позе 69 до одновременного или поочередного доведения друг друга языком до оргазма', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Секс в позе 69 до одновременного или поочередного доведения друг друга языком до оргазма'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Кримпай — кончить глубоко внутрь киски без резинки и продолжать двигаться, пока сперма не начнёт вытекать', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Кримпай — кончить глубоко внутрь киски без резинки и продолжать двигаться, пока сперма не начнёт вытекать'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Минет сразу после вагинального секса (слизать собственную смазку с члена и довести до конца)', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Минет сразу после вагинального секса (слизать собственную смазку с члена и довести до конца)'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Куни сразу после того, как парень кончил внутрь киски', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Куни сразу после того, как парень кончил внутрь киски'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Жёсткое доминирование с удержанием запястий за спиной, прижиманием к кровати и грязными командами', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Жёсткое доминирование с удержанием запястий за спиной, прижиманием к кровати и грязными командами'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Попробовать фейсфакинг (когда парень сам задаёт темп и глубину при минете)', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Попробовать фейсфакинг (когда парень сам задаёт темп и глубину при минете)'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Секс на заднем сиденье машины на ночной парковке с полным раздеванием снизу', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Секс на заднем сиденье машины на ночной парковке с полным раздеванием снизу'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Включённый вибратор внутри киски или на клиторе одновременно с сексом раком или минетом', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Включённый вибратор внутри киски или на клиторе одновременно с сексом раком или минетом'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Попробовать сквирт или интенсивную стимуляцию точки G пальцами до полного промокания простыни', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Попробовать сквирт или интенсивную стимуляцию точки G пальцами до полного промокания простыни'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Ласки анала языком (римминг) и пальцем во время минета или куни', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Ласки анала языком (римминг) и пальцем во время минета или куни'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Попробовать анальный секс с обильной смазкой, аккуратно и в спокойном темпе', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Попробовать анальный секс с обильной смазкой, аккуратно и в спокойном темпе'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Секс с анальной пробкой внутри во время обычного вагинального секса и минета', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Секс с анальной пробкой внутри во время обычного вагинального секса и минета'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Записать полноценное домашнее порно-видео на телефон (включая минет и финал) только для нашей пары', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Записать полноценное домашнее порно-видео на телефон (включая минет и финал) только для нашей пары'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Грязные разговоры (dirty talk) без всякой цензуры и запретов на протяжении всего траха', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Грязные разговоры (dirty talk) без всякой цензуры и запретов на протяжении всего траха'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Секс стоя у стены, подняв партнёршу на руки, или на самом краю высокого стола', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Секс стоя у стены, подняв партнёршу на руки, или на самом краю высокого стола'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Вечер эджинга: 3–4 раза довести партнёра до самой грани оргазма и резко остановиться перед финальным взрывом', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Вечер эджинга: 3–4 раза довести партнёра до самой грани оргазма и резко остановиться перед финальным взрывом'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Секс в полуобщественном месте с риском, что кто-то пройдёт мимо (лифт, подъезд, примерочная, туалет)', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Секс в полуобщественном месте с риском, что кто-то пройдёт мимо (лифт, подъезд, примерочная, туалет)'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'После окончания в рот — показать сперму на языке, проглотить и сразу глубоко поцеловаться', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'После окончания в рот — показать сперму на языке, проглотить и сразу глубоко поцеловаться'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Попробовать ролевую игру со строгим сценарием (незнакомцы в баре, начальник/подчинённая, жёсткий допрос)', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Попробовать ролевую игру со строгим сценарием (незнакомцы в баре, начальник/подчинённая, жёсткий допрос)'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Связать руки и завязать глаза одновременно, чтобы один партнёр полностью владел телом другого 20 минут', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Связать руки и завязать глаза одновременно, чтобы один партнёр полностью владел телом другого 20 минут'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Секс-марафон на всю ночь: минимум 3–4 захода подряд в разных позах и без спешки', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Секс-марафон на всю ночь: минимум 3–4 захода подряд в разных позах и без спешки'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Дрочить или тереть киску прямо перед лицом партнёра на камеру на расстоянии, не отводя глаз, пока не кончишь', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Дрочить или тереть киску прямо перед лицом партнёра на камеру на расстоянии, не отводя глаз, пока не кончишь'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Кончить на грудь или живот партнёрши и сразу размазать сперму по коже, продолжая целовать и сжимать грудь', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Кончить на грудь или живот партнёрши и сразу размазать сперму по коже, продолжая целовать и сжимать грудь'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Устроить вечер «никаких отказов» в пределах заранее оговорённых границ — любое 18+ желание выполняется сразу', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Устроить вечер «никаких отказов» в пределах заранее оговорённых границ — любое 18+ желание выполняется сразу'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Попробовать позу «сплющенный догги» (лёжа на животе с приподнятым тазом) с максимально глубокими толчками', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Попробовать позу «сплющенный догги» (лёжа на животе с приподнятым тазом) с максимально глубокими толчками'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Продолжить минет или дрочку сразу после первого оргазма на повышенной чувствительности, чтобы довести до второго захода', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Продолжить минет или дрочку сразу после первого оргазма на повышенной чувствительности, чтобы довести до второго захода'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Окончание на грудь, шею и губы сразу после долгой дрочки и поцелуя члена', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Окончание на грудь, шею и губы сразу после долгой дрочки и поцелуя члена'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Глубокий минет лёжа на краю кровати с запрокинутой вниз головой (когда член входит максимально ровно в горло)', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Глубокий минет лёжа на краю кровати с запрокинутой вниз головой (когда член входит максимально ровно в горло)'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Секс в обратной наезднице, когда видно каждый вход члена и можно громко шлёпать по ягодицам', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Секс в обратной наезднице, когда видно каждый вход члена и можно громко шлёпать по ягодицам'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Во время куни одновременно засунуть два пальца внутрь киски и ритмично стимулировать точку G', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Во время куни одновременно засунуть два пальца внутрь киски и ритмично стимулировать точку G'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'После окончания в рот нацедить сперму в бокал или на грудь и разделить её поцелуем или слизать', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'После окончания в рот нацедить сперму в бокал или на грудь и разделить её поцелуем или слизать'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Устроить жёсткую сессию с ошейником или поводком в роли хозяина и полностью покорного партнёра', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Устроить жёсткую сессию с ошейником или поводком в роли хозяина и полностью покорного партнёра'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Трахаться перед большим ростовым зеркалом раком, чтобы оба видели лицо, грудь и каждый толчок', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Трахаться перед большим ростовым зеркалом раком, чтобы оба видели лицо, грудь и каждый толчок'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Секс с прижиманием лица партнёрши в подушку или матрас сзади, держа за талию и волосы', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Секс с прижиманием лица партнёрши в подушку или матрас сзади, держа за талию и волосы'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Попробовать сперму на вкус прямо с пальцев или губ партнёра во время страстного поцелуя', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Попробовать сперму на вкус прямо с пальцев или губ партнёра во время страстного поцелуя'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Чередовать по очереди: 2 минуты глубокого минета, 2 минуты яростного куни, пока кто-то не сорвётся', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Чередовать по очереди: 2 минуты глубокого минета, 2 минуты яростного куни, пока кто-то не сорвётся'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Во время миссионерской позы придерживать горло рукой с лёгким контролем дыхания и смотреть прямо в глаза', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Во время миссионерской позы придерживать горло рукой с лёгким контролем дыхания и смотреть прямо в глаза'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Довести партнёра до оргазма только трением голой киски о член и лобок без проникновения (трибадизм/грайдинг)', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Довести партнёра до оргазма только трением голой киски о член и лобок без проникновения (трибадизм/грайдинг)'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Заставить партнёра кончить, приказав смотреть прямо в глаза и не отводить взгляд ни на секунду', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Заставить партнёра кончить, приказав смотреть прямо в глаза и не отводить взгляд ни на секунду'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Засунуть в киску 2–3 пальца или игрушку, пока партнёр одновременно делает минет или ласкает яйца ртом', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Засунуть в киску 2–3 пальца или игрушку, пока партнёр одновременно делает минет или ласкает яйца ртом'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Устроить грязный видеочат: дрочить на камеру крупным планом, показывая сперму или мокрую киску на пике', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Устроить грязный видеочат: дрочить на камеру крупным планом, показывая сперму или мокрую киску на пике'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Попробовать позу «куни стоя» — прижать партнёршу спиной к стене, закинуть одну ногу на плечо и вылизывать', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Попробовать позу «куни стоя» — прижать партнёршу спиной к стене, закинуть одну ногу на плечо и вылизывать'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Секс с использованием дистанционного вибратора (управляемого с телефона на расстоянии) прямо в общественном месте', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Секс с использованием дистанционного вибратора (управляемого с телефона на расстоянии) прямо в общественном месте'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Кончить партнёрше на попу раком, размазать сперму ладонями по ягодицам и сразу шлёпнуть', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Кончить партнёрше на попу раком, размазать сперму ладонями по ягодицам и сразу шлёпнуть'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Попробовать двойную стимуляцию клитора вибратором и языка партнёра одновременно', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Попробовать двойную стимуляцию клитора вибратором и языка партнёра одновременно'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Разрешить партнёру раздвинуть половые губы пальцами и долго рассматривать и целовать мокрую киску при ярком свете', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Разрешить партнёру раздвинуть половые губы пальцами и долго рассматривать и целовать мокрую киску при ярком свете'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Попробовать жёсткий квики на кухне или в прихожей с задранной юбкой и спущенными до колен трусиками', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Попробовать жёсткий квики на кухне или в прихожей с задранной юбкой и спущенными до колен трусиками'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Связать руки за спиной и поставить на колени перед собой, полностью управляя темпом минета', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Связать руки за спиной и поставить на колени перед собой, полностью управляя темпом минета'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Дать партнёру потрогать и подрочить член своей рукой прямо во время глубокого поцелуя с языком', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Дать партнёру потрогать и подрочить член своей рукой прямо во время глубокого поцелуя с языком'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Вылизывать клитор и анус по очереди в позе раком, пока партнёрша не начнёт буквально умолять войти членом', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Вылизывать клитор и анус по очереди в позе раком, пока партнёрша не начнёт буквально умолять войти членом'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Секс с повязкой на глазах и кляпом (или зажатым ртом рукой), чтобы остались только стоны в ладонь и толчки', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Секс с повязкой на глазах и кляпом (или зажатым ртом рукой), чтобы остались только стоны в ладонь и толчки'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Попробовать надолго замереть членом на самом входе в мокрую киску, заставляя партнёршу самой насаживаться глубже', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Попробовать надолго замереть членом на самом входе в мокрую киску, заставляя партнёршу самой насаживаться глубже'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Кончить прямо на язык, высунутый наружу, и сделать крупное фото спермы на губах и языке', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Кончить прямо на язык, высунутый наружу, и сделать крупное фото спермы на губах и языке'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Попробовать позу «амазонка» (когда парень лежит на спине с согнутыми ногами, а девушка сверху контролирует весь угол и глубину)', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Попробовать позу «амазонка» (когда парень лежит на спине с согнутыми ногами, а девушка сверху контролирует весь угол и глубину)'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Попробовать трахнуть девушку в чулках, туфлях на каблуках и без трусов, не снимая одежды полностью', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Попробовать трахнуть девушку в чулках, туфлях на каблуках и без трусов, не снимая одежды полностью'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Устроить соревнование: кто дольше продержится без оргазма во время одновременного орала в позе 69', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Устроить соревнование: кто дольше продержится без оргазма во время одновременного орала в позе 69'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'После секса с кримпаем сходить в душ и прямо там продолжить минет или второй раунд стоя', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'После секса с кримпаем сходить в душ и прямо там продолжить минет или второй раунд стоя'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Водить головкой члена по клитору и влажным губам, дразня входом, но не вставляя до тех пор, пока не попросит вслух', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Водить головкой члена по клитору и влажным губам, дразня входом, но не вставляя до тех пор, пока не попросит вслух'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Сделать серию громких шлепков по красной от ладоней попе перед тем, как резко войти до упора раком', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Сделать серию громких шлепков по красной от ладоней попе перед тем, как резко войти до упора раком'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Попробовать секс с тройным акцентом: палец или пробка в попе, член в киске и вибратор на клиторе', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Попробовать секс с тройным акцентом: палец или пробка в попе, член в киске и вибратор на клиторе'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Попробовать кончить дважды за один секс (для парня — без полного выхода, продолжая в более нежном темпе, или для девушки — серия оргазмов подряд)', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Попробовать кончить дважды за один секс (для парня — без полного выхода, продолжая в более нежном темпе, или для девушки — серия оргазмов подряд)'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Взять член в рот прямо после того, как вытащили из попки (только после тщательной гигиены/с презервативом при смене зоны — либо отдельно игрушки/пальцы)', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Взять член в рот прямо после того, как вытащили из попки (только после тщательной гигиены/с презервативом при смене зоны — либо отдельно игрушки/пальцы)'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Провести ночь «полного подчинения»: проигравший в мини-игру выполняет любые три 18+ приказа победителя', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Провести ночь «полного подчинения»: проигравший в мини-игру выполняет любые три 18+ приказа победителя'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Попробовать кончить на очки, щёки или лоб в стиле классического камшота и не стирать пару минут', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Попробовать кончить на очки, щёки или лоб в стиле классического камшота и не стирать пару минут'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Наносить тёплую смазку или масло прямо на член и грудь и делать титфак (секс между грудями) до самого финала', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Наносить тёплую смазку или масло прямо на член и грудь и делать титфак (секс между грудями) до самого финала'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Совместить титфак (член между грудями) с минетом: головка выходит прямо в открытый рот', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Совместить титфак (член между грудями) с минетом: головка выходит прямо в открытый рот'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Заставить партнёра громко и грязно проговорить вслух, чего именно ему хочется прямо сейчас, прежде чем войти', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Заставить партнёра громко и грязно проговорить вслух, чего именно ему хочется прямо сейчас, прежде чем войти'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Попробовать трахаться в ванной, сидя на краю, когда вода льётся прямо на тела', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Попробовать трахаться в ванной, сидя на краю, когда вода льётся прямо на тела'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Устроить ночной марафон по видеосвязи: каждый с игрушкой/рукой в кадре, диктуя друг другу скорость и позы', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Устроить ночной марафон по видеосвязи: каждый с игрушкой/рукой в кадре, диктуя друг другу скорость и позы'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Попробовать ласки клитора через тонкие мокрые кружевные трусики ртом и зубами перед тем, как их сдвинуть', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Попробовать ласки клитора через тонкие мокрые кружевные трусики ртом и зубами перед тем, как их сдвинуть'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Окончание прямо на киску снаружи (на клитор и половые губы), а потом растереть сперму по клитору, доведя девушку до оргазма', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Окончание прямо на киску снаружи (на клитор и половые губы), а потом растереть сперму по клитору, доведя девушку до оргазма'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Попробовать позу «сложенная пополам» (ноги закинуты высоко на грудь, таз максимально приподнят) для предельно глубокого входа', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Попробовать позу «сложенная пополам» (ноги закинуты высоко на грудь, таз максимально приподнят) для предельно глубокого входа'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Трахаться со связанными ногами или щиколотками (сведёнными вместе бёдрами), чтобы вход стал ещё уже и плотнее', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Трахаться со связанными ногами или щиколотками (сведёнными вместе бёдрами), чтобы вход стал ещё уже и плотнее'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Попробовать сдерживать оргазм девушки 2–3 раза подряд: останавливать язык за секунду до финала и снова начинать', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Попробовать сдерживать оргазм девушки 2–3 раза подряд: останавливать язык за секунду до финала и снова начинать'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Попробовать ролевую сцену «задержания/обыска» с прижиманием к стене, разведением ног и быстрым жёстким сексом', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Попробовать ролевую сцену «задержания/обыска» с прижиманием к стене, разведением ног и быстрым жёстким сексом'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Снять видео крупным планом, как сперма вытекает из киски после кримпая или стекает по груди', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Снять видео крупным планом, как сперма вытекает из киски после кримпая или стекает по груди'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Попробовать секс на балконе или у открытого окна ночью в одежде с оголённым только низом', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Попробовать секс на балконе или у открытого окна ночью в одежде с оголённым только низом'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Попробовать контролировать оргазм партнёра: «кончишь только тогда, когда я скажу, ни секундой раньше»', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Попробовать контролировать оргазм партнёра: «кончишь только тогда, когда я скажу, ни секундой раньше»'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Устроить секс-сессию с использованием льда во рту прямо во время минета или куни для резкого контраста температур', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Устроить секс-сессию с использованием льда во рту прямо во время минета или куни для резкого контраста температур'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Секс в кресле-мешке или на узком диване в максимально плотном контакте, когда невозможно отодвинуться', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Секс в кресле-мешке или на узком диване в максимально плотном контакте, когда невозможно отодвинуться'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Попробовать позу стоя: одна нога на краю кровати или стула, трахаться сзади, придерживая за плечи и шею', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Попробовать позу стоя: одна нога на краю кровати или стула, трахаться сзади, придерживая за плечи и шею'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Попробовать при минете глубоко задерживать член в горле на 3–5 секунд, пока слюна не польётся по подбородку', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Попробовать при минете глубоко задерживать член в горле на 3–5 секунд, пока слюна не польётся по подбородку'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Разрешить партнёру кончить внутрь киски дважды за одну ночь в разных позах', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Разрешить партнёру кончить внутрь киски дважды за одну ночь в разных позах'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Секс в темноте, но со вспышками или подсветкой телефона, направленной только на место проникновения', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Секс в темноте, но со вспышками или подсветкой телефона, направленной только на место проникновения'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Попробовать лёгкое порку ремнём или ладонью по ягодицам по счёту до пяти перед каждым новым раундом', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Попробовать лёгкое порку ремнём или ладонью по ягодицам по счёту до пяти перед каждым новым раундом'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Записать грязное голосовое прямо во время реального секса или мастурбации, чтобы включать его на расстоянии', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Записать грязное голосовое прямо во время реального секса или мастурбации, чтобы включать его на расстоянии'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Попробовать довести партнёра до оргазма, просто шепча ему на ухо пошлую фантазию и работая одной рукой', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Попробовать довести партнёра до оргазма, просто шепча ему на ухо пошлую фантазию и работая одной рукой'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Устроить игру «перерыв 5 минут»: после яркого финала просто лежать голыми с руками в интимных местах, пока не встанет снова', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Устроить игру «перерыв 5 минут»: после яркого финала просто лежать голыми с руками в интимных местах, пока не встанет снова'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Попробовать позу на коленях на полу на ковре — жёсткий догги с упором руками в диван или стену', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Попробовать позу на коленях на полу на ковре — жёсткий догги с упором руками в диван или стену'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Попробовать куни, когда девушка лежит поперёк кровати со свешенной головой, а парень стоит на коленях между ног', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Попробовать куни, когда девушка лежит поперёк кровати со свешенной головой, а парень стоит на коленях между ног'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Сделать так, чтобы партнёрша кончила на члене (от проникновения и трения о клитор) раньше, чем он войдёт в финальный разгон', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Сделать так, чтобы партнёрша кончила на члене (от проникновения и трения о клитор) раньше, чем он войдёт в финальный разгон'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Попробовать привязать руки к изголовью кровати, чтобы принимать любые ласки языком, игрушками и членом без возможности отвернуться', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Попробовать привязать руки к изголовью кровати, чтобы принимать любые ласки языком, игрушками и членом без возможности отвернуться'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Устроить ночную переписку с пошаговым живым контролем: «сейчас сними трусы, сядь перед камерой, покажи всё крупно и кончи по команде»', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Устроить ночную переписку с пошаговым живым контролем: «сейчас сними трусы, сядь перед камерой, покажи всё крупно и кончи по команде»'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Попробовать за одну ночь пройти весь цикл: грязный минет до финала, передышка с куни, жёсткий секс раком до кримпая и душ вдвоём', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Попробовать за одну ночь пройти весь цикл: грязный минет до финала, передышка с куни, жёсткий секс раком до кримпая и душ вдвоём'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Попробовать жёсткий секс у края высокого стола, когда партнёрша прогибается грудью на столешницу, а парень входит сзади стоя', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Попробовать жёсткий секс у края высокого стола, когда партнёрша прогибается грудью на столешницу, а парень входит сзади стоя'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'fantasy_match', 'HOT', 'Устроить секс-утро в постели с грязными разговорами, поцелуями по всему телу и двумя разными финалами подряд', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'fantasy_match' AND level = 'HOT' AND question_text = 'Устроить секс-утро в постели с грязными разговорами, поцелуями по всему телу и двумя разными финалами подряд'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Опиши в деталях, о чём именно ты думал в последний раз, когда мастурбировал на меня.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Опиши в деталях, о чём именно ты думал в последний раз, когда мастурбировал на меня.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Какой самый грязный и пошлый наш секс ты до сих пор прокручиваешь в голове?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Какой самый грязный и пошлый наш секс ты до сих пор прокручиваешь в голове?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Что тебя заводит сильнее в оральном сексе — делать минет/куни или получать, и почему?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Что тебя заводит сильнее в оральном сексе — делать минет/куни или получать, и почему?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Куда для тебя самое горячее, чтобы парень кончил: в рот, на лицо, на грудь, на попу или внутрь?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Куда для тебя самое горячее, чтобы парень кончил: в рот, на лицо, на грудь, на попу или внутрь?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Опиши идеальный минет (или идеальный куни) — что конкретно должно происходить с языком, губами и темпом?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Опиши идеальный минет (или идеальный куни) — что конкретно должно происходить с языком, губами и темпом?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Возбуждает ли тебя идея окончания прямо на лицо и поцелуев со спермой на губах?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Возбуждает ли тебя идея окончания прямо на лицо и поцелуев со спермой на губах?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Какая поза (раком, наездница, миссионерская с ногами на плечах, 69) доводит тебя до оргазма быстрее всего?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Какая поза (раком, наездница, миссионерская с ногами на плечах, 69) доводит тебя до оргазма быстрее всего?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Что тебя больше заводит в позе догги-стайл: глубина, шлепки, хватка за волосы или вид тела сзади?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Что тебя больше заводит в позе догги-стайл: глубина, шлепки, хватка за волосы или вид тела сзади?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Нравится ли тебе жёсткий секс с лёгким придушиванием, удержанием рук или грязными командами?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Нравится ли тебе жёсткий секс с лёгким придушиванием, удержанием рук или грязными командами?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Какие пошлые слова во время траха («мокрая киска», «твёрдый член», «кончи для меня» и т.п.) заводят тебя сильнее всего?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Какие пошлые слова во время траха («мокрая киска», «твёрдый член», «кончи для меня» и т.п.) заводят тебя сильнее всего?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Как ты относишься к кримпаю (кончить глубоко внутрь без резинки) и ощущениям после него?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Как ты относишься к кримпаю (кончить глубоко внутрь без резинки) и ощущениям после него?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Возбуждает ли тебя фейс-ситтинг (сесть киской прямо на лицо) или глубокое горло до слёз и слюны?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Возбуждает ли тебя фейс-ситтинг (сесть киской прямо на лицо) или глубокое горло до слёз и слюны?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Есть ли у тебя фантазия на тему секса в людном месте, машине или подъезде на адреналине?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Есть ли у тебя фантазия на тему секса в людном месте, машине или подъезде на адреналине?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Насколько сильно тебя заводит секс с вибратором/игрушкой внутри киски или анала одновременно с членом?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Насколько сильно тебя заводит секс с вибратором/игрушкой внутри киски или анала одновременно с членом?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Как ты относишься к ласкам анала языком, пальцем или к анальному сексу вдвоём?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Как ты относишься к ласкам анала языком, пальцем или к анальному сексу вдвоём?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Сколько раз подряд ты максимум кончал за одну ночь и хочешь ли побить этот рекорд со мной?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Сколько раз подряд ты максимум кончал за одну ночь и хочешь ли побить этот рекорд со мной?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Возбуждает ли тебя идея снять домашнее порно-видео с минетом и финалом только для нас двоих?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Возбуждает ли тебя идея снять домашнее порно-видео с минетом и финалом только для нас двоих?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Что заводит тебя сильнее: видеть возбуждённый член/мокрую киску крупным планом или смотреть в глаза в момент оргазма?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Что заводит тебя сильнее: видеть возбуждённый член/мокрую киску крупным планом или смотреть в глаза в момент оргазма?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Хочется ли тебе попробовать позу 69 или взаимную дрочку прямо перед зеркалом?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Хочется ли тебе попробовать позу 69 или взаимную дрочку прямо перед зеркалом?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Опиши самый развратный сценарий первой ночи после встречи — без единой прикрасы.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Опиши самый развратный сценарий первой ночи после встречи — без единой прикрасы.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Возбуждает ли тебя глотание спермы или смазка с партнёра прямо на пальцах и губах?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Возбуждает ли тебя глотание спермы или смазка с партнёра прямо на пальцах и губах?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Нравится ли тебе, когда после первого оргазма партнёр не останавливается и доводит до второго на супер-чувствительности?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Нравится ли тебе, когда после первого оргазма партнёр не останавливается и доводит до второго на супер-чувствительности?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Что для тебя круче на расстоянии: созвон с одновременной дрочкой на камеру или обмен грязными кружочками?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Что для тебя круче на расстоянии: созвон с одновременной дрочкой на камеру или обмен грязными кружочками?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Если бы твоё тело отдали мне ровно на 1 час без права отказывать — чего бы ты ждал больше всего?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Если бы твоё тело отдали мне ровно на 1 час без права отказывать — чего бы ты ждал больше всего?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Какая самая смелая 18+ фантазия сидит у тебя в голове прямо сейчас, о которой я ещё не знаю?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Какая самая смелая 18+ фантазия сидит у тебя в голове прямо сейчас, о которой я ещё не знаю?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Что для тебя самое сладкое и горячее в глубоком минете или долгом куни — процесс, звуки или сам момент разрядки?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Что для тебя самое сладкое и горячее в глубоком минете или долгом куни — процесс, звуки или сам момент разрядки?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'В какой позе — раком, наездница, миссионерская с закинутыми на плечи ногами или стоя у стены — тебя накрывает сильнее всего?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'В какой позе — раком, наездница, миссионерская с закинутыми на плечи ногами или стоя у стены — тебя накрывает сильнее всего?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'О чём ты думаешь, когда чувствуешь или представляешь сперму внутри себя или на своём теле?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'О чём ты думаешь, когда чувствуешь или представляешь сперму внутри себя или на своём теле?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Насколько жёсткий темп и грубые шлепки по попе во время догги-стайла тебя реально заводят?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Насколько жёсткий темп и грубые шлепки по попе во время догги-стайла тебя реально заводят?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Что тебе нравится больше: когда партнёр берёт тебя медленно и глубоко до самого упора или трахает быстро и без передышки?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Что тебе нравится больше: когда партнёр берёт тебя медленно и глубоко до самого упора или трахает быстро и без передышки?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Какую позу для орального секса — на коленях, 69, на краю кровати или сидя на лице — ты бы заказал прямо сейчас?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Какую позу для орального секса — на коленях, 69, на краю кровати или сидя на лице — ты бы заказал прямо сейчас?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Как ты относишься к грязным разговорам во время жёсткого секса, когда называют вещи своими словами?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Как ты относишься к грязным разговорам во время жёсткого секса, когда называют вещи своими словами?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Что тебя возбуждает сильнее: когда ты кончаешь внутрь в формате кримпая или когда финал остаётся на груди, животе, попе или лице?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Что тебя возбуждает сильнее: когда ты кончаешь внутрь в формате кримпая или когда финал остаётся на груди, животе, попе или лице?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Где именно для тебя проходит грань кайфа в лёгком удушении, удержании за шею или волосы во время секса?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Где именно для тебя проходит грань кайфа в лёгком удушении, удержании за шею или волосы во время секса?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Какая твоя самая откровенная фантазия о сексе перед зеркалом, чтобы видеть каждый толчок и своё лицо?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Какая твоя самая откровенная фантазия о сексе перед зеркалом, чтобы видеть каждый толчок и своё лицо?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Что тебе нравится делать языком и губами во время орала больше всего, и какой ритм тебя самого доводит за пару минут?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Что тебе нравится делать языком и губами во время орала больше всего, и какой ритм тебя самого доводит за пару минут?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Хотелось бы тебе попробовать секс с повязкой на глазах и связанными руками, когда второй партнёр полностью распоряжается твоим телом?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Хотелось бы тебе попробовать секс с повязкой на глазах и связанными руками, когда второй партнёр полностью распоряжается твоим телом?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Какой момент во время мастурбации на видеозвонке или переписке доводит тебя до самого яркого оргазма?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Какой момент во время мастурбации на видеозвонке или переписке доводит тебя до самого яркого оргазма?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Какая поза даёт тебе ощущение максимальной глубины, когда член или пальцы доходят до самой точки удовольствия?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Какая поза даёт тебе ощущение максимальной глубины, когда член или пальцы доходят до самой точки удовольствия?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Что тебя заводит больше в сексе утром: резкое пробуждение от оральных ласк или медленный вход ещё сквозь сон?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Что тебя заводит больше в сексе утром: резкое пробуждение от оральных ласк или медленный вход ещё сквозь сон?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Какую самую порочную вещь ты бы хотел, чтобы партнёр сказал или приказал тебе прямо перед тем, как ты кончишь?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Какую самую порочную вещь ты бы хотел, чтобы партнёр сказал или приказал тебе прямо перед тем, как ты кончишь?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Нравится ли тебе, когда во время куни или минета не останавливаются сразу после оргазма, а продолжают ласкать сквозь дрожь?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Нравится ли тебе, когда во время куни или минета не останавливаются сразу после оргазма, а продолжают ласкать сквозь дрожь?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Что ты чувствуешь к идее жёсткого траха у открытого окна или на балконе ночью, где главное не засветиться, но адреналин зашкаливает?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Что ты чувствуешь к идее жёсткого траха у открытого окна или на балконе ночью, где главное не засветиться, но адреналин зашкаливает?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Какую роль в сексе ты ещё ни разу не дожимал до конца: жёсткий доминант с приказами или покорная игрушка в чужих руках?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Какую роль в сексе ты ещё ни разу не дожимал до конца: жёсткий доминант с приказами или покорная игрушка в чужих руках?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Что тебя возбуждает сильнее: вид мокрой киски крупным планом, твёрдый стоячий член или сам момент проникновения?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Что тебя возбуждает сильнее: вид мокрой киски крупным планом, твёрдый стоячий член или сам момент проникновения?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Как часто ты пересматривал наши самые откровенные фото, кружочки или записи, пока доводил себя рукой?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Как часто ты пересматривал наши самые откровенные фото, кружочки или записи, пока доводил себя рукой?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Какое сочетание — вибратор на клиторе во время секса, пальцы в попе, орал с поддразниванием — тебе хочется испытать чаще?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Какое сочетание — вибратор на клиторе во время секса, пальцы в попе, орал с поддразниванием — тебе хочется испытать чаще?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Что для тебя круче в ролевой игре: «незнакомцы в отеле», «строгий хозяин и послушная», или «полный запрет кончать без разрешения»?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Что для тебя круче в ролевой игре: «незнакомцы в отеле», «строгий хозяин и послушная», или «полный запрет кончать без разрешения»?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Если бы можно было выбрать, куда именно партнёр кончит в следующий раз или на какую часть тела выльется вся страсть, что бы ты выбрал?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Если бы можно было выбрать, куда именно партнёр кончит в следующий раз или на какую часть тела выльется вся страсть, что бы ты выбрал?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Что тебя сильнее всего срывает с тормозов: резкие толчки в позе раком за талию или медленное глубокое трение сверху?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Что тебя сильнее всего срывает с тормозов: резкие толчки в позе раком за талию или медленное глубокое трение сверху?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Насколько тебе нравится, когда партнёр сам направляет твой член, твои пальцы или твою голову туда и так глубоко, как хочет сейчас?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Насколько тебе нравится, когда партнёр сам направляет твой член, твои пальцы или твою голову туда и так глубоко, как хочет сейчас?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Какая часть орального секса доставляет тебе больше кайфа: когда ты отдаёшь удовольствие и слышишь стоны или когда принимаешь и полностью расслабляешься?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Какая часть орального секса доставляет тебе больше кайфа: когда ты отдаёшь удовольствие и слышишь стоны или когда принимаешь и полностью расслабляешься?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Что ты думаешь о том, чтобы заняться сексом в машине на пустой парковке или в лесной глуши, прямо на заднем сиденье или капоте?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Что ты думаешь о том, чтобы заняться сексом в машине на пустой парковке или в лесной глуши, прямо на заднем сиденье или капоте?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Как ты относишься к анальным ласкам — пальцем, языком или игрушкой — в сочетании с обычным сексом или оралом?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Как ты относишься к анальным ласкам — пальцем, языком или игрушкой — в сочетании с обычным сексом или оралом?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Какой звук во время жёсткого траха — шлепки бёдер, влажные звуки, сдавленные стоны или матерный шёпот — заводит тебя сильнее всего?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Какой звук во время жёсткого траха — шлепки бёдер, влажные звуки, сдавленные стоны или матерный шёпот — заводит тебя сильнее всего?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Что бы ты сделал в первую минуту, если бы получил полный карт-бланш на любые ласки моего голого тела прямо сейчас?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Что бы ты сделал в первую минуту, если бы получил полный карт-бланш на любые ласки моего голого тела прямо сейчас?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Какой твой личный рекорд или самый запоминающийся сценарий двойного/повторного оргазма без долгой паузы?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Какой твой личный рекорд или самый запоминающийся сценарий двойного/повторного оргазма без долгой паузы?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Что тебя возбуждает в идее «остановиться за секунду до финала» три раза подряд, чтобы четвёртый раз накрыл до темноты в глазах?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Что тебя возбуждает в идее «остановиться за секунду до финала» три раза подряд, чтобы четвёртый раз накрыл до темноты в глазах?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Где именно — в душе под горячей водой, на кухонном столе, на полу у дивана или прижавшись к двери — ты хочешь меня в следующий раз?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Где именно — в душе под горячей водой, на кухонном столе, на полу у дивана или прижавшись к двери — ты хочешь меня в следующий раз?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Что тебе нравится сильнее в позе наездницы: когда сверху двигаются плавно и глубоко или быстро скачут, задавая ритм?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Что тебе нравится сильнее в позе наездницы: когда сверху двигаются плавно и глубоко или быстро скачут, задавая ритм?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'О каком откровенном кадре — стоп-кадр в процессе орала, крупный план возбуждения или видео финала — ты мечтал, но не просил?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'О каком откровенном кадре — стоп-кадр в процессе орала, крупный план возбуждения или видео финала — ты мечтал, но не просил?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Что тебя заводит сильнее: властная команда «на колени» или жаркий шёпот «трахни меня так, чтобы я не мог стоять»?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Что тебя заводит сильнее: властная команда «на колени» или жаркий шёпот «трахни меня так, чтобы я не мог стоять»?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Какое прикосновение во время оргазма — крепкое сжатие бёдер, поцелуй с языком, шлепок или прижатие до упора — делает разрядку вдвое ярче?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Какое прикосновение во время оргазма — крепкое сжатие бёдер, поцелуй с языком, шлепок или прижатие до упора — делает разрядку вдвое ярче?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Хотелось бы тебе провести ночь по правилам «без рук на обычном месте — доводим друг друга только ртом и телом»?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Хотелось бы тебе провести ночь по правилам «без рук на обычном месте — доводим друг друга только ртом и телом»?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Что тебе кажется самым развратным из того, что мы уже делали вместе или обсуждали в переписке?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Что тебе кажется самым развратным из того, что мы уже делали вместе или обсуждали в переписке?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Какой формат грязного флирта на расстоянии доводит тебя до дрожи быстрее всего: подробная аудио-инструкция для мастурбации или откровенный видеозвонок?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Какой формат грязного флирта на расстоянии доводит тебя до дрожи быстрее всего: подробная аудио-инструкция для мастурбации или откровенный видеозвонок?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Нравится ли тебе, когда во время минета смотрят прямо в глаза снизу вверх или когда прижимают голову чуть глубже в такт дыханию?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Нравится ли тебе, когда во время минета смотрят прямо в глаза снизу вверх или когда прижимают голову чуть глубже в такт дыханию?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Какую ласку для клитора или головки ты считаешь абсолютным чит-кодом, от которого невозможно удержаться дольше пары минут?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Какую ласку для клитора или головки ты считаешь абсолютным чит-кодом, от которого невозможно удержаться дольше пары минут?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Что тебя возбуждает в идее надеть сексуальное бельё без трусиков под обычную одежду на прогулку, а дома сразу сорвать всё?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Что тебя возбуждает в идее надеть сексуальное бельё без трусиков под обычную одежду на прогулку, а дома сразу сорвать всё?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Если бы сегодня ты мог отдать один единственный 18+ приказ, который нельзя оспаривать ни секунды, как бы он звучал?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Если бы сегодня ты мог отдать один единственный 18+ приказ, который нельзя оспаривать ни секунды, как бы он звучал?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Какой сценарий «после ссоры» тебя заводит больше: молчаливый жёсткий секс без лишних слов или медленное примирение с долгим оралом?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Какой сценарий «после ссоры» тебя заводит больше: молчаливый жёсткий секс без лишних слов или медленное примирение с долгим оралом?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Что тебе нравится делать после того, как ты довёл партнёра до оргазма, если у тебя самого ещё полно сил?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Что тебе нравится делать после того, как ты довёл партнёра до оргазма, если у тебя самого ещё полно сил?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Как ты относишься к тому, чтобы использовать смазку с разогревом или кубик льда прямо на самых интимных местах?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Как ты относишься к тому, чтобы использовать смазку с разогревом или кубик льда прямо на самых интимных местах?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Какая самая горячая деталь в твоём последнем эротическом сне со мной?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Какая самая горячая деталь в твоём последнем эротическом сне со мной?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Что для тебя важнее в позе 69: синхронность движений или соревнование, кто первым потеряет контроль и собьётся с ритма?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Что для тебя важнее в позе 69: синхронность движений или соревнование, кто первым потеряет контроль и собьётся с ритма?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Как ты относишься к сексуальным игрушкам вдвоём — вибратору, кольцу, наручникам или анальной пробке во время секса?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Как ты относишься к сексуальным игрушкам вдвоём — вибратору, кольцу, наручникам или анальной пробке во время секса?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Что тебя сильнее всего заводит, когда партнёр дрочит или ласкает себя прямо у тебя на глазах на расстоянии вытянутой руки?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Что тебя сильнее всего заводит, когда партнёр дрочит или ласкает себя прямо у тебя на глазах на расстоянии вытянутой руки?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Какой темп финальных толчков ты любишь больше: жёстко и часто до звона в ушах или максимально глубоко и вязко, замедляясь на каждом движении?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Какой темп финальных толчков ты любишь больше: жёстко и часто до звона в ушах или максимально глубоко и вязко, замедляясь на каждом движении?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Есть ли слово или фраза матом в постели, от которой у тебя мгновенно подскакивает пульс?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Есть ли слово или фраза матом в постели, от которой у тебя мгновенно подскакивает пульс?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Что тебе нравится больше: когда партнёр полностью вылизывает тебя без спешки или когда совмещает язык, губы и активную работу пальцами?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Что тебе нравится больше: когда партнёр полностью вылизывает тебя без спешки или когда совмещает язык, губы и активную работу пальцами?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Какую позу стоя или с опорой на стол/спинку дивана ты бы хотел отработать в деталях прямо при следующей встрече?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Какую позу стоя или с опорой на стол/спинку дивана ты бы хотел отработать в деталях прямо при следующей встрече?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Что ты чувствуешь, когда видишь следы возбуждения партнёра — влагу, твёрдость, покрасневшую кожу и сбившееся дыхание?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Что ты чувствуешь, когда видишь следы возбуждения партнёра — влагу, твёрдость, покрасневшую кожу и сбившееся дыхание?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Какое самое дерзкое фото или кружочек ты готов записать прямо во время сольной разрядки, если партнёр попросит?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Какое самое дерзкое фото или кружочек ты готов записать прямо во время сольной разрядки, если партнёр попросит?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Нравится ли тебе, когда тебя слегка шлёпают по лицу/груди/ягодицам или жёстко сжимают бедра, оставляя лёгкое ощущение власти?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Нравится ли тебе, когда тебя слегка шлёпают по лицу/груди/ягодицам или жёстко сжимают бедра, оставляя лёгкое ощущение власти?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Что бы ты выбрал на одну горячую ночь: марафон из пяти разных поз по 10 минут или один бесконечный раунд орал + секс без смены позы?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Что бы ты выбрал на одну горячую ночь: марафон из пяти разных поз по 10 минут или один бесконечный раунд орал + секс без смены позы?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Как ты относишься к идее секса на камеру только для вашего закрытого альбома на телефоне, чтобы потом пересматривать на расстоянии?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Как ты относишься к идее секса на камеру только для вашего закрытого альбома на телефоне, чтобы потом пересматривать на расстоянии?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Что тебя сильнее всего цепляет в моменте, когда партнёр стонет твоё имя или шепчет «не останавливайся, ещё глубже»?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Что тебя сильнее всего цепляет в моменте, когда партнёр стонет твоё имя или шепчет «не останавливайся, ещё глубже»?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Какой вид сверху — когда на тебе двигаются в полном темпе или когда приподнимаются и дразнят самым кончиком — заводит тебя больше?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Какой вид сверху — когда на тебе двигаются в полном темпе или когда приподнимаются и дразнят самым кончиком — заводит тебя больше?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Есть ли место на теле партнёра, которое тебе хочется буквально целовать, сосать и облизывать дольше десяти минут подряд?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Есть ли место на теле партнёра, которое тебе хочется буквально целовать, сосать и облизывать дольше десяти минут подряд?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Что тебе нравится в лёгком сопротивлении в ролевой игре по взаимному согласию, когда партнёра «прижимают» к матрасу и берут полностью под контроль?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Что тебе нравится в лёгком сопротивлении в ролевой игре по взаимному согласию, когда партнёра «прижимают» к матрасу и берут полностью под контроль?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Какую фантазию с утренним душем, мыльной пеной и скользкими прикосновениями по голому телу ты хочешь воплотить первой?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Какую фантазию с утренним душем, мыльной пеной и скользкими прикосновениями по голому телу ты хочешь воплотить первой?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Что заводит тебя сильнее: когда партнёр просит кончить прямо сейчас или когда заставляет терпеть и выпрашивать разрешение?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Что заводит тебя сильнее: когда партнёр просит кончить прямо сейчас или когда заставляет терпеть и выпрашивать разрешение?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Какой эпизод нашей интимной жизни ты до сих пор считаешь эталоном страсти, который хочется повторить и превзойти?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Какой эпизод нашей интимной жизни ты до сих пор считаешь эталоном страсти, который хочется повторить и превзойти?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Что бы ты хотел услышать от меня в голосовом в 2 часа ночи, если мы не вместе, чтобы сразу схватиться за себя?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Что бы ты хотел услышать от меня в голосовом в 2 часа ночи, если мы не вместе, чтобы сразу схватиться за себя?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Насколько тебя заводит мысль о том, чтобы снять презерватив/продолжить без спешки или растянуть финальный камшот так, чтобы дрожали колени?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Насколько тебя заводит мысль о том, чтобы снять презерватив/продолжить без спешки или растянуть финальный камшот так, чтобы дрожали колени?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Какое ощущение от моего рта или рук на твоих самых интимных местах тебе снится или вспоминается чаще остальных?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Какое ощущение от моего рта или рук на твоих самых интимных местах тебе снится или вспоминается чаще остальных?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Что самое смелое ты бы попробовал с нашими телами в отеле с панорамными окнами или джакузи?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Что самое смелое ты бы попробовал с нашими телами в отеле с панорамными окнами или джакузи?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Если прямо сейчас мы отбросим всю скромность, какое одно 18+ желание ты хочешь реализовать со мной в ближайшие 24 часа?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Если прямо сейчас мы отбросим всю скромность, какое одно 18+ желание ты хочешь реализовать со мной в ближайшие 24 часа?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Что для тебя круче в финале жёсткого секса: когда партнёр выматывает тебя до дрожи быстрыми толчками или дожимает медленно до самой глубины?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Что для тебя круче в финале жёсткого секса: когда партнёр выматывает тебя до дрожи быстрыми толчками или дожимает медленно до самой глубины?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_truth', 'HOT', 'Насколько сильно тебя заводит идея устроить внезапный оральный секс посреди обычного вечера без долгого вступления?', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_truth' AND level = 'HOT' AND question_text = 'Насколько сильно тебя заводит идея устроить внезапный оральный секс посреди обычного вечера без долгого вступления?'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Отправь откровенное фото/видео в возбуждённом состоянии (стоящий член или мокрая киска без белья — на твой уровень смелости).', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Отправь откровенное фото/видео в возбуждённом состоянии (стоящий член или мокрая киска без белья — на твой уровень смелости).'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Запиши 20-секундное голосовое прямо во время того, как ты дрочишь или ласкаешь киску — со стонами и моим именем.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Запиши 20-секундное голосовое прямо во время того, как ты дрочишь или ласкаешь киску — со стонами и моим именем.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Сними кружочек или короткое видео, как ты медленно гладишь себя без белья крупным планом, глядя в камеру.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Сними кружочек или короткое видео, как ты медленно гладишь себя без белья крупным планом, глядя в камеру.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Распиши в одном максимально грязном сообщении весь сценарий: от минета/куни до того, куда и как кончаешь.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Распиши в одном максимально грязном сообщении весь сценарий: от минета/куни до того, куда и как кончаешь.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Запиши голосовое с настоящим звуком поцелуев и слюны на пальцах, изображая оральные ласки и шепча, что хочешь сделать со мной.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Запиши голосовое с настоящим звуком поцелуев и слюны на пальцах, изображая оральные ласки и шепча, что хочешь сделать со мной.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Сделай горячее фото спереди или сзади раком без трусиков специально для этого раунда.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Сделай горячее фото спереди или сзади раком без трусиков специально для этого раунда.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Включи диктофон и наговори 30 секунд грязного dirty talk без всякой цензуры — ровно так, как хочешь слышать во время траха.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Включи диктофон и наговори 30 секунд грязного dirty talk без всякой цензуры — ровно так, как хочешь слышать во время траха.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Потрогай себя до самого края оргазма, остановись на 10 секунд и сразу отправь фото или видео себя на пике возбуждения.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Потрогай себя до самого края оргазма, остановись на 10 секунд и сразу отправь фото или видео себя на пике возбуждения.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Если ты девушка — сними на видео крупно, как раздвигаешь половые губы и гладишь мокрый клитор; если парень — как медленно дрочишь стоящий член.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Если ты девушка — сними на видео крупно, как раздвигаешь половые губы и гладишь мокрый клитор; если парень — как медленно дрочишь стоящий член.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Отправь мне прямую 18+ команду прямо на сейчас (например: «разденься, потрогай себя и запиши мне видео/звук»).', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Отправь мне прямую 18+ команду прямо на сейчас (например: «разденься, потрогай себя и запиши мне видео/звук»).'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Запиши видео, как ты берёшь палец (или игрушку) глубоко в рот, глядя прямо в камеру с обильной слюной.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Запиши видео, как ты берёшь палец (или игрушку) глубоко в рот, глядя прямо в камеру с обильной слюной.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Опиши по шагам прямо в чат: что с тобой происходит прямо сейчас, как сильно возбуждён и что хочешь сделать, чтобы кончить.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Опиши по шагам прямо в чат: что с тобой происходит прямо сейчас, как сильно возбуждён и что хочешь сделать, чтобы кончить.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Прими на кровати самую откровенную позу (раком или широко раздвинув ноги) и отправь фото с таймером или без лица.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Прими на кровати самую откровенную позу (раком или широко раздвинув ноги) и отправь фото с таймером или без лица.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Включи видеозвонок на 2 минуты (или отправь видео), где ты полностью без одежды ласкаешь себя под мои команды.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Включи видеозвонок на 2 минуты (или отправь видео), где ты полностью без одежды ласкаешь себя под мои команды.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Напиши в деталях самую пошлую фантазию с окончанием в рот/на лицо или кримпаем, от которой у тебя срывает крышу прямо сейчас.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Напиши в деталях самую пошлую фантазию с окончанием в рот/на лицо или кримпаем, от которой у тебя срывает крышу прямо сейчас.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Сними на видео финал: как ты доводишь себя до оргазма прямо под голос или сообщение партнёра (или покажи мокрые пальцы/сперму).', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Сними на видео финал: как ты доводишь себя до оргазма прямо под голос или сообщение партнёра (или покажи мокрые пальцы/сперму).'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Запиши грязное голосовое, в котором просишь партнёра сделать с тобой то, чего больше всего хочется в первую ночь встречи.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Запиши грязное голосовое, в котором просишь партнёра сделать с тобой то, чего больше всего хочется в первую ночь встречи.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Намочи пальцы слюной и сними крупным планом 10-секундное видео ласк члена или клитора/входа в киску.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Намочи пальцы слюной и сними крупным планом 10-секундное видео ласк члена или клитора/входа в киску.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Сделай два фото подряд: сначала твоё возбуждённое лицо крупно, затем — низ тела без белья.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Сделай два фото подряд: сначала твоё возбуждённое лицо крупно, затем — низ тела без белья.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Напиши откровенный мини-рассказ на 6–8 строк о нашем жёстком сексе в позе догги-стайл или 69.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Напиши откровенный мини-рассказ на 6–8 строк о нашем жёстком сексе в позе догги-стайл или 69.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Запиши голосовое с отсчётом до оргазма: как ты ускоряешь темп рукой и не можешь сдерживать стоны.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Запиши голосовое с отсчётом до оргазма: как ты ускоряешь темп рукой и не можешь сдерживать стоны.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Сфотографируй себя с игрушкой или покажи рукой, насколько сильно возбуждён прямо сейчас.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Сфотографируй себя с игрушкой или покажи рукой, насколько сильно возбуждён прямо сейчас.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Придумай прямо сейчас жёсткий сценарий нашей ролевой ночи 18+ с ролями и словами, которые нельзя нарушать.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Придумай прямо сейчас жёсткий сценарий нашей ролевой ночи 18+ с ролями и словами, которые нельзя нарушать.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Выполни прямой 18+ каприз партнёра прямо сейчас на камеру или в голосовом (в пределах вашего взаимного согласия).', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Выполни прямой 18+ каприз партнёра прямо сейчас на камеру или в голосовом (в пределах вашего взаимного согласия).'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Сделай «двойной удар»: одновременно отправь грязное голосовое и максимально откровенное фото без белья прямо сейчас.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Сделай «двойной удар»: одновременно отправь грязное голосовое и максимально откровенное фото без белья прямо сейчас.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Сними всю одежду и отправь максимально откровенное фото полностью голым (на один просмотр или в чат по вашему правилу).', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Сними всю одежду и отправь максимально откровенное фото полностью голым (на один просмотр или в чат по вашему правилу).'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Запиши 30-секундное голосовое, пока реально ласкаешь свой член или клитор, чтобы были слышны реальные вздохи, влажные звуки и сбившееся дыхание.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Запиши 30-секундное голосовое, пока реально ласкаешь свой член или клитор, чтобы были слышны реальные вздохи, влажные звуки и сбившееся дыхание.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Отправь крупный план между ног без белья — покажи возбуждение максимально откровенно и без стеснения.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Отправь крупный план между ног без белья — покажи возбуждение максимально откровенно и без стеснения.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Запиши кружочек или короткое видео (10–15 секунд), как ты медленно гладишь себя без белья или двигаешь рукой в ритме.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Запиши кружочек или короткое видео (10–15 секунд), как ты медленно гладишь себя без белья или двигаешь рукой в ритме.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Напиши максимально грязное и прямое сообщение без цензуры: опиши в деталях, как трахаешь партнёра раком или сидишь сверху до срыва голоса.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Напиши максимально грязное и прямое сообщение без цензуры: опиши в деталях, как трахаешь партнёра раком или сидишь сверху до срыва голоса.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Включи таймер на 2 минуты, доведи себя почти до самого пика рукой, остановись на грани и запиши голосовое прямо в этой дрожи.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Включи таймер на 2 минуты, доведи себя почти до самого пика рукой, остановись на грани и запиши голосовое прямо в этой дрожи.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Сделай фото с двух ракурсов полностью без белья — спереди и со спины в позе на четвереньках или у кровати.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Сделай фото с двух ракурсов полностью без белья — спереди и со спины в позе на четвереньках или у кровати.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Запиши голосовое с подробным описанием орального секса: что именно ты прямо сейчас делаешь языком, губами и ртом на члене или киске партнёра.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Запиши голосовое с подробным описанием орального секса: что именно ты прямо сейчас делаешь языком, губами и ртом на члене или киске партнёра.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Отправь партнёру 18+ текстовый приказ на 3 минуты: скажи, какую именно точку ласкать, в каком темпе и запрети кончать без твоего слова.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Отправь партнёру 18+ текстовый приказ на 3 минуты: скажи, какую именно точку ласкать, в каком темпе и запрети кончать без твоего слова.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Сделай откровенный кружочек снизу вверх без одежды, прикусив губу или высунув язык в конце.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Сделай откровенный кружочек снизу вверх без одежды, прикусив губу или высунув язык в конце.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Сфотографируй свои бёдра и ягодицы полностью голыми в максимально открытой позе на кровати.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Сфотографируй свои бёдра и ягодицы полностью голыми в максимально открытой позе на кровати.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Запиши аудио на 25 секунд, где честно и грязно материшься от возбуждения и просишь партнёра кончить прямо туда, куда хочешь больше всего.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Запиши аудио на 25 секунд, где честно и грязно материшься от возбуждения и просишь партнёра кончить прямо туда, куда хочешь больше всего.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Потрогай соски, живот и спустись рукой в самый пах на 1 минуту, затем отправь фото в ту секунду, когда тело максимально напряжено от желания.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Потрогай соски, живот и спустись рукой в самый пах на 1 минуту, затем отправь фото в ту секунду, когда тело максимально напряжено от желания.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Напиши детальную эротическую сцену про вас двоих на 6–8 строк — с позами, минетом, куни и грязными словами, ничего не сглаживая.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Напиши детальную эротическую сцену про вас двоих на 6–8 строк — с позами, минетом, куни и грязными словами, ничего не сглаживая.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Запиши видео-кружочек на 10 секунд, где ты имитируешь медленные движения губами и языком на камеру, глядя прямо в глаза.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Запиши видео-кружочек на 10 секунд, где ты имитируешь медленные движения губами и языком на камеру, глядя прямо в глаза.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Отправь партнёру фото в душе полностью голым и мокрым с фокусом на самые горячие участки тела.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Отправь партнёру фото в душе полностью голым и мокрым с фокусом на самые горячие участки тела.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Включи диктофон и запиши реальные стоны в течение 20 секунд, представляя, как партнёр берёт тебя жёстко и глубоко.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Включи диктофон и запиши реальные стоны в течение 20 секунд, представляя, как партнёр берёт тебя жёстко и глубоко.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Попроси партнёра выбрать, какую часть тела ему показать крупным планом без белья прямо сейчас — и немедленно сфотографируй.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Попроси партнёра выбрать, какую часть тела ему показать крупным планом без белья прямо сейчас — и немедленно сфотографируй.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Запиши голосовое, в котором отдаёшь жёсткий приказ: «разденься полностью прямо сейчас, ляг и пришли фото отчёт, пока я тебя оцениваю».', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Запиши голосовое, в котором отдаёшь жёсткий приказ: «разденься полностью прямо сейчас, ляг и пришли фото отчёт, пока я тебя оцениваю».'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Сделай фото, сидя или стоя на коленях перед камерой без белья с максимально вызывающим взглядом.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Сделай фото, сидя или стоя на коленях перед камерой без белья с максимально вызывающим взглядом.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Опиши текстом в 4–5 предложениях, как бы выглядел ваш жесткий утренний трах вместо будильника с точностью до движений.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Опиши текстом в 4–5 предложениях, как бы выглядел ваш жесткий утренний трах вместо будильника с точностью до движений.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Запиши 15-секундный кружочек под одеялом без одежды, на котором видны плечи, шея и движение руки под простынёй.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Запиши 15-секундный кружочек под одеялом без одежды, на котором видны плечи, шея и движение руки под простынёй.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Напиши три самых грязных комплимента члену или киске партнёра и отправь каждый отдельным сообщением.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Напиши три самых грязных комплимента члену или киске партнёра и отправь каждый отдельным сообщением.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Сфотографируй игрушку или предмет, которым можешь доставить себе или партнёру удовольствие, и опиши в голосовом, как именно применишь.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Сфотографируй игрушку или предмет, которым можешь доставить себе или партнёру удовольствие, и опиши в голосовом, как именно применишь.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Запиши аудио с ролью «строгого доминанта» на 30 секунд: поставь условия, в какой позе и как долго партнёр должен терпеть до твоего разрешения.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Запиши аудио с ролью «строгого доминанта» на 30 секунд: поставь условия, в какой позе и как долго партнёр должен терпеть до твоего разрешения.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Отправь фото крупным планом твоих пальцев у собственных губ или между бёдер, максимально влажно и откровенно.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Отправь фото крупным планом твоих пальцев у собственных губ или между бёдер, максимально влажно и откровенно.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Сделай короткий 5-секундный ролик без звука или со звуком (на один просмотр), как проводишь рукой от груди вниз до самого паха без одежды.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Сделай короткий 5-секундный ролик без звука или со звуком (на один просмотр), как проводишь рукой от груди вниз до самого паха без одежды.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Напиши партнёру «чек-лист 18+ на сегодня»: 3 обязательных действия на видеозвонке или при встрече, включая минет, куни или позу до финала.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Напиши партнёру «чек-лист 18+ на сегодня»: 3 обязательных действия на видеозвонке или при встрече, включая минет, куни или позу до финала.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Запиши голосовое на 20 секунд, где признаёшься, от какой моей фразы или детали тела ты способен кончить буквально за минуту.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Запиши голосовое на 20 секунд, где признаёшься, от какой моей фразы или детали тела ты способен кончить буквально за минуту.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Сфотографируй себя полностью голым у зеркала в полный рост или до колен и отправь с подписью «вся твоя/твой на сегодня».', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Сфотографируй себя полностью голым у зеркала в полный рост или до колен и отправь с подписью «вся твоя/твой на сегодня».'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Проведи на себе сеанс «стоп-старт» 90 секунд без белья, а затем сразу запиши дрожащий кружочек, где тяжело дышишь и смотришь в камеру.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Проведи на себе сеанс «стоп-старт» 90 секунд без белья, а затем сразу запиши дрожащий кружочек, где тяжело дышишь и смотришь в камеру.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Отправь текстовый сценарий вашего идеального «двойного финала» — где ты кончаешь в позе 69 или во время глубокого проникновения.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Отправь текстовый сценарий вашего идеального «двойного финала» — где ты кончаешь в позе 69 или во время глубокого проникновения.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Запиши голосовое, в котором по минутам расписываешь, как будешь вылизывать или отсасывать партнёру сегодня/при встрече.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Запиши голосовое, в котором по минутам расписываешь, как будешь вылизывать или отсасывать партнёру сегодня/при встрече.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Сделай откровенное фото со спины, слегка прогнув поясницу на кровати полностью без белья.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Сделай откровенное фото со спины, слегка прогнув поясницу на кровати полностью без белья.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Запиши кружочек в полной темноте со вспышкой на 5 секунд или тусклой лампой, показав обнажённое тело в движении.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Запиши кружочек в полной темноте со вспышкой на 5 секунд или тусклой лампой, показав обнажённое тело в движении.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Попроси партнёра назвать тебе темп и место, трогай себя ровно 1 минуту по его текстовым командам в реальном времени и отчитайся голосом.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Попроси партнёра назвать тебе темп и место, трогай себя ровно 1 минуту по его текстовым командам в реальном времени и отчитайся голосом.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Напиши 5 самых горячих слов или коротких фраз, которые хочешь слышать от партнёра прямо в момент его или твоего оргазма.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Напиши 5 самых горячих слов или коротких фраз, которые хочешь слышать от партнёра прямо в момент его или твоего оргазма.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Сделай крупное фото без одежды после того, как немного потрогал себя, чтобы на теле были видны следы реального возбуждения.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Сделай крупное фото без одежды после того, как немного потрогал себя, чтобы на теле были видны следы реального возбуждения.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Запиши аудио на 20 секунд в максимально покорной роли: выпрашивай у партнёра разрешение потрогать себя и пообещай выполнить всё, что скажет.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Запиши аудио на 20 секунд в максимально покорной роли: выпрашивай у партнёра разрешение потрогать себя и пообещай выполнить всё, что скажет.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Отправь партнёру голосовое-инструкцию для его рук прямо сейчас, ведя его буквально каждые 5 секунд по голосовому таймеру.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Отправь партнёру голосовое-инструкцию для его рук прямо сейчас, ведя его буквально каждые 5 секунд по голосовому таймеру.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Сфотографируй свою позу, в которой прямо сейчас хотел бы принимать партнёра без одежды (можно без лица).', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Сфотографируй свою позу, в которой прямо сейчас хотел бы принимать партнёра без одежды (можно без лица).'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Напиши откровенное признание, куда именно хочешь, чтобы сперма или влага попали в ваш самый жаркий вечер, и почему это тебя заводит.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Напиши откровенное признание, куда именно хочешь, чтобы сперма или влага попали в ваш самый жаркий вечер, и почему это тебя заводит.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Запиши 15-секундный кружочек, где облизываешь пальцы и медленно спускаешь руку за край кадра.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Запиши 15-секундный кружочек, где облизываешь пальцы и медленно спускаешь руку за край кадра.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Сделай фото груди или паха с каплями воды или смазки/масла, чтобы кожа блестела на свету.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Сделай фото груди или паха с каплями воды или смазки/масла, чтобы кожа блестела на свету.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Запиши голосовое, в котором называешь все 3 позы ближайшей ночи и командуешь партнёру выбрать первую прямо сейчас.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Запиши голосовое, в котором называешь все 3 позы ближайшей ночи и командуешь партнёру выбрать первую прямо сейчас.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Потрогай себя 45 секунд, прикусив губу, затем запиши видео без лишних слов — только взгляд в камеру и сбившееся дыхание.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Потрогай себя 45 секунд, прикусив губу, затем запиши видео без лишних слов — только взгляд в камеру и сбившееся дыхание.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Отправь максимально откровенный текст про то, как хочешь использовать рот партнёра или собственный рот в следующем орале.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Отправь максимально откровенный текст про то, как хочешь использовать рот партнёра или собственный рот в следующем орале.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Сфотографируй себя в позе раком на кровати без белья (если комфортно — на один просмотр) с короткой дерзкой подписью.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Сфотографируй себя в позе раком на кровати без белья (если комфортно — на один просмотр) с короткой дерзкой подписью.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Запиши аудио, в котором описываешь звук, запах и ощущения от вашего самого жёсткого секса, не скрывая ни одной детали.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Запиши аудио, в котором описываешь звук, запах и ощущения от вашего самого жёсткого секса, не скрывая ни одной детали.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Отправь партнёру приказ записать в ответ 15-секундное видео или голосовое прямо в процессе ласки без белья.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Отправь партнёру приказ записать в ответ 15-секундное видео или голосовое прямо в процессе ласки без белья.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Сделай крупное фото своей руки на голых ягодицах или между ног с подписью «здесь должны быть твои руки/губы».', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Сделай крупное фото своей руки на голых ягодицах или между ног с подписью «здесь должны быть твои руки/губы».'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Напиши партнёру подробную грязную фантазию о сексе на балконе, в машине или в примерочной, где вы трахаетесь молча, стараясь не кричать.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Напиши партнёру подробную грязную фантазию о сексе на балконе, в машине или в примерочной, где вы трахаетесь молча, стараясь не кричать.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Запиши 20-секундный кружочек без верха, глядя снизу вверх, и скажи голосом, от которого мурашки, чего именно ты сейчас жаждешь.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Запиши 20-секундный кружочек без верха, глядя снизу вверх, и скажи голосом, от которого мурашки, чего именно ты сейчас жаждешь.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Включи воду в душе или просто в тишине погладь себя без одежды 1 минуту, потом отправь фото результата и краткий отчёт голосом.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Включи воду в душе или просто в тишине погладь себя без одежды 1 минуту, потом отправь фото результата и краткий отчёт голосом.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Напиши прямо сейчас без цензуры, что бы ты сделал с моим телом за 15 минут, если бы я оказался в твоей постели через секунду.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Напиши прямо сейчас без цензуры, что бы ты сделал с моим телом за 15 минут, если бы я оказался в твоей постели через секунду.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Запиши голосовое на 15 секунд с имитацией реального темпа дыхания перед самым оргазмом, не сдерживая стонов.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Запиши голосовое на 15 секунд с имитацией реального темпа дыхания перед самым оргазмом, не сдерживая стонов.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Сделай провокационное фото лёжа на спине с широко разведёнными или согнутыми ногами без белья (на один просмотр).', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Сделай провокационное фото лёжа на спине с широко разведёнными или согнутыми ногами без белья (на один просмотр).'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Отправь партнёру текстовую ставку: кто первым сдастся и кончит во время вашего ближайшего созвона или переписки, исполняет любое 18+ желание проигравшего.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Отправь партнёру текстовую ставку: кто первым сдастся и кончит во время вашего ближайшего созвона или переписки, исполняет любое 18+ желание проигравшего.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Запиши кружочек, где открыто призываешь партнёра раздеться прямо сейчас и присоединиться к тебе хотя бы через экран.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Запиши кружочек, где открыто призываешь партнёра раздеться прямо сейчас и присоединиться к тебе хотя бы через экран.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Сфотографируй то место на своём теле, которое прямо сейчас пульсирует от возбуждения сильнее всего.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Сфотографируй то место на своём теле, которое прямо сейчас пульсирует от возбуждения сильнее всего.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Запиши аудио-дразнилку: сначала нежный шёпот, а через 5 секунд резкий грязный приказ, от которого срывает крышу.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Запиши аудио-дразнилку: сначала нежный шёпот, а через 5 секунд резкий грязный приказ, от которого срывает крышу.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Напиши откровенную историю о вашем «идеальном кримпае или оральном финале» в деталях, чтобы партнёр читал и заводился.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Напиши откровенную историю о вашем «идеальном кримпае или оральном финале» в деталях, чтобы партнёр читал и заводился.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Сделай короткий ролик, как медленно стягиваешь трусики/бельё вниз с бёдер и остаёшься полностью голым в кадре.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Сделай короткий ролик, как медленно стягиваешь трусики/бельё вниз с бёдер и остаёшься полностью голым в кадре.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Отправь голосовое, в котором описываешь три вещи, которые заставишь партнёра делать ртом и руками на вашей ближайшей ночи.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Отправь голосовое, в котором описываешь три вещи, которые заставишь партнёра делать ртом и руками на вашей ближайшей ночи.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Сфотографируй себя у стены или на столе без одежды так, чтобы сразу было понятно, какую позу ты предлагаешь.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Сфотографируй себя у стены или на столе без одежды так, чтобы сразу было понятно, какую позу ты предлагаешь.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Запиши кружочек с мокрыми волосами или вспотевшей от возбуждения кожей, сказав шёпотом «я на пределе».', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Запиши кружочек с мокрыми волосами или вспотевшей от возбуждения кожей, сказав шёпотом «я на пределе».'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Напиши партнёру прямой 18+ ультиматум на ближайший час: или он выполняет одно твоё откровенное задание на камеру, или должен тебе долгий орал при встрече.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Напиши партнёру прямой 18+ ультиматум на ближайший час: или он выполняет одно твоё откровенное задание на камеру, или должен тебе долгий орал при встрече.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Запиши аудио в самом низком тембре, прося партнёра кончить вместе с тобой на счёт «три» в сегодняшнем раунде.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Запиши аудио в самом низком тембре, прося партнёра кончить вместе с тобой на счёт «три» в сегодняшнем раунде.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Сделай максимально горячее селфи полностью без одежды в зеркале (можно без лица) с подписью «жду отчёт и твой ход».', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Сделай максимально горячее селфи полностью без одежды в зеркале (можно без лица) с подписью «жду отчёт и твой ход».'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Отправь партнёру сообщение с описанием того, как сильно ты хочешь почувствовать его тело внутри или на себе прямо в эту секунду.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Отправь партнёру сообщение с описанием того, как сильно ты хочешь почувствовать его тело внутри или на себе прямо в эту секунду.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Запиши 15-секундное видео, где одной рукой держишь камеру, а второй откровенно ласкаешь себя до лёгкого стона.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Запиши 15-секундное видео, где одной рукой держишь камеру, а второй откровенно ласкаешь себя до лёгкого стона.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Подари партнёру финальное голосовое этого раунда: доведи свой голос до настоящего срыва и скажи, что он/она сводит тебя с ума каждую ночь.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Подари партнёру финальное голосовое этого раунда: доведи свой голос до настоящего срыва и скажи, что он/она сводит тебя с ума каждую ночь.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Опиши в двух самых откровенных предложениях, чем именно ты бы закончил наш онлайн-сеанс прямо сейчас, если бы мы были в одной кровати.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Опиши в двух самых откровенных предложениях, чем именно ты бы закончил наш онлайн-сеанс прямо сейчас, если бы мы были в одной кровати.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Сделай финальный дерзкий жест в кружочке — сними одну руку со своего голого тела в кадр, улыбнись и прошепчи «дальше — только хардкор».', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Сделай финальный дерзкий жест в кружочке — сними одну руку со своего голого тела в кадр, улыбнись и прошепчи «дальше — только хардкор».'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_online', 'HOT', 'Доведи себя рукой до самого края (без финала или с финалом по желанию партнёра) и отправь голосовое сразу после паузы, ничего не скрывая.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_online' AND level = 'HOT' AND question_text = 'Доведи себя рукой до самого края (без финала или с финалом по желанию партнёра) и отправь голосовое сразу после паузы, ничего не скрывая.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Сделай партнёру страстный оральный секс (минет или куни) минимум 3 минуты — медленно, с обильной слюной и зрительным контактом.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Сделай партнёру страстный оральный секс (минет или куни) минимум 3 минуты — медленно, с обильной слюной и зрительным контактом.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Возьми член в рот максимально глубоко (или вылизывай клитор и вход в киску максимально интенсивно), не останавливаясь 2 минуты.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Возьми член в рот максимально глубоко (или вылизывай клитор и вход в киску максимально интенсивно), не останавливаясь 2 минуты.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Займитесь сексом в позе 69 минимум 3 минуты, стараясь одновременно довести друг друга языком и ртом.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Займитесь сексом в позе 69 минимум 3 минуты, стараясь одновременно довести друг друга языком и ртом.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Поставьте партнёра раком (догги-стайл) и трахайтесь минимум 2–3 минуты с хваткой за бёдра, шлепками и тягой за волосы.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Поставьте партнёра раком (догги-стайл) и трахайтесь минимум 2–3 минуты с хваткой за бёдра, шлепками и тягой за волосы.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Фейс-ситтинг: девушка садится киской прямо на лицо партнёра на 2 минуты, а он вылизывает её с полным напором.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Фейс-ситтинг: девушка садится киской прямо на лицо партнёра на 2 минуты, а он вылизывает её с полным напором.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Сделай партнёру минет или куни с добавлением пальцев: одной рукой ласкай основание/яйца или введи 1–2 пальца внутрь киски в ритме языка.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Сделай партнёру минет или куни с добавлением пальцев: одной рукой ласкай основание/яйца или введи 1–2 пальца внутрь киски в ритме языка.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Дразни вход головкой члена (или клитор языком) ровно 2 минуты, не входя до конца, пока партнёр сам не начнёт умолять.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Дразни вход головкой члена (или клитор языком) ровно 2 минуты, не входя до конца, пока партнёр сам не начнёт умолять.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Секс в миссионерской позе с ногами на плечах — глубоко, глядя прямо в глаза и сжимая горло или держа руки над головой.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Секс в миссионерской позе с ногами на плечах — глубоко, глядя прямо в глаза и сжимая горло или держа руки над головой.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Поза наездницы (или обратная наездница) — активный партнёр сверху полностью задаёт темп минимум 2 минуты.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Поза наездницы (или обратная наездница) — активный партнёр сверху полностью задаёт темп минимум 2 минуты.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Возьмите вибратор или секс-игрушку и используйте её на клиторе/внутри прямо во время поцелуев, минета или секса.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Возьмите вибратор или секс-игрушку и используйте её на клиторе/внутри прямо во время поцелуев, минета или секса.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Секс перед зеркалом в любой выбранной позе — смотрите в отражение, как входят тела и двигаются руки.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Секс перед зеркалом в любой выбранной позе — смотрите в отражение, как входят тела и двигаются руки.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Лёгкое доминирование: свяжи партнёру руки (ремнём/лентой) и сделай с ним всё, что захочешь, в ближайшие 5 минут.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Лёгкое доминирование: свяжи партнёру руки (ремнём/лентой) и сделай с ним всё, что захочешь, в ближайшие 5 минут.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Сделай партнёру быстрый жёсткий квики стоя у стены или на краю стола/дивана (можно даже не снимая всю одежду целиком).', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Сделай партнёру быстрый жёсткий квики стоя у стены или на краю стола/дивана (можно даже не снимая всю одежду целиком).'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Дрочка или фингеринг до самого края оргазма, остановка на 5 секунд, и повтор 3 раза подряд (эджинг).', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Дрочка или фингеринг до самого края оргазма, остановка на 5 секунд, и повтор 3 раза подряд (эджинг).'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Во время секса раком (или миссионерской) партнёр должен беспрерывно говорить грязные слова и команды вслух.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Во время секса раком (или миссионерской) партнёр должен беспрерывно говорить грязные слова и команды вслух.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Титфак или трение члена между грудями с добавлением слюны/смазки, выводя головку прямо ко рту для поцелуев и сосания.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Титфак или трение члена между грудями с добавлением слюны/смазки, выводя головку прямо ко рту для поцелуев и сосания.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Доведите одного из партнёров до яркого оргазма исключительно ртом и руками, не переходя к обычному проникновению.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Доведите одного из партнёров до яркого оргазма исключительно ртом и руками, не переходя к обычному проникновению.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Если делаете орал прямо сейчас — парень может кончить в рот/на лицо/на грудь (или довести девушку до сквирта/мощного оргазма на лице), по обоюдному желанию!', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Если делаете орал прямо сейчас — парень может кончить в рот/на лицо/на грудь (или довести девушку до сквирта/мощного оргазма на лице), по обоюдному желанию!'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Прижми партнёра лицом в подушку и трахай сзади в жёстком ритме 2 минуты с громкими шлепками по ягодицам.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Прижми партнёра лицом в подушку и трахай сзади в жёстком ритме 2 минуты с громкими шлепками по ягодицам.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Лёгкие ласки анала пальцем или языком (римминг) со смазкой во время минета, куни или секса (строго при комфорте обоих).', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Лёгкие ласки анала пальцем или языком (римминг) со смазкой во время минета, куни или секса (строго при комфорте обоих).'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'После того как один из вас кончил, сделай перерыв ровно 2 минуты в обнимку и сразу переходите к ласкам для второго захода.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'После того как один из вас кончил, сделай перерыв ровно 2 минуты в обнимку и сразу переходите к ласкам для второго захода.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Поза «сплющенный догги» (партнёрша лежит на животе с подушкой под тазом) — максимально глубокие и плотные толчки 2 минуты.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Поза «сплющенный догги» (партнёрша лежит на животе с подушкой под тазом) — максимально глубокие и плотные толчки 2 минуты.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Разреши партнёру достать телефон и снять короткое 15-секундное хоум-видео этого момента (минет, куни или секс) только в ваш личный архив.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Разреши партнёру достать телефон и снять короткое 15-секундное хоум-видео этого момента (минет, куни или секс) только в ваш личный архив.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Исполни прямо сейчас одну конкретную 18+ фантазию, которую партнёр назовёт вслух (орал, поза, роль или место).', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Исполни прямо сейчас одну конкретную 18+ фантазию, которую партнёр назовёт вслух (орал, поза, роль или место).'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Сыграйте финальный раунд «до победного»: выберите любимую позу прямо сейчас и доведите обоих до мощного оргазма без ограничений по времени.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Сыграйте финальный раунд «до победного»: выберите любимую позу прямо сейчас и доведите обоих до мощного оргазма без ограничений по времени.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Сними с партнёра всю одежду до последней нитки и 3 минуты делай ему/ей глубокий оральный секс (минет или куни) без остановок.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Сними с партнёра всю одежду до последней нитки и 3 минуты делай ему/ей глубокий оральный секс (минет или куни) без остановок.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Займите позу 69 на 3 минуты: доведите друг друга языком и губами почти до самого финала, глядя и чувствуя дыхание на коже.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Займите позу 69 на 3 минуты: доведите друг друга языком и губами почти до самого финала, глядя и чувствуя дыхание на коже.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Поставьте таймер на 2 минуты: один встаёт раком на краю кровати, второй ласкает ягодицы, киску или член сзади языком и пальцами.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Поставьте таймер на 2 минуты: один встаёт раком на краю кровати, второй ласкает ягодицы, киску или член сзади языком и пальцами.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Переходите сразу к сексу в позе наездница: пусть партнёр сверху задаёт максимально жёсткий или вязкий ритм минимум 3 минуты.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Переходите сразу к сексу в позе наездница: пусть партнёр сверху задаёт максимально жёсткий или вязкий ритм минимум 3 минуты.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Сыграйте в «оральный приказ»: партнёр на коленях или у края кровати делает минет/куни 2 минуты, а принимающий полностью управляет глубиной и темпом руками.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Сыграйте в «оральный приказ»: партнёр на коленях или у края кровати делает минет/куни 2 минуты, а принимающий полностью управляет глубиной и темпом руками.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Прижмите партнёра лицом к стене или к большому зеркалу, слегка наклоните вперёд и возьмите сзади в позе догги-стайл на 3 минуты.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Прижмите партнёра лицом к стене или к большому зеркалу, слегка наклоните вперёд и возьмите сзади в позе догги-стайл на 3 минуты.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Доведи партнёра рукой и ртом до первого пика (или почти до оргазма), остановись ровно на 10 секунд, чтобы вдохнуть, и войди максимально глубоко.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Доведи партнёра рукой и ртом до первого пика (или почти до оргазма), остановись ровно на 10 секунд, чтобы вдохнуть, и войди максимально глубоко.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Устройте 3 минуты влажных оральных ласк + пальцы внутри (по комфорту), чтобы партнёр буквально сжимал простыни от удовольствия.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Устройте 3 минуты влажных оральных ласк + пальцы внутри (по комфорту), чтобы партнёр буквально сжимал простыни от удовольствия.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Посади партнёра на край стола или тумбы, раздвинь ноги и 2 минуты активно работай языком, губами и поцелуями между бёдер.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Посади партнёра на край стола или тумбы, раздвинь ноги и 2 минуты активно работай языком, губами и поцелуями между бёдер.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Намажь самые чувствительные зоны тёплым маслом или смазкой и 2 минуты интенсивно дрочи или массируй клитор/головку партнёра прямо перед проникновением.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Намажь самые чувствительные зоны тёплым маслом или смазкой и 2 минуты интенсивно дрочи или массируй клитор/головку партнёра прямо перед проникновением.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Смените три позы подряд за один 6-минутный заход: по 2 минуты в миссионерской, раком и сверху без долгой паузы между ними.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Смените три позы подряд за один 6-минутный заход: по 2 минуты в миссионерской, раком и сверху без долгой паузы между ними.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Лягте на бок сзади в позу «ложка», проникни глубоко и двигайся медленно 3 минуты, второй рукой активно стимулируя клитор или прижимая грудь.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Лягте на бок сзади в позу «ложка», проникни глубоко и двигайся медленно 3 минуты, второй рукой активно стимулируя клитор или прижимая грудь.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Сыграйте в «без рук»: тот, кто доставляет удовольствие, может использовать только губы, язык, зубы и собственное тело 2 минуты.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Сыграйте в «без рук»: тот, кто доставляет удовольствие, может использовать только губы, язык, зубы и собственное тело 2 минуты.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Возьми партнёра стоя, подняв одну его ногу себе на бедро или прижав к шкафу/двери, и двигайся в активном темпе 2 минуты.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Возьми партнёра стоя, подняв одну его ногу себе на бедро или прижав к шкафу/двери, и двигайся в активном темпе 2 минуты.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Устройте жёсткий дразнящий эджинг: 3 минуты ласкай партнёра языком и рукой, останавливаясь на 5 секунд каждый раз, когда он/она говорит «я сейчас кончу».', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Устройте жёсткий дразнящий эджинг: 3 минуты ласкай партнёра языком и рукой, останавливаясь на 5 секунд каждый раз, когда он/она говорит «я сейчас кончу».'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Сделай партнёру 2 минуты глубокого минета или интенсивного куни, держа обе его руки зажатыми по бокам, чтобы он только принимал и стонал.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Сделай партнёру 2 минуты глубокого минета или интенсивного куни, держа обе его руки зажатыми по бокам, чтобы он только принимал и стонал.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Перейдите в душ под горячую воду и 4 минуты занимайтесь сексом или страстным оралом в мыльной пене, не торопясь к выходу.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Перейдите в душ под горячую воду и 4 минуты занимайтесь сексом или страстным оралом в мыльной пене, не торопясь к выходу.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Попроси партнёра лечь на спину, закинь его ноги себе на плечи и двигайся максимально глубоко 3 минуты, смотря прямо в глаза.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Попроси партнёра лечь на спину, закинь его ноги себе на плечи и двигайся максимально глубоко 3 минуты, смотря прямо в глаза.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Ляг полностью голым на кровать и разреши партнёру 3 минуты ласкать твой член/киску ртом и руками в абсолютно любом выбранном им ритме.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Ляг полностью голым на кровать и разреши партнёру 3 минуты ласкать твой член/киску ртом и руками в абсолютно любом выбранном им ритме.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Наденьте повязку на глаза тому, кто принимает удовольствие, и 3 минуты чередуй поцелуи шеи, шлепки по попе, пальцы и оральный секс без предупреждения.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Наденьте повязку на глаза тому, кто принимает удовольствие, и 3 минуты чередуй поцелуи шеи, шлепки по попе, пальцы и оральный секс без предупреждения.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Устройте секс-марафон с условием: 3 минуты активного траха, где каждые 30 секунд нужно шептать на ухо грязную фразу без стеснения.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Устройте секс-марафон с условием: 3 минуты активного траха, где каждые 30 секунд нужно шептать на ухо грязную фразу без стеснения.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Займи позу «обратная наездница» (спиной к партнёру) и двигайся 3 минуты так, чтобы открывался полный вид сзади.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Займи позу «обратная наездница» (спиной к партнёру) и двигайся 3 минуты так, чтобы открывался полный вид сзади.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Ласкай анальную зону партнёра (при обоюдном согласии и комфорте) чистыми пальцами со смазкой или языком во время орала или секса 1–2 минуты.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Ласкай анальную зону партнёра (при обоюдном согласии и комфорте) чистыми пальцами со смазкой или языком во время орала или секса 1–2 минуты.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Возьмите с собой вибратор или любимую игрушку в кровать на 3 минуты: совместите вибрацию на клиторе/головке с глубоким проникновением.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Возьмите с собой вибратор или любимую игрушку в кровать на 3 минуты: совместите вибрацию на клиторе/головке с глубоким проникновением.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Выйдите с партнёром на кухонный стол или диван в гостиной и устройте 3 минуты спонтанного секса в новом месте прямо сейчас.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Выйдите с партнёром на кухонный стол или диван в гостиной и устройте 3 минуты спонтанного секса в новом месте прямо сейчас.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Сыграйте в «кто первый застонет громче»: одновременно мастурбируйте друг перед другом на расстоянии ладони 2 минуты, затем помогите друг другу руками и ртом.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Сыграйте в «кто первый застонет громче»: одновременно мастурбируйте друг перед другом на расстоянии ладони 2 минуты, затем помогите друг другу руками и ртом.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Поставь партнёра на колени перед собой (у кровати или стула) и 2 минуты задавай ему оральный или ручной ритм одной ладонью на затылке.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Поставь партнёра на колени перед собой (у кровати или стула) и 2 минуты задавай ему оральный или ручной ритм одной ладонью на затылке.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Войди максимально медленно — буквально по сантиметру в течение 30 секунд — затем замри на полминуты внутри и только потом начинай двигаться 2 минуты.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Войди максимально медленно — буквально по сантиметру в течение 30 секунд — затем замри на полминуты внутри и только потом начинай двигаться 2 минуты.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Сделай партнёру 2 минуты страстных ласк «рот + рука» с большим количеством слюны или смазки на самом чувствительном месте.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Сделай партнёру 2 минуты страстных ласк «рот + рука» с большим количеством слюны или смазки на самом чувствительном месте.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Разденьтесь догола, встаньте перед зеркалом в полный рост: один стоит сзади, раздвигает бёдра второго и трахает/ласкает на виду у обоих 3 минуты.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Разденьтесь догола, встаньте перед зеркалом в полный рост: один стоит сзади, раздвигает бёдра второго и трахает/ласкает на виду у обоих 3 минуты.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Откажитесь от нежностей ровно на 3 минуты: жёсткий захват за талию, волосы или шею (комфортно), уверенные шлепки и глубокий темп до испарины.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Откажитесь от нежностей ровно на 3 минуты: жёсткий захват за талию, волосы или шею (комфортно), уверенные шлепки и глубокий темп до испарины.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Сядьте лицом к лицу (поза «лотос»): партнёр садится сверху, плотно обвивает ногами твою талию, и вы 3 минуты двигаетесь в едином ритме с глубокими поцелуями.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Сядьте лицом к лицу (поза «лотос»): партнёр садится сверху, плотно обвивает ногами твою талию, и вы 3 минуты двигаетесь в едином ритме с глубокими поцелуями.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Устройте «финальный запрос»: тот, кто ходит, громко называет, где именно хочет, чтобы партнёр кончил (внутрь/кримпай, грудь, рот, живот, попа), и оба стремятся к этому.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Устройте «финальный запрос»: тот, кто ходит, громко называет, где именно хочет, чтобы партнёр кончил (внутрь/кримпай, грудь, рот, живот, попа), и оба стремятся к этому.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Попроси партнёра лечь на живот, плотно сожми его бёдра, нависни сверху и медленно входи сзади 3 минуты, покусывая плечи и шею.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Попроси партнёра лечь на живот, плотно сожми его бёдра, нависни сверху и медленно входи сзади 3 минуты, покусывая плечи и шею.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Сделайте друг другу «горячую эстафету»: 90 секунд минет/куни — смена, ещё 90 секунд в обратную сторону — потом сразу переход в секс.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Сделайте друг другу «горячую эстафету»: 90 секунд минет/куни — смена, ещё 90 секунд в обратную сторону — потом сразу переход в секс.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Свяжи запястья партнёра шарфом или ремнём спереди (мягко и безопасно) и 3 минуты делай с его голым телом всё, что захочется, пока он смотрит.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Свяжи запястья партнёра шарфом или ремнём спереди (мягко и безопасно) и 3 минуты делай с его голым телом всё, что захочется, пока он смотрит.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Доведи партнёра исключительно пальцами и языком до настоящего оргазма прямо сейчас — без спешки, пока тело не начнёт дрожать.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Доведи партнёра исключительно пальцами и языком до настоящего оргазма прямо сейчас — без спешки, пока тело не начнёт дрожать.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Поиграйте в «максимальная глубина»: выберите позу с самым глубоким углом проникновения и сделайте 50 медленных, мощных толчков до самого упора.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Поиграйте в «максимальная глубина»: выберите позу с самым глубоким углом проникновения и сделайте 50 медленных, мощных толчков до самого упора.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Проведи горячей влажной ладонью и языком по промежности, бёдрам и ягодицам партнёра 2 минуты, прежде чем резко взять его в любимой позе.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Проведи горячей влажной ладонью и языком по промежности, бёдрам и ягодицам партнёра 2 минуты, прежде чем резко взять его в любимой позе.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Сделай партнёру серию из нескольких звонких шлепков по голым ягодицам прямо во время догги-стайла и ускорь темп сразу после каждого.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Сделай партнёру серию из нескольких звонких шлепков по голым ягодицам прямо во время догги-стайла и ускорь темп сразу после каждого.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Уложи партнёра головой на край кровати (слегка свесив вниз, по комфорту) и 2 минуты ласкай ртом и телом под необычным углом.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Уложи партнёра головой на край кровати (слегка свесив вниз, по комфорту) и 2 минуты ласкай ртом и телом под необычным углом.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Сними с кровати одну из подушек, подложи её под бёдра партнёра для лучшего угла и займитесь сексом 3 минуты в новом ощущении.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Сними с кровати одну из подушек, подложи её под бёдра партнёра для лучшего угла и займитесь сексом 3 минуты в новом ощущении.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Устройте 2 минуты синхронного секса с открытыми глазами: нельзя отводить взгляд друг от друга, пока оба двигаетесь на пределе.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Устройте 2 минуты синхронного секса с открытыми глазами: нельзя отводить взгляд друг от друга, пока оба двигаетесь на пределе.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Попроси партнёра сесть тебе на лицо или подойти ближе к губам и полностью отдать контроль над своим оргазмом твоему языку и пальцам на 2–3 минуты.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Попроси партнёра сесть тебе на лицо или подойти ближе к губам и полностью отдать контроль над своим оргазмом твоему языку и пальцам на 2–3 минуты.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Сыграйте в «оральный десерт с кубиком льда или тёплой смазкой»: поменяй температуру ощущений прямо во время минета или куни.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Сыграйте в «оральный десерт с кубиком льда или тёплой смазкой»: поменяй температуру ощущений прямо во время минета или куни.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Остановитесь в разгаре секса ровно на 20 секунд: оставайся внутри без движения, сжимая друг друга руками, а затем взорвитесь быстрым темпом на 2 минуты.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Остановитесь в разгаре секса ровно на 20 секунд: оставайся внутри без движения, сжимая друг друга руками, а затем взорвитесь быстрым темпом на 2 минуты.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Возьми бедро партнёра под коленом, приподними его в сторону в миссионерской позе и 2 минуты целенаправленно стимулируй самую чувствительную точку внутри.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Возьми бедро партнёра под коленом, приподними его в сторону в миссионерской позе и 2 минуты целенаправленно стимулируй самую чувствительную точку внутри.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Отдай партнёру полный 18+ приказ «молчать нельзя»: во время 3 минут жёстких ласк и толчков он обязан комментировать вслух, как сильно его накрывает.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Отдай партнёру полный 18+ приказ «молчать нельзя»: во время 3 минут жёстких ласк и толчков он обязан комментировать вслух, как сильно его накрывает.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Погладь и поцелуй эрогенные зоны партнёра сверху донизу, но удели ровно 3 минуты исключительно самой горячей области между ног до ярких стонов.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Погладь и поцелуй эрогенные зоны партнёра сверху донизу, но удели ровно 3 минуты исключительно самой горячей области между ног до ярких стонов.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Перейдите с кровати на пол (на ковёр или плед) и проведите там 3 страстных минуты так жарко, словно не смогли дойти до спальни.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Перейдите с кровати на пол (на ковёр или плед) и проведите там 3 страстных минуты так жарко, словно не смогли дойти до спальни.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Сделай партнёру «контраст темпов»: 30 секунд максимально нежного, еле заметного скольжения и 30 секунд грубого, быстрого темпа — 3 цикла подряд.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Сделай партнёру «контраст темпов»: 30 секунд максимально нежного, еле заметного скольжения и 30 секунд грубого, быстрого темпа — 3 цикла подряд.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Поддерживай партнёра за ягодицы в позе стоя или полулёжа и направляй его движения своим телом 3 минуты до полной потери контроля.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Поддерживай партнёра за ягодицы в позе стоя или полулёжа и направляй его движения своим телом 3 минуты до полной потери контроля.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Вылижи или отсоси партнёру прямо с утра/сейчас так старательно, чтобы у него не осталось сил даже подняться с кровати пару минут.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Вылижи или отсоси партнёру прямо с утра/сейчас так старательно, чтобы у него не осталось сил даже подняться с кровати пару минут.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Зафиксируй обе руки партнёра своими ладонями в матрас и 2 минуты бери его/её в интенсивном ритме сверху или сбоку.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Зафиксируй обе руки партнёра своими ладонями в матрас и 2 минуты бери его/её в интенсивном ритме сверху или сбоку.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Совместите две стимуляции одновременно: во время проникновения сзади или сверху активно работай рукой по клитору или мошонке/основанию члена.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Совместите две стимуляции одновременно: во время проникновения сзади или сверху активно работай рукой по клитору или мошонке/основанию члена.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Устройте сцену «пришли домой и не удержались»: займитесь сексом в прихожей у двери или на краю кресла минимум 2–3 минуты (приватность гарантирована).', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Устройте сцену «пришли домой и не удержались»: займитесь сексом в прихожей у двери или на краю кресла минимум 2–3 минуты (приватность гарантирована).'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Разверни партнёра так, чтобы твои руки могли свободно сжимать грудь, шею и бедра, пока вы двигаетесь 3 минуты в глубоком темпе.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Разверни партнёра так, чтобы твои руки могли свободно сжимать грудь, шею и бедра, пока вы двигаетесь 3 минуты в глубоком темпе.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Доведи партнёра до оргазма, не выходя и не отпуская его тела после разрядки — удерживай ритм ещё 15 секунд на пике чувствительности (если комфортно).', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Доведи партнёра до оргазма, не выходя и не отпуская его тела после разрядки — удерживай ритм ещё 15 секунд на пике чувствительности (если комфортно).'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Проведите 3 минуты в позе «ножницы» или с плотно сдвинутыми ногами партнёра для максимального трения и узких ощущений.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Проведите 3 минуты в позе «ножницы» или с плотно сдвинутыми ногами партнёра для максимального трения и узких ощущений.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Выбери для партнёра самую порочную позу на твой вкус и сфотографируй сзади или в зеркале (по согласию в ваш личный архив) прямо перед продолжением.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Выбери для партнёра самую порочную позу на твой вкус и сфотографируй сзади или в зеркале (по согласию в ваш личный архив) прямо перед продолжением.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Дай партнёру отдохнуть ровно 15 секунд, прошепчи самую грязную похвалу его телу и сразу продолжай в новой позе ещё 3 минуты.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Дай партнёру отдохнуть ровно 15 секунд, прошепчи самую грязную похвалу его телу и сразу продолжай в новой позе ещё 3 минуты.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Сыграйте в «только кончиком / входом»: 1 минуту дразни партнёра у самого входа без полного проникновения, пока не попросит вслух войти до конца.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Сыграйте в «только кончиком / входом»: 1 минуту дразни партнёра у самого входа без полного проникновения, пока не попросит вслух войти до конца.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Подними партнёра за бёдра или упри руками в кровать и проведи мощный финальный рывок в темпе, от которого гудит в ушах.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Подними партнёра за бёдра или упри руками в кровать и проведи мощный финальный рывок в темпе, от которого гудит в ушах.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Используйте обе руки и рот по очереди: 1 минуту активная мастурбация, 1 минуту орал, затем мгновенный переход в жёсткий или глубокий секс.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Используйте обе руки и рот по очереди: 1 минуту активная мастурбация, 1 минуту орал, затем мгновенный переход в жёсткий или глубокий секс.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Попроси партнёра показать, какую именно скорость и глубину сейчас хочет его тело, и точно повторяй её следующие 3 минуты.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Попроси партнёра показать, какую именно скорость и глубину сейчас хочет его тело, и точно повторяй её следующие 3 минуты.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Зажмите между собой смазанные тела вплотную на кровати и двигайтесь грудью, животами и пахом с глубоким проникновением 3 минуты.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Зажмите между собой смазанные тела вплотную на кровати и двигайтесь грудью, животами и пахом с глубоким проникновением 3 минуты.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Сделайте двойную оральную разминку — один целует и ласкает языком эрогенные точки по всему телу, затем переключается полностью на пах до стонов.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Сделайте двойную оральную разминку — один целует и ласкает языком эрогенные точки по всему телу, затем переключается полностью на пах до стонов.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Доведи одного из вас до финала ртом, а второго — сразу следом в любимой позе, не давая страсти остыть ни на секунду.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Доведи одного из вас до финала ртом, а второго — сразу следом в любимой позе, не давая страсти остыть ни на секунду.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Прошепчи партнёру на ухо «я хочу кончить прямо сейчас с тобой» и отдайся моменту без единого тормоза в движении и голосе.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Прошепчи партнёру на ухо «я хочу кончить прямо сейчас с тобой» и отдайся моменту без единого тормоза в движении и голосе.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Устройте безмолвный 3-минутный хардкор: никаких слов и шуток — только тяжёлое дыхание, шлепки кожи, взгляды и максимальная глубина.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Устройте безмолвный 3-минутный хардкор: никаких слов и шуток — только тяжёлое дыхание, шлепки кожи, взгляды и максимальная глубина.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Сделайте «перезапуск после финала»: после первого оргазма одного партнёра не прерывайте игру, а нежно или дерзко переключитесь на второго до полной победы.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Сделайте «перезапуск после финала»: после первого оргазма одного партнёра не прерывайте игру, а нежно или дерзко переключитесь на второго до полной победы.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Отпразднуйте раунд горячей совместной разрядкой в любой позе по выбору проигравшего/выигравшего с грязным шёпотом в финале.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Отпразднуйте раунд горячей совместной разрядкой в любой позе по выбору проигравшего/выигравшего с грязным шёпотом в финале.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Подарите друг другу 3 минуты самого откровенного, дикого и раскрепощённого секса без правил — именно так, как давно хотели оба.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Подарите друг другу 3 минуты самого откровенного, дикого и раскрепощённого секса без правил — именно так, как давно хотели оба.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Исполните в завершение раунда совместную фантазию, которую вы оба отметили в играх как самую горячую: орал, смену поз и одновременный мощный оргазм.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Исполните в завершение раунда совместную фантазию, которую вы оба отметили в играх как самую горячую: орал, смену поз и одновременный мощный оргазм.'
);

INSERT INTO questions (game_key, level, question_text, enabled)
SELECT 'tod_dare_in_person', 'HOT', 'Переключитесь в позу, где партнёр держит тебя за бёдра или талию у самого края кровати, и проведите 3 минуты глубокого и неистового секса.', 1
WHERE NOT EXISTS (
  SELECT 1 FROM questions WHERE game_key = 'tod_dare_in_person' AND level = 'HOT' AND question_text = 'Переключитесь в позу, где партнёр держит тебя за бёдра или талию у самого края кровати, и проведите 3 минуты глубокого и неистового секса.'
);
