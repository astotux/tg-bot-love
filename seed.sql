-- Auto-generated from questions.txt via `npm run sync:questions`
-- Safe to run repeatedly after migrations

INSERT OR IGNORE INTO games (game_key, name, description, enabled)
VALUES (
  'intimate_night',
  'Наша интимная ночь',
  'Парные вопросы с независимыми ответами и синхронным раскрытием результатов.',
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
