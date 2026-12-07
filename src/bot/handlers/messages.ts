import { Bot, Context } from 'grammy';
import { isGroupChatType } from '../../core/accessControl.js';
import { buildMainMenuView } from '../../keyboards/mainMenu.js';
import { logger } from '../../utils/logger.js';
import { buildEnterPairCodeView, buildSettingsView } from '../views.js';
import { attemptJoinWithCode, renderOnboardingForUser, renderViewInContext } from './pairing.js';
import { HandlerDeps } from './start.js';

export function registerMessageHandlers(bot: Bot<Context>, deps: HandlerDeps): void {
  const { repos, accessControl, sessionManager, gameManager } = deps;

  bot.on('message:text', async (ctx) => {
    const userId = ctx.from.id;
    const chatId = ctx.chat.id;
    const isGroupChat = isGroupChatType(ctx.chat?.type);
    const text = ctx.message.text;

    // Ignore slash commands not handled by command handlers
    if (text.startsWith('/')) {
      return;
    }

    try {
      const userState = repos.userStates.get(userId);
      const replyToMsgId = ctx.message.reply_to_message?.message_id;

      if (userState?.state === 'awaiting_pair_code') {
        const trimmed = text.trim();
        // In a group chat, ignore casual chatter unless it looks like a 6-char code or replies to the bot
        if (isGroupChat) {
          const isReplyToBot = ctx.message.reply_to_message?.from?.id === ctx.me?.id;
          if (!isReplyToBot && !/^[A-Za-z0-9]{6}$/.test(trimmed)) {
            return;
          }
        }

        const joinRes = await attemptJoinWithCode(ctx.api, deps, userId, chatId, trimmed, {
          isGroupChat,
          forceNewMessageForActor: false,
        });
        if (!joinRes.joined) {
          await renderViewInContext(
            ctx.api,
            deps,
            { isGroupChat, chatId, userId },
            buildEnterPairCodeView(joinRes.errorText)
          );
        }
        return;
      }

      if (userState?.state === 'awaiting_display_name') {
        const cleanName = text.trim().slice(0, 32);
        if (!cleanName) {
          return;
        }
        repos.users.updateDisplayName(userId, cleanName);
        repos.userStates.clear(userId);

        const couple = accessControl.getActiveCouple(userId);
        if (!couple) {
          await renderOnboardingForUser(ctx.api, deps, userId, chatId, {
            isGroupChat,
            botUsername: ctx.me?.username,
          });
          return;
        }

        const counts = repos.questions.countByLevel('intimate_night');
        await renderViewInContext(
          ctx.api,
          deps,
          { isGroupChat, chatId, userId, couple },
          buildSettingsView(repos, couple, userId, counts)
        );
        return;
      }

      if (isGroupChat) {
        const couple = accessControl.getActiveCoupleByGroupChat(chatId);
        if (!couple || (couple.user_1_id !== userId && couple.user_2_id !== userId)) {
          return;
        }

        const session = sessionManager.getOngoingSession(userId);
        if (!session || session.status !== 'active' || session.current_question_id === null) {
          // Do not butt into normal group chat when there is no active game
          return;
        }

        const existingAnswers = repos.answers.getAnswersForQuestion(
          session.id,
          session.current_question_id
        );
        const bothAnswered =
          existingAnswers.some((a) => a.user_id === session.user_1_id) &&
          existingAnswers.some((a) => a.user_id === session.user_2_id);
        const isAwaitingState =
          userState?.state === 'awaiting_answer' && userState.session_id === session.id;

        // If both already answered (discussing the round), never intercept casual messages or replies
        if (bothAnswered && !isAwaitingState) {
          return;
        }

        const activeGroupMsgId = session.group_message_id ?? couple.group_message_id;
        const isReplyAnswer = Boolean(
          replyToMsgId && activeGroupMsgId && replyToMsgId === activeGroupMsgId
        );

        if (!isAwaitingState && !isReplyAnswer) {
          return;
        }

        const res = await gameManager.handleUserMessage(ctx.api, userId, chatId, text, {
          isGroupChat: true,
          isReplyAnswer,
        });

        if (res.handled && couple.auto_delete_group_answers === 1) {
          try {
            await ctx.api.deleteMessage(chatId, ctx.message.message_id);
          } catch {
            // Optional: ignore if bot lacks admin delete rights
          }
        }
        return;
      }

      // Private chat message handling
      const res = await gameManager.handleUserMessage(ctx.api, userId, chatId, text, {
        isGroupChat: false,
        isReplyAnswer: false,
        botUsername: ctx.me?.username,
      });
      if (res.handled && res.updatedInline) {
        const couple = accessControl.getActiveCouple(userId);
        const ongoing = sessionManager.getOngoingSession(userId);
        await renderViewInContext(
          ctx.api,
          deps,
          { isGroupChat: false, chatId, userId, couple, session: ongoing },
          {
            text: [
              '✅ <b>Ответ сохранён!</b>',
              '',
              'Карточка игры в вашей переписке с партнёром обновлена — можно вернуться туда.',
            ].join('\n'),
            replyMarkup: buildMainMenuView(ongoing).replyMarkup,
            parseMode: 'HTML',
          }
        );
      } else if (res.returnToMainMenu) {
        const couple = accessControl.getActiveCouple(userId);
        const ongoing = sessionManager.getOngoingSession(userId);
        const gameName = ongoing ? gameManager.getModule(ongoing.game_key)?.name : undefined;
        await renderViewInContext(
          ctx.api,
          deps,
          { isGroupChat: false, chatId, userId, couple, session: ongoing },
          buildMainMenuView(ongoing, gameName)
        );
      }
    } catch (err) {
      logger.error('Error handling incoming text message', { userId, err });
    }
  });
}
