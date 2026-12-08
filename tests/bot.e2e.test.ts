import Database from 'better-sqlite3';
import fs from 'fs';
import os from 'os';
import path from 'path';
import { GrammyError, InlineKeyboard } from 'grammy';
import type { Update } from 'grammy/types';
import { afterEach, beforeEach, describe, expect, it } from 'vitest';
import { createBotApp } from '../src/bot/index.js';
import { EnvConfig, loadEnvConfig } from '../src/config/env.js';
import { createDatabase } from '../src/database/db.js';
import { GameModule, RenderedView, SessionRecord } from '../src/types/index.js';

interface RecordedApiCall {
  method: string;
  payload: Record<string, unknown>;
}

function makeConfig(dbPath: string, withPreconfiguredCouple = true): EnvConfig {
  return {
    botToken: '123456:TEST_TOKEN',
    user1Id: withPreconfiguredCouple ? 1001 : undefined,
    user2Id: withPreconfiguredCouple ? 2002 : undefined,
    user1Name: 'Алекс',
    user2Name: 'Лина',
    dbPath,
    logLevel: 'error',
  };
}

function attachMockTelegramApi(
  app: ReturnType<typeof createBotApp>,
  calls: RecordedApiCall[],
  failEditOnceForUser?: Set<number>
): void {
  let msgSeq = 100;
  app.bot.botInfo = {
    id: 999000,
    is_bot: true,
    first_name: 'CoupleBot',
    username: 'couple_test_bot',
    can_join_groups: false,
    can_read_all_group_messages: false,
    supports_inline_queries: false,
    can_connect_to_business: false,
    has_main_web_app: false,
  };

  app.bot.api.config.use(async (_prev, method, payload) => {
    const p = payload as Record<string, unknown>;
    calls.push({ method, payload: p });

    if (method === 'editMessageText') {
      if (p.inline_message_id) {
        return { ok: true, result: true } as never;
      }
      const chatId = Number(p.chat_id);
      if (failEditOnceForUser?.has(chatId)) {
        failEditOnceForUser.delete(chatId);
        throw new GrammyError(
          'Bad Request: message to edit not found',
          { ok: false, error_code: 400, description: 'Bad Request: message to edit not found' },
          method,
          payload
        );
      }
      return {
        ok: true,
        result: {
          message_id: Number(p.message_id),
          date: Math.floor(Date.now() / 1000),
          chat: { id: chatId, type: 'private', first_name: 'User' },
          text: String(p.text ?? ''),
        },
      } as never;
    }

    if (method === 'sendMessage') {
      msgSeq += 1;
      return {
        ok: true,
        result: {
          message_id: msgSeq,
          date: Math.floor(Date.now() / 1000),
          chat: { id: Number(p.chat_id), type: 'private', first_name: 'User' },
          text: String(p.text ?? ''),
        },
      } as never;
    }

    if (method === 'answerCallbackQuery') {
      return { ok: true, result: true } as never;
    }

    return { ok: true, result: true } as never;
  });
}

let updateSeq = 1;
function textUpdate(
  userId: number,
  text: string,
  chatType: 'private' | 'group' | 'channel' = 'private',
  chatId?: number,
  replyToMessageId?: number
): Update {
  const id = updateSeq++;
  const resolvedChatId = chatId ?? (chatType === 'private' ? userId : -5000);
  return {
    update_id: id,
    message: {
      message_id: id,
      date: Math.floor(Date.now() / 1000),
      chat: { id: resolvedChatId, type: chatType },
      from: { id: userId, is_bot: false, first_name: `User${userId}` },
      text,
      reply_to_message: replyToMessageId
        ? {
            message_id: replyToMessageId,
            date: Math.floor(Date.now() / 1000),
            chat: { id: resolvedChatId, type: chatType },
            from: { id: 999000, is_bot: true, first_name: 'CoupleBot' },
            text: 'game',
          }
        : undefined,
      entities: text.startsWith('/')
        ? [{ offset: 0, length: text.split(' ')[0].length, type: 'bot_command' }]
        : undefined,
    },
  } as Update;
}

function callbackUpdate(
  userId: number,
  data: string,
  messageId = 101,
  chatType: 'private' | 'group' = 'private',
  chatId?: number
): Update {
  const id = updateSeq++;
  const resolvedChatId = chatId ?? (chatType === 'private' ? userId : -5000);
  return {
    update_id: id,
    callback_query: {
      id: `cb_${id}`,
      from: { id: userId, is_bot: false, first_name: `User${userId}` },
      chat_instance: `ci_${userId}`,
      data,
      message: {
        message_id: messageId,
        date: Math.floor(Date.now() / 1000),
        chat: { id: resolvedChatId, type: chatType, first_name: 'Chat' },
        text: 'anchor',
      },
    },
  } as Update;
}

