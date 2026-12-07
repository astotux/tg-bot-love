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
