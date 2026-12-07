import { Bot, Context } from 'grammy';
import { buildMainMenuView } from '../../keyboards/mainMenu.js';
import { logger } from '../../utils/logger.js';
import { buildEnterPairCodeView, buildSettingsView } from '../views.js';
import { attemptJoinWithCode, renderOnboardingForUser } from './pairing.js';
import { HandlerDeps } from './start.js';

export function registerMessageHandlers(bot: Bot<Context>, deps: HandlerDeps): void {
  const { repos, accessControl, sessionManager, gameManager, renderer } = deps;

  bot.on('message:text', async (ctx) => {
    const userId = ctx.from.id;
    const chatId = ctx.chat.id;
    const text = ctx.message.text;

    // Ignore slash commands that were not matched by command handlers
    if (text.startsWith('/')) {
      return;
    }

    try {
      const userState = repos.userStates.get(userId);

      if (userState?.state === 'awaiting_pair_code') {
        const joinRes = await attemptJoinWithCode(ctx.api, deps, userId, chatId, text, {
          forceNewMessageForActor: false,
        });
        if (!joinRes.joined) {
          await renderer.renderForUser(ctx.api, userId, buildEnterPairCodeView(joinRes.errorText), {
            fallbackChatId: chatId,
          });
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

        const coupleIds = accessControl.getCoupleIds(userId);
        if (!coupleIds) {
          await renderOnboardingForUser(ctx.api, deps, userId, chatId, {
            botUsername: ctx.me?.username,
          });
          return;
        }

        const counts = repos.questions.countByLevel('intimate_night');
        await renderer.renderForUser(
          ctx.api,
          userId,
          buildSettingsView(repos, coupleIds, userId, counts),
          { fallbackChatId: chatId }
        );
        return;
      }

      const res = await gameManager.handleUserMessage(ctx.api, userId, chatId, text);
      if (res.returnToMainMenu) {
        const ongoing = sessionManager.getOngoingSession(userId);
        const gameName = ongoing ? gameManager.getModule(ongoing.game_key)?.name : undefined;
        await renderer.renderForUser(ctx.api, userId, buildMainMenuView(ongoing, gameName), {
          session: ongoing,
          fallbackChatId: chatId,
        });
      }
    } catch (err) {
      logger.error('Error handling incoming text message', { userId, err });
    }
  });
}