describe('Private Couple Telegram Bot E2E', () => {
  let tmpDir: string;
  let dbPath: string;
  let db: Database.Database;
  let calls: RecordedApiCall[];

  beforeEach(() => {
    tmpDir = fs.mkdtempSync(path.join(os.tmpdir(), 'couple-bot-test-'));
    dbPath = path.join(tmpDir, 'test.sqlite');
    db = createDatabase(dbPath);
    calls = [];
  });

  afterEach(() => {
    try {
      db.close();
    } catch {
      // ignore if closed in test
    }
    fs.rmSync(tmpDir, { recursive: true, force: true });
  });

  it('validates env variables (BOT_TOKEN required, USER_1_ID/USER_2_ID optional pair)', () => {
    expect(() => loadEnvConfig({})).toThrow(/BOT_TOKEN/);
    expect(() => loadEnvConfig({ BOT_TOKEN: 't', USER_1_ID: '100' })).toThrow(/USER_2_ID/);
    expect(() =>
      loadEnvConfig({ BOT_TOKEN: 't', USER_1_ID: 'abc', USER_2_ID: '2' })
    ).toThrow(/positive numeric/);
    expect(() =>
      loadEnvConfig({ BOT_TOKEN: 't', USER_1_ID: '100', USER_2_ID: '100' })
    ).toThrow(/distinct/);

    const dynamicConfig = loadEnvConfig({ BOT_TOKEN: 't' });
    expect(dynamicConfig.user1Id).toBeUndefined();
    expect(dynamicConfig.user2Id).toBeUndefined();
  });

  it('ignores unsupported channel updates and blocks outsiders in bound groups', async () => {
    const app = createBotApp(makeConfig(dbPath, true), db);
    attachMockTelegramApi(app, calls);

    await app.bot.handleUpdate(textUpdate(1001, '/start', 'channel', -7777));
    expect(calls.length).toBe(0);

    // Bind group -5000 to couple (1001, 2002)
    await app.bot.handleUpdate(textUpdate(1001, '/start', 'group', -5000));
    const callsBeforeOutsider = calls.length;

    // Outsider 9999 sends message and clicks button in bound group -5000
    await app.bot.handleUpdate(textUpdate(9999, 'привет всем', 'group', -5000));
    await app.bot.handleUpdate(callbackUpdate(9999, 'menu:games', 101, 'group', -5000));

    // Only answerCallbackQuery rejection, no message sent/edited
    const newCalls = calls.slice(callsBeforeOutsider);
    expect(newCalls.length).toBe(1);
    expect(newCalls[0].method).toBe('answerCallbackQuery');
    expect(String(newCalls[0].payload.text)).toContain('другой паре');
  });

  it('supports full group chat flow: pair by code, ignore casual chat, answer via Reply or button, move reveal to bottom, /next, /here, and keep_group_reveals toggle', async () => {
    const app = createBotApp(makeConfig(dbPath, false), db);
    attachMockTelegramApi(app, calls);

    const GROUP_ID = -9001;
    app.repos.questions.insertQuestion('intimate_night', 'HOT', 'Горячий вопрос 1', true);
    app.repos.questions.insertQuestion('intimate_night', 'HOT', 'Горячий вопрос 2', true);
    app.repos.questions.insertQuestion('intimate_night', 'HOT', 'Горячий вопрос 3', true);

    // 1. User 5001 starts in group -> invites -> User 5002 joins by 6-char code
    await app.bot.handleUpdate(textUpdate(5001, '/start', 'group', GROUP_ID));
    await app.bot.handleUpdate(callbackUpdate(5001, 'pair:invite', 101, 'group', GROUP_ID));
    const inviteCode = app.repos.couples.findPendingInviteByCreator(5001)!.invite_code!;

    await app.bot.handleUpdate(callbackUpdate(5002, 'pair:join', 101, 'group', GROUP_ID));
    await app.bot.handleUpdate(textUpdate(5002, inviteCode, 'group', GROUP_ID));

    const couple = app.accessControl.getActiveCouple(5001)!;
    expect(couple.group_chat_id).toBe(GROUP_ID);
    expect(couple.keep_group_reveals).toBe(0);

    // 2. Casual chatter in group when no game is active -> bot does NOT react
    const beforeChatter = calls.length;
    await app.bot.handleUpdate(textUpdate(5001, 'как дела?', 'group', GROUP_ID));
    await app.bot.handleUpdate(textUpdate(5002, 'всё супер!', 'group', GROUP_ID));
    expect(calls.length).toBe(beforeChatter);

    // 3. Start Intimate Night & choose HOT inside the group
    await app.bot.handleUpdate(callbackUpdate(5001, 'menu:play:intimate_night', 101, 'group', GROUP_ID));
    await app.bot.handleUpdate(callbackUpdate(5001, 'game:intimate_night:lvl:HOT', 101, 'group', GROUP_ID));

    const session = app.sessionManager.getOngoingSession(5001)!;
    const round1MsgId = session.group_message_id!;
    expect(round1MsgId).toBeGreaterThan(0);

    // 4. Casual message during active round WITHOUT pressing "Ответить" or replying -> ignored!
    const beforeCasualMidRound = calls.length;
    await app.bot.handleUpdate(textUpdate(5001, 'подожди секунду', 'group', GROUP_ID));
    expect(calls.length).toBe(beforeCasualMidRound);

    // 5. Partner 5001 answers directly via REPLY to the game message (no button press needed!)
    await app.bot.handleUpdate(textUpdate(5001, 'Ответ через реплай', 'group', GROUP_ID, round1MsgId));

    const afterReplyEdit = [...calls].reverse().find((c) => c.method === 'editMessageText')!;
    expect(String(afterReplyEdit.payload.text)).toContain('ответ получен');
    expect(String(afterReplyEdit.payload.text)).not.toContain('Ответ через реплай');

    // 6. Partner 5002 clicks "Ответить" -> question stays visible; then sends answer in group
    await app.bot.handleUpdate(callbackUpdate(5002, 'game:intimate_night:ans', round1MsgId, 'group', GROUP_ID));
    const afterAnsBtn = [...calls].reverse().find((c) => c.method === 'editMessageText')!;
    expect(String(afterAnsBtn.payload.text)).toContain('Раунд 1');

    const deletesBeforeReveal = calls.filter((c) => c.method === 'deleteMessage').length;
    await app.bot.handleUpdate(textUpdate(5002, 'Ответ через кнопку', 'group', GROUP_ID));

    // Reveal deletes old question message and sends fresh message at the bottom
    const deleteCallsAfterReveal = calls.filter((c) => c.method === 'deleteMessage');
    expect(deleteCallsAfterReveal.length).toBe(deletesBeforeReveal + 1);
    expect(deleteCallsAfterReveal[deleteCallsAfterReveal.length - 1].payload.message_id).toBe(round1MsgId);

    const revealSend = [...calls].reverse().find((c) => c.method === 'sendMessage')!;
    expect(String(revealSend.payload.text)).toContain('НАШИ ОТВЕТЫ');
    expect(String(revealSend.payload.text)).toContain('Ответ через реплай');
    expect(String(revealSend.payload.text)).toContain('Ответ через кнопку');

    const revealMsgId = app.sessionManager.getOngoingSession(5001)!.group_message_id!;
    expect(revealMsgId).toBeGreaterThan(round1MsgId);

    // 7. After BOTH answered, replying to the game message or chatting while discussing -> bot must NOT butt in!
    const beforeDiscussion = calls.length;
    await app.bot.handleUpdate(textUpdate(5001, 'ого какой ответ!', 'group', GROUP_ID, revealMsgId));
    await app.bot.handleUpdate(textUpdate(5002, 'ага, мне тоже понравилось', 'group', GROUP_ID));
    expect(calls.length).toBe(beforeDiscussion);

    // 8. /next with keep_group_reveals=0 (default): deletes revealMsgId and sends Round 2 at bottom
    const deletesBeforeNext1 = calls.filter((c) => c.method === 'deleteMessage').length;
    await app.bot.handleUpdate(textUpdate(5001, '/next', 'group', GROUP_ID));
    const sessionAfterNext1 = app.sessionManager.getOngoingSession(5001)!;
    expect(sessionAfterNext1.current_round).toBe(2);
    expect(calls.filter((c) => c.method === 'deleteMessage').length).toBe(deletesBeforeNext1 + 1);
    const round2MsgId = sessionAfterNext1.group_message_id!;
    expect(round2MsgId).toBeGreaterThan(revealMsgId);

    // 9. /here brings Round 2 card to the bottom and deletes the previous Round 2 card
    const deletesBeforeHere = calls.filter((c) => c.method === 'deleteMessage').length;
    await app.bot.handleUpdate(textUpdate(5002, '/here', 'group', GROUP_ID));
    const round2MovedMsgId = app.sessionManager.getOngoingSession(5001)!.group_message_id!;
    expect(round2MovedMsgId).toBeGreaterThan(round2MsgId);
    expect(calls.filter((c) => c.method === 'deleteMessage').length).toBe(deletesBeforeHere + 1);

    // 10. Enable keep_group_reveals=1 -> answer Round 2 -> reveal -> /next MUST NOT delete the revealed answers!
    await app.bot.handleUpdate(callbackUpdate(5001, 'settings:toggle_keep_reveals', round2MovedMsgId, 'group', GROUP_ID));
    expect(app.accessControl.getActiveCouple(5001)!.keep_group_reveals).toBe(1);

    await app.bot.handleUpdate(textUpdate(5001, 'Р2 ответ 1', 'group', GROUP_ID, round2MovedMsgId));
    await app.bot.handleUpdate(textUpdate(5002, 'Р2 ответ 2', 'group', GROUP_ID, round2MovedMsgId));
    const round2RevealMsgId = app.sessionManager.getOngoingSession(5001)!.group_message_id!;

    const deletesBeforeNext2 = calls.filter((c) => c.method === 'deleteMessage').length;
    await app.bot.handleUpdate(textUpdate(5001, '/next', 'group', GROUP_ID));
    const sessionAfterNext2 = app.sessionManager.getOngoingSession(5001)!;
    expect(sessionAfterNext2.current_round).toBe(3);
    // Old revealed answers message is preserved!
    expect(calls.filter((c) => c.method === 'deleteMessage').length).toBe(deletesBeforeNext2);
    expect(sessionAfterNext2.group_message_id!).toBeGreaterThan(round2RevealMsgId);
  });

  it('supports invite link (6-char code), manual code join, single-use codes, unpairing, and strict couple isolation', async () => {
    const app = createBotApp(makeConfig(dbPath, false), db);
    attachMockTelegramApi(app, calls);

    // 1. User 3001 enters -> sees onboarding screen
    await app.bot.handleUpdate(textUpdate(3001, '/start'));
    const onboardingSend = calls.find((c) => c.method === 'sendMessage' && c.payload.chat_id === 3001)!;
    expect(String(onboardingSend.payload.text)).toContain('ДОБРО ПОЖАЛОВАТЬ');

    // 2. User 3001 generates 6-char invite code + link
    await app.bot.handleUpdate(callbackUpdate(3001, 'pair:invite'));
    const pending = app.repos.couples.findPendingInviteByCreator(3001)!;
    expect(pending).not.toBeNull();
    expect(pending.invite_code).toMatch(/^[A-Z0-9]{6}$/);

    const inviteEdit = [...calls].reverse().find(
      (c) => c.method === 'editMessageText' && c.payload.chat_id === 3001
    )!;
    expect(String(inviteEdit.payload.text)).toContain(pending.invite_code!);
    expect(String(inviteEdit.payload.text)).toContain(`?start=pair_${pending.invite_code}`);

    // 3. Cannot join own invite
    await app.bot.handleUpdate(textUpdate(3001, `/start pair_${pending.invite_code}`));
    expect(app.accessControl.getActiveCouple(3001)).toBeNull();

    // 4. Partner 3002 joins via deep-link /start pair_<CODE>
    await app.bot.handleUpdate(textUpdate(3002, `/start pair_${pending.invite_code}`));
    const couple1 = app.accessControl.getActiveCouple(3001)!;
    expect(couple1).not.toBeNull();
    expect(couple1.user_2_id).toBe(3002);

    // Both 3001 and 3002 now see Main Menu
    const u1Main = [...calls].reverse().find(
      (c) => c.method === 'editMessageText' && c.payload.chat_id === 3001
    )!;
    const u2Main = [...calls].reverse().find(
      (c) => c.method === 'sendMessage' && c.payload.chat_id === 3002
    )!;
    expect(String(u1Main.payload.text)).toContain('НАША ПАРА');
    expect(String(u2Main.payload.text)).toContain('НАША ПАРА');

    // 5. Third user 9999 CANNOT reuse the consumed code
    await app.bot.handleUpdate(textUpdate(9999, `/start pair_${pending.invite_code}`));
    expect(app.accessControl.getActiveCouple(9999)).toBeNull();

    // 6. Another couple (4001 + 4002) pairs via manual code entry (lowercase accepted!)
    await app.bot.handleUpdate(textUpdate(4001, '/start'));
    await app.bot.handleUpdate(callbackUpdate(4001, 'pair:invite'));
    const code2 = app.repos.couples.findPendingInviteByCreator(4001)!.invite_code!;

    await app.bot.handleUpdate(textUpdate(4002, '/start'));
    await app.bot.handleUpdate(callbackUpdate(4002, 'pair:join'));
    await app.bot.handleUpdate(textUpdate(4002, code2.toLowerCase()));
    expect(app.accessControl.getActiveCouple(4001)?.user_2_id).toBe(4002);

    // 7. Couple 1 creates a session and saves secret answers -> Couple 2 cannot access Couple 1's session
    app.repos.questions.insertQuestion('intimate_night', 'HOT', 'Секретный вопрос 1', true);
    await app.bot.handleUpdate(callbackUpdate(3001, 'menu:play:intimate_night'));
    await app.bot.handleUpdate(callbackUpdate(3001, 'game:intimate_night:lvl:HOT'));
    const couple1Session = app.sessionManager.getOngoingSession(3001)!;

    await app.bot.handleUpdate(callbackUpdate(4001, `history:view:${couple1Session.id}:0`));
    const deniedCb = [...calls].reverse().find((c) => c.method === 'answerCallbackQuery')!;
    expect(String(deniedCb.payload.text)).toContain('Нет доступа');

    // 8. Unpairing cancels ongoing session and returns both partners to onboarding
    await app.bot.handleUpdate(callbackUpdate(3001, 'pair:unpair_yes'));
    expect(app.accessControl.getActiveCouple(3001)).toBeNull();
    expect(app.accessControl.getActiveCouple(3002)).toBeNull();
    expect(app.sessionManager.getOngoingSession(3001)).toBeNull();
  });

  it('plays full synchronized Intimate Night flow, hides answers until both reply, handles concurrent clicks, and restores after restart', async () => {
    const app = createBotApp(makeConfig(dbPath, true), db);
    attachMockTelegramApi(app, calls);

    app.repos.questions.insertQuestion('intimate_night', 'HOT', 'Вопрос 1', true);
    app.repos.questions.insertQuestion('intimate_night', 'HOT', 'Вопрос 2', true);

    await app.bot.handleUpdate(textUpdate(1001, '/start'));
    await app.bot.handleUpdate(textUpdate(2002, '/start'));

    const sendCallsAfterStart = calls.filter((c) => c.method === 'sendMessage');
    expect(sendCallsAfterStart.length).toBe(2);

    await app.bot.handleUpdate(callbackUpdate(1001, 'menu:play:intimate_night'));
    await app.bot.handleUpdate(callbackUpdate(1001, 'game:intimate_night:lvl:HOT'));

    expect(calls.filter((c) => c.method === 'sendMessage').length).toBe(2);
    const editsAfterLevel = calls.filter((c) => c.method === 'editMessageText');
    const u1LastEdit = [...editsAfterLevel].reverse().find((c) => c.payload.chat_id === 1001)!;
    const u2LastEdit = [...editsAfterLevel].reverse().find((c) => c.payload.chat_id === 2002)!;
    expect(String(u1LastEdit.payload.text)).toContain('Раунд 1');
    expect(String(u2LastEdit.payload.text)).toContain('Раунд 1');

    // User 1 answers secretly
    await app.bot.handleUpdate(callbackUpdate(1001, 'game:intimate_night:ans'));
    await app.bot.handleUpdate(textUpdate(1001, 'Секретный ответ Алекса'));

    const u2ViewBeforeU2Answers = [...calls.filter((c) => c.method === 'editMessageText')]
      .reverse()
      .find((c) => c.payload.chat_id === 2002)!;

    expect(String(u2ViewBeforeU2Answers.payload.text)).toContain('Алекс — ответ получен');
    expect(String(u2ViewBeforeU2Answers.payload.text)).not.toContain('Секретный ответ Алекса');

    // User 1 edits answer with explicit confirmation
    await app.bot.handleUpdate(callbackUpdate(1001, 'game:intimate_night:edit'));
    const editConfirmCall = calls[calls.length - 2];
    expect(String(editConfirmCall.payload.text)).toContain('ПОДТВЕРЖДЕНИЕ ИЗМЕНЕНИЯ');

    await app.bot.handleUpdate(callbackUpdate(1001, 'game:intimate_night:ow_yes'));
    await app.bot.handleUpdate(textUpdate(1001, 'Обновлённый ответ Алекса'));

    const u2StillHidden = [...calls.filter((c) => c.method === 'editMessageText')]
      .reverse()
      .find((c) => c.payload.chat_id === 2002)!;
    expect(String(u2StillHidden.payload.text)).not.toContain('Обновлённый ответ Алекса');

    // Restart bot on same DB
    db.close();
    db = createDatabase(dbPath);
    const restartedCalls: RecordedApiCall[] = [];
    const restartedApp = createBotApp(makeConfig(dbPath, true), db);
    attachMockTelegramApi(restartedApp, restartedCalls);

    const restoredSession = restartedApp.sessionManager.getOngoingSession(1001);
    expect(restoredSession).not.toBeNull();
    expect(restoredSession!.current_round).toBe(1);
    expect(restoredSession!.status).toBe('active');

    // User 2 answers after restart -> both revealed
    await restartedApp.bot.handleUpdate(callbackUpdate(2002, 'game:intimate_night:ans'));
    await restartedApp.bot.handleUpdate(textUpdate(2002, 'Нежный ответ Лины'));

    const revealEdits = restartedCalls.filter((c) => c.method === 'editMessageText');
    const u1Reveal = [...revealEdits].reverse().find((c) => c.payload.chat_id === 1001)!;
    const u2Reveal = [...revealEdits].reverse().find((c) => c.payload.chat_id === 2002)!;

    expect(String(u1Reveal.payload.text)).toContain('НАШИ ОТВЕТЫ');
    expect(String(u1Reveal.payload.text)).toContain('Обновлённый ответ Алекса');
    expect(String(u1Reveal.payload.text)).toContain('Нежный ответ Лины');
    expect(String(u2Reveal.payload.text)).toContain('Обновлённый ответ Алекса');
    expect(String(u2Reveal.payload.text)).toContain('Нежный ответ Лины');

    // Concurrent clicks advance only once
    await Promise.all([
      restartedApp.bot.handleUpdate(callbackUpdate(1001, 'game:intimate_night:next')),
      restartedApp.bot.handleUpdate(callbackUpdate(2002, 'game:intimate_night:next')),
    ]);

    const afterConcurrentNext = restartedApp.sessionManager.getOngoingSession(1001)!;
    expect(afterConcurrentNext.current_round).toBe(2);

    // Pause & Resume
    await restartedApp.bot.handleUpdate(callbackUpdate(1001, 'game:intimate_night:pause'));
    expect(restartedApp.sessionManager.getOngoingSession(1001)!.status).toBe('paused');
    await restartedApp.bot.handleUpdate(callbackUpdate(2002, 'game:intimate_night:resume'));
    expect(restartedApp.sessionManager.getOngoingSession(1001)!.status).toBe('active');

    // Skip Round 2 -> completes & writes history
    await restartedApp.bot.handleUpdate(callbackUpdate(1001, 'game:intimate_night:skip'));
    expect(restartedApp.sessionManager.getOngoingSession(1001)).toBeNull();

    const stats = restartedApp.repos.history.getStats(1001, 2002);
    expect(stats.completedSessions).toBe(1);
    expect(stats.totalQuestionsAnsweredTogether).toBe(1);
    expect(stats.levelDistribution.HOT).toBe(1);

    const history = restartedApp.repos.history.listCompletedHistory(1001, 2002);
    expect(history.total).toBe(1);
    const details = restartedApp.repos.history.getSessionRoundDetails(history.items[0].session_id);
    expect(details.length).toBe(2);
    expect(details[0].answers.length).toBe(2);
  });

  it('recovers gracefully when editMessageText fails and updates anchor', async () => {
    const failOnce = new Set<number>([1001]);
    const app = createBotApp(makeConfig(dbPath, true), db);
    attachMockTelegramApi(app, calls, failOnce);

    app.repos.questions.insertQuestion('intimate_night', 'EASY', 'Лёгкий вопрос', true);

    await app.bot.handleUpdate(textUpdate(1001, '/start'));
    const oldAnchor = app.repos.userMessages.get(1001)!.message_id;

    await app.bot.handleUpdate(callbackUpdate(1001, 'menu:stats'));
    const newAnchor = app.repos.userMessages.get(1001)!.message_id;
    expect(newAnchor).toBeGreaterThan(oldAnchor);

    await app.bot.handleUpdate(callbackUpdate(1001, 'menu:main'));
    const lastEdit = [...calls].reverse().find((c) => c.method === 'editMessageText')!;
    expect(lastEdit.payload.message_id).toBe(newAnchor);
  });

  it('supports registering a new modular GameModule without touching core handlers', async () => {
    const app = createBotApp(makeConfig(dbPath, true), db);
    attachMockTelegramApi(app, calls);

    const customGame: GameModule = {
      id: 'quiz_custom',
      name: 'Викторина для двоих',
      emoji: '🧠',
      description: 'Тестовый модульный режим',
      async start() {
        return {
          handled: true,
          actorView: {
            text: '🧠 Викторина для двоих запущена!',
            replyMarkup: new InlineKeyboard().text('🏠 Меню', 'menu:main'),
            parseMode: 'HTML',
          },
        };
      },
      async handleCallback() {
        return { handled: true };
      },
      async handleMessage() {
        return { handled: false };
      },
      render(_session: SessionRecord, _viewerId: number): RenderedView {
        return { text: '', replyMarkup: new InlineKeyboard() };
      },
    };

    app.registry.register(customGame, app.repos.games);

    await app.bot.handleUpdate(textUpdate(1001, '/start'));
    await app.bot.handleUpdate(callbackUpdate(1001, 'menu:games'));

    const gamesMenuEdit = [...calls].reverse().find((c) => c.method === 'editMessageText')!;
    expect(String(gamesMenuEdit.payload.text)).toContain('Викторина для двоих');

    await app.bot.handleUpdate(callbackUpdate(1001, 'menu:play:quiz_custom'));
    const gameStartEdit = [...calls].reverse().find((c) => c.method === 'editMessageText')!;
    expect(String(gameStartEdit.payload.text)).toContain('Викторина для двоих запущена!');
  });

  it('supports first-launch Online vs In-Person mode selection, immediate Next Question in In-Person mode, and switching via Settings', async () => {
    const app = createBotApp(makeConfig(dbPath, true), db);
    attachMockTelegramApi(app, calls);

    app.repos.questions.insertQuestion('intimate_night', 'MEDIUM', 'Живой вопрос 1', true);
    app.repos.questions.insertQuestion('intimate_night', 'MEDIUM', 'Живой вопрос 2', true);

    await app.bot.handleUpdate(textUpdate(1001, '/start'));

    // First game launch asks for Online vs In-Person format
    await app.bot.handleUpdate(callbackUpdate(1001, 'menu:play:intimate_night'));
    const modePromptEdit = [...calls].reverse().find((c) => c.method === 'editMessageText')!;
    expect(String(modePromptEdit.payload.text)).toContain('Как вы играете сегодня?');

    // Choose In-Person ("Вживую")
    await app.bot.handleUpdate(callbackUpdate(1001, 'game:intimate_night:mode:in_person'));
    expect(app.accessControl.getActiveCouple(1001)!.play_mode).toBe('in_person');
    expect(app.accessControl.getActiveCouple(1001)!.play_mode_configured).toBe(1);

    const levelPromptEdit = [...calls].reverse().find((c) => c.method === 'editMessageText')!;
    expect(String(levelPromptEdit.payload.text)).toContain('Вживую');

    // Start MEDIUM -> Round 1 shows In-Person UI without "Ответить" button
    await app.bot.handleUpdate(callbackUpdate(1001, 'game:intimate_night:lvl:MEDIUM'));
    const round1Edit = [...calls].reverse().find((c) => c.method === 'editMessageText')!;
    expect(String(round1Edit.payload.text)).toContain('Раунд 1 · 🛋 Вживую');

    // Clicking Next advances straight to Round 2 without requiring any written answers!
    await app.bot.handleUpdate(callbackUpdate(1001, 'game:intimate_night:next'));
    const sessionRound2 = app.sessionManager.getOngoingSession(1001)!;
    expect(sessionRound2.current_round).toBe(2);
    expect(sessionRound2.play_mode).toBe('in_person');

    // Switch back to Online via Settings mid-session
    await app.bot.handleUpdate(callbackUpdate(1001, 'menu:settings'));
    await app.bot.handleUpdate(callbackUpdate(1001, 'settings:toggle_play_mode'));
    expect(app.accessControl.getActiveCouple(1001)!.play_mode).toBe('online');
    expect(app.sessionManager.getOngoingSession(1001)!.play_mode).toBe('online');
  });

  it('plays FantasyMatch game: keeps votes secret, hides mismatched choices, reveals matches, and records summary in history', async () => {
    const app = createBotApp(makeConfig(dbPath, true), db);
    attachMockTelegramApi(app, calls);

    app.repos.questions.insertQuestion('fantasy_match', 'HOT', 'Фантазия А', true);
    app.repos.questions.insertQuestion('fantasy_match', 'HOT', 'Фантазия Б', true);

    await app.bot.handleUpdate(textUpdate(1001, '/start'));
    await app.bot.handleUpdate(textUpdate(2002, '/start'));

    // Start FantasyMatch and choose HOT
    await app.bot.handleUpdate(callbackUpdate(1001, 'menu:play:fantasy_match'));
    await app.bot.handleUpdate(callbackUpdate(1001, 'game:fantasy_match:lvl:HOT'));

    const session = app.sessionManager.getOngoingSession(1001)!;
    expect(session.game_key).toBe('fantasy_match');
    const round1Question = app.repos.questions.findById(session.current_question_id!)!.question_text;

    // Round 1: User 1 votes YES, User 2 votes NO -> must hide who voted YES vs NO
    await app.bot.handleUpdate(callbackUpdate(1001, 'game:fantasy_match:vote:YES'));
    const u2BeforeVote = [...calls.filter((c) => c.method === 'editMessageText')]
      .reverse()
      .find((c) => c.payload.chat_id === 2002)!;
    expect(String(u2BeforeVote.payload.text)).toContain('выбор сделан');
    expect(String(u2BeforeVote.payload.text)).not.toContain('Хочу');

    await app.bot.handleUpdate(callbackUpdate(2002, 'game:fantasy_match:vote:NO'));
    const mismatchReveal = [...calls.filter((c) => c.method === 'editMessageText')]
      .reverse()
      .find((c) => c.payload.chat_id === 1001)!;
    expect(String(mismatchReveal.payload.text)).toContain('НЕ СОВПАЛО');
    expect(String(mismatchReveal.payload.text)).not.toContain('Хочу');

    // Round 2: both vote YES -> full match!
    await app.bot.handleUpdate(callbackUpdate(1001, 'game:fantasy_match:next'));
    const round2Question = app.repos.questions.findById(
      app.sessionManager.getOngoingSession(1001)!.current_question_id!
    )!.question_text;
    expect(round2Question).not.toBe(round1Question);

    await app.bot.handleUpdate(callbackUpdate(1001, 'game:fantasy_match:vote:YES'));
    await app.bot.handleUpdate(callbackUpdate(2002, 'game:fantasy_match:vote:YES'));

    const matchReveal = [...calls.filter((c) => c.method === 'editMessageText')]
      .reverse()
      .find((c) => c.payload.chat_id === 2002)!;
    expect(String(matchReveal.payload.text)).toContain('ПОЛНОЕ СОВПАДЕНИЕ');

    // Open Matches list
    await app.bot.handleUpdate(callbackUpdate(1001, 'game:fantasy_match:matches'));
    const matchesView = [...calls.filter((c) => c.method === 'editMessageText')]
      .reverse()
      .find((c) => c.payload.chat_id === 1001)!;
    expect(String(matchesView.payload.text)).toContain(round2Question);
    expect(String(matchesView.payload.text)).not.toContain(round1Question);

    // Next finishes session since both HOT cards are used
    await app.bot.handleUpdate(callbackUpdate(1001, 'game:fantasy_match:back_to_game'));
    await app.bot.handleUpdate(callbackUpdate(1001, 'game:fantasy_match:next'));
    expect(app.sessionManager.getOngoingSession(1001)).toBeNull();

    const history = app.repos.history.listCompletedHistory(1001, 2002);
    expect(history.total).toBe(1);
    expect(history.items[0].summary).toContain('полных совпадений 1');
  });

  it('supports inline mode (@bot in 1-on-1 chat): invite accept, FantasyMatch voting, and IntimateNight via /start ans_', async () => {
    const app = createBotApp(makeConfig(dbPath, false), db);
    attachMockTelegramApi(app, calls);

    app.repos.questions.insertQuestion('fantasy_match', 'HOT', 'Инлайн фантазия', true);
    app.repos.questions.insertQuestion('intimate_night', 'EASY', 'Инлайн вопрос', true);

    // 1. Unpaired user 7001 queries inline -> receives invite card
    const iqId1 = `iq_${updateSeq++}`;
    await app.bot.handleUpdate({
      update_id: updateSeq++,
      inline_query: {
        id: iqId1,
        from: { id: 7001, is_bot: false, first_name: 'Alice' },
        query: '',
        offset: '',
      },
    } as Update);

    const iqAnswer1 = [...calls].reverse().find((c) => c.method === 'answerInlineQuery')!;
    const iqResults1 = iqAnswer1.payload.results as Array<{ id: string }>;
    expect(iqResults1.length).toBe(1);
    expect(iqResults1[0].id).toMatch(/^invite_[A-Z0-9]{6}$/);
    const code = iqResults1[0].id.replace('invite_', '');

    // 2. Partner 7002 clicks "Принять приглашение" directly on the inline message
    const INLINE_ID = 'INLINE_MSG_ABC';
    await app.bot.handleUpdate({
      update_id: updateSeq++,
      callback_query: {
        id: `cb_${updateSeq++}`,
        from: { id: 7002, is_bot: false, first_name: 'Bob' },
        chat_instance: 'ci_inline',
        inline_message_id: INLINE_ID,
        data: `pair:accept:${code}`,
      },
    } as Update);

    const couple = app.accessControl.getActiveCouple(7001)!;
    expect(couple.user_2_id).toBe(7002);
    expect(couple.inline_message_id).toBe(INLINE_ID);

    // 3. Outsider 9999 clicking on INLINE_ID is blocked
    const beforeOutsider = calls.length;
    await app.bot.handleUpdate({
      update_id: updateSeq++,
      callback_query: {
        id: `cb_${updateSeq++}`,
        from: { id: 9999, is_bot: false, first_name: 'Stranger' },
        chat_instance: 'ci_inline',
        inline_message_id: INLINE_ID,
        data: 'menu:games',
      },
    } as Update);
    const outsiderReply = calls.slice(beforeOutsider);
    expect(outsiderReply.length).toBe(1);
    expect(String(outsiderReply[0].payload.text)).toContain('другой паре');

    // 4. Paired user 7001 queries inline -> gets menu and game cards
    await app.bot.handleUpdate({
      update_id: updateSeq++,
      inline_query: {
        id: `iq_${updateSeq++}`,
        from: { id: 7001, is_bot: false, first_name: 'Alice' },
        query: '',
        offset: '',
      },
    } as Update);
    const iqAnswer2 = [...calls].reverse().find((c) => c.method === 'answerInlineQuery')!;
    const iqResults2 = iqAnswer2.payload.results as Array<{ id: string }>;
    expect(iqResults2.some((r) => r.id === 'play_fantasy_match')).toBe(true);
    expect(iqResults2.some((r) => r.id === 'play_intimate_night')).toBe(true);

    // 5. Play FantasyMatch directly inside INLINE_ID
    await app.bot.handleUpdate({
      update_id: updateSeq++,
      callback_query: {
        id: `cb_${updateSeq++}`,
        from: { id: 7001, is_bot: false, first_name: 'Alice' },
        chat_instance: 'ci_inline',
        inline_message_id: INLINE_ID,
        data: 'menu:play:fantasy_match',
      },
    } as Update);
    await app.bot.handleUpdate({
      update_id: updateSeq++,
      callback_query: {
        id: `cb_${updateSeq++}`,
        from: { id: 7001, is_bot: false, first_name: 'Alice' },
        chat_instance: 'ci_inline',
        inline_message_id: INLINE_ID,
        data: 'game:fantasy_match:lvl:HOT',
      },
    } as Update);
    await app.bot.handleUpdate({
      update_id: updateSeq++,
      callback_query: {
        id: `cb_${updateSeq++}`,
        from: { id: 7001, is_bot: false, first_name: 'Alice' },
        chat_instance: 'ci_inline',
        inline_message_id: INLINE_ID,
        data: 'game:fantasy_match:vote:YES',
      },
    } as Update);
    await app.bot.handleUpdate({
      update_id: updateSeq++,
      callback_query: {
        id: `cb_${updateSeq++}`,
        from: { id: 7002, is_bot: false, first_name: 'Bob' },
        chat_instance: 'ci_inline',
        inline_message_id: INLINE_ID,
        data: 'game:fantasy_match:vote:YES',
      },
    } as Update);

    const inlineReveal = [...calls]
      .reverse()
      .find((c) => c.method === 'editMessageText' && c.payload.inline_message_id === INLINE_ID)!;
    expect(String(inlineReveal.payload.text)).toContain('ПОЛНОЕ СОВПАДЕНИЕ');

    // Finish FantasyMatch, start IntimateNight (Online) inside INLINE_ID, and answer via /start ans_<id>
    await app.bot.handleUpdate({
      update_id: updateSeq++,
      callback_query: {
        id: `cb_${updateSeq++}`,
        from: { id: 7001, is_bot: false, first_name: 'Alice' },
        chat_instance: 'ci_inline',
        inline_message_id: INLINE_ID,
        data: 'game:fantasy_match:finish',
      },
    } as Update);
    await app.bot.handleUpdate({
      update_id: updateSeq++,
      callback_query: {
        id: `cb_${updateSeq++}`,
        from: { id: 7001, is_bot: false, first_name: 'Alice' },
        chat_instance: 'ci_inline',
        inline_message_id: INLINE_ID,
        data: 'menu:play:intimate_night',
      },
    } as Update);
    await app.bot.handleUpdate({
      update_id: updateSeq++,
      callback_query: {
        id: `cb_${updateSeq++}`,
        from: { id: 7001, is_bot: false, first_name: 'Alice' },
        chat_instance: 'ci_inline',
        inline_message_id: INLINE_ID,
        data: 'game:intimate_night:mode:online',
      },
    } as Update);
    await app.bot.handleUpdate({
      update_id: updateSeq++,
      callback_query: {
        id: `cb_${updateSeq++}`,
        from: { id: 7001, is_bot: false, first_name: 'Alice' },
        chat_instance: 'ci_inline',
        inline_message_id: INLINE_ID,
        data: 'game:intimate_night:lvl:EASY',
      },
    } as Update);

    const intimateSession = app.sessionManager.getOngoingSession(7001)!;
    const inlineQuestionEdit = [...calls]
      .reverse()
      .find((c) => c.method === 'editMessageText' && c.payload.inline_message_id === INLINE_ID)!;
    expect(JSON.stringify(inlineQuestionEdit.payload.reply_markup)).toContain(
      `https://t.me/couple_test_bot?start=ans_${intimateSession.id}`
    );

    // 7001 jumps to bot chat via ?start=ans_<id> and sends answer -> updates INLINE_ID automatically!
    await app.bot.handleUpdate(textUpdate(7001, `/start ans_${intimateSession.id}`));
    await app.bot.handleUpdate(textUpdate(7001, 'Инлайн-ответ Алисы'));

    const inlineUpdatedAfterAns = [...calls]
      .reverse()
      .find((c) => c.method === 'editMessageText' && c.payload.inline_message_id === INLINE_ID)!;
    expect(String(inlineUpdatedAfterAns.payload.text)).toContain('ответ получен');
    expect(String(inlineUpdatedAfterAns.payload.text)).not.toContain('Инлайн-ответ Алисы');
  });

  it('plays TruthOrDare 18+ game: turn ownership, Online vs In-Person dares, reroll, done, skip, and history', async () => {
    const app = createBotApp(makeConfig(dbPath, true), db);
    attachMockTelegramApi(app, calls);

    app.repos.questions.insertQuestion('tod_truth', 'HOT', 'Откровенная правда 1', true);
    app.repos.questions.insertQuestion('tod_dare_online', 'HOT', 'Онлайн действие 1', true);
    app.repos.questions.insertQuestion('tod_dare_online', 'HOT', 'Онлайн действие 2', true);
    app.repos.questions.insertQuestion('tod_dare_in_person', 'HOT', 'Вживую действие 1', true);

    await app.bot.handleUpdate(textUpdate(1001, '/start'));
    await app.bot.handleUpdate(textUpdate(2002, '/start'));

    // Start TruthOrDare -> choose Online -> choose HOT
    await app.bot.handleUpdate(callbackUpdate(1001, 'menu:play:truth_or_dare'));
    await app.bot.handleUpdate(callbackUpdate(1001, 'game:truth_or_dare:mode:online'));
    await app.bot.handleUpdate(callbackUpdate(1001, 'game:truth_or_dare:lvl:HOT'));

    // Round 1 is User 1001's turn; User 2002 cannot pick on User 1001's turn
    await app.bot.handleUpdate(callbackUpdate(2002, 'game:truth_or_dare:pick:dare'));
    const wrongTurnCb = [...calls].reverse().find((c) => c.method === 'answerCallbackQuery')!;
    expect(String(wrongTurnCb.payload.text)).toContain('Сейчас ход');

    // User 1001 picks Dare -> gets Online Dare -> rerolls -> gets the second Online Dare -> clicks Done
    await app.bot.handleUpdate(callbackUpdate(1001, 'game:truth_or_dare:pick:dare'));
    const firstDareQId = app.sessionManager.getOngoingSession(1001)!.current_question_id!;
    const firstDareText = app.repos.questions.findById(firstDareQId)!.question_text;
    expect(firstDareText).toContain('Онлайн действие');

    await app.bot.handleUpdate(callbackUpdate(1001, 'game:truth_or_dare:reroll'));
    const secondDareQId = app.sessionManager.getOngoingSession(1001)!.current_question_id!;
    expect(secondDareQId).not.toBe(firstDareQId);

    await app.bot.handleUpdate(callbackUpdate(1001, 'game:truth_or_dare:done'));
    const round2Session = app.sessionManager.getOngoingSession(1001)!;
    expect(round2Session.current_round).toBe(2);
    expect(round2Session.current_question_id).toBeNull();

    // Switch to In-Person mid-session via Settings -> Round 2 (User 2002) picks Dare -> gets In-Person Dare!
    await app.bot.handleUpdate(callbackUpdate(2002, 'menu:settings'));
    await app.bot.handleUpdate(callbackUpdate(2002, 'settings:toggle_play_mode'));
    await app.bot.handleUpdate(callbackUpdate(2002, 'menu:resume'));
    await app.bot.handleUpdate(callbackUpdate(2002, 'game:truth_or_dare:pick:dare'));

    const round2Q = app.repos.questions.findById(
      app.sessionManager.getOngoingSession(2002)!.current_question_id!
    )!;
    expect(round2Q.question_text).toBe('Вживую действие 1');

    // Skip Round 2 -> Round 3 (User 1001) picks Truth -> Done -> all HOT cards exhausted -> completes!
    await app.bot.handleUpdate(callbackUpdate(2002, 'game:truth_or_dare:skip'));
    expect(app.sessionManager.getOngoingSession(1001)!.current_round).toBe(3);

    await app.bot.handleUpdate(callbackUpdate(1001, 'game:truth_or_dare:pick:truth'));
    await app.bot.handleUpdate(callbackUpdate(1001, 'game:truth_or_dare:done'));

    expect(app.sessionManager.getOngoingSession(1001)).toBeNull();
    const history = app.repos.history.listCompletedHistory(1001, 2002);
    expect(history.total).toBe(1);
    expect(history.items[0].summary).toContain('Правда или действие 18+');
  });
});
