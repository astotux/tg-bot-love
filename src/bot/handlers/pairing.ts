import { Api } from 'grammy';
import { buildMainMenuView } from '../../keyboards/mainMenu.js';
import { HandlerDeps } from './start.js';
import { buildOnboardingView } from '../views.js';

export function formatJoinErrorMessage(
  reason: 'invalid_code' | 'self_invite' | 'already_in_couple'
): string {
  switch (reason) {
    case 'self_invite':
      return 'Нельзя присоединиться к собственному приглашению. Отправьте этот код партнёру.';
    case 'already_in_couple':
      return 'Вы уже состоите в активной паре. Чтобы подключиться к другой, сначала отвяжитесь в Настройках.';
    case 'invalid_code':
      return 'Код не найден или уже использован. Проверьте 6 символов и попробуйте ещё раз.';
  }
}

export async function renderOnboardingForUser(
  api: Api,
  deps: HandlerDeps,
  userId: number,
  chatId: number,
  options?: {
    botUsername?: string;
    forceNewMessage?: boolean;
    noticeText?: string;
  }
): Promise<void> {
  const pending = deps.repos.couples.findPendingInviteByCreator(userId);
  const view = buildOnboardingView({
    inviteCode: pending?.invite_code ?? null,
    botUsername: options?.botUsername,
    noticeText: options?.noticeText,
  });

  await deps.renderer.renderForUser(api, userId, view, {
    fallbackChatId: chatId,
    forceNewMessage: options?.forceNewMessage ?? false,
  });
}

export async function attemptJoinWithCode(
  api: Api,
  deps: HandlerDeps,
  userId: number,
  chatId: number,
  rawCode: string,
  options?: { forceNewMessageForActor?: boolean }
): Promise<{ joined: true } | { joined: false; errorText: string }> {
  const res = deps.repos.couples.joinByInviteCode(userId, rawCode);
  if (!res.ok) {
    return { joined: false, errorText: formatJoinErrorMessage(res.reason) };
  }

  const couple = res.couple;
  deps.repos.userStates.clear(couple.user_1_id);
  if (couple.user_2_id !== null) {
    deps.repos.userStates.clear(couple.user_2_id);
  }

  const mainView = buildMainMenuView(null);

  // Sync creator's anchored message (partner 1)
  await deps.renderer.renderForUser(api, couple.user_1_id, mainView, {
    fallbackChatId: couple.user_1_id,
  });

  // Sync joiner's message (partner 2)
  await deps.renderer.renderForUser(api, userId, mainView, {
    fallbackChatId: chatId,
    forceNewMessage: options?.forceNewMessageForActor ?? false,
  });

  return { joined: true };
}
