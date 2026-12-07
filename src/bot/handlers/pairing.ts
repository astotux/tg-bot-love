import { Api } from 'grammy';
import { buildMainMenuView } from '../../keyboards/mainMenu.js';
import { CoupleRecord, RenderedView, SessionRecord } from '../../types/index.js';
import { buildOnboardingView } from '../views.js';
import { HandlerDeps } from './start.js';

export function formatJoinErrorMessage(
  reason: 'invalid_code' | 'self_invite' | 'already_in_couple' | 'group_taken_by_other'
): string {
  switch (reason) {
    case 'self_invite':
      return 'Нельзя присоединиться к собственному приглашению. Отправьте этот код партнёру.';
    case 'already_in_couple':
      return 'Вы уже состоите в активной паре. Чтобы подключиться к другой, сначала отвяжитесь в Настройках.';
    case 'group_taken_by_other':
      return 'Эта беседа уже привязана к другой паре.';
    case 'invalid_code':
      return 'Код не найден или уже использован. Проверьте 6 символов и попробуйте ещё раз.';
  }
}

export async function renderViewInContext(
  api: Api,
  deps: HandlerDeps,
  target: {
    isGroupChat: boolean;
    inlineMessageId?: string;
    chatId: number;
    userId: number;
    couple?: CoupleRecord | null;
    session?: SessionRecord | null;
    forceNewMessage?: boolean;
  },
  view: RenderedView
): Promise<void> {
  if (target.inlineMessageId) {
    await deps.renderer.renderToInline(api, target.inlineMessageId, view, {
      couple: target.couple,
      session: target.session,
    });
    return;
  }

  if (target.isGroupChat) {
    await deps.renderer.renderToGroup(api, target.chatId, view, {
      couple: target.couple,
      session: target.session,
      forceNewMessage: target.forceNewMessage,
    });
    return;
  }

  await deps.renderer.renderForUser(api, target.userId, view, {
    session: target.session,
    fallbackChatId: target.chatId,
    forceNewMessage: target.forceNewMessage,
  });
}

export async function renderOnboardingForUser(
  api: Api,
  deps: HandlerDeps,
  userId: number,
  chatId: number,
  options?: {
    isGroupChat?: boolean;
    inlineMessageId?: string;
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

  await renderViewInContext(
    api,
    deps,
    {
      isGroupChat: Boolean(options?.isGroupChat),
      inlineMessageId: options?.inlineMessageId,
      chatId,
      userId,
      couple: pending,
      forceNewMessage: options?.forceNewMessage ?? false,
    },
    view
  );
}

export async function attemptJoinWithCode(
  api: Api,
  deps: HandlerDeps,
  userId: number,
  chatId: number,
  rawCode: string,
  options?: {
    isGroupChat?: boolean;
    inlineMessageId?: string;
    forceNewMessageForActor?: boolean;
  }
): Promise<{ joined: true } | { joined: false; errorText: string }> {
  const isGroup = Boolean(options?.isGroupChat);
  const res = deps.repos.couples.joinByInviteCode(userId, rawCode, isGroup ? chatId : undefined);
  if (!res.ok) {
    return { joined: false, errorText: formatJoinErrorMessage(res.reason) };
  }

  const couple = res.couple;
  deps.repos.userStates.clear(couple.user_1_id);
  if (couple.user_2_id !== null) {
    deps.repos.userStates.clear(couple.user_2_id);
  }

  const mainView = buildMainMenuView(null);

  if (options?.inlineMessageId) {
    await deps.renderer.renderToInline(api, options.inlineMessageId, mainView, {
      couple,
    });
    return { joined: true };
  }

  if (couple.group_chat_id !== null && (isGroup || couple.group_chat_id === chatId)) {
    await deps.renderer.renderToGroup(api, couple.group_chat_id, mainView, {
      couple,
      forceNewMessage: options?.forceNewMessageForActor ?? false,
    });
    return { joined: true };
  }

  await deps.renderer.renderForUser(api, couple.user_1_id, mainView, {
    fallbackChatId: couple.user_1_id,
  });

  await deps.renderer.renderForUser(api, userId, mainView, {
    fallbackChatId: chatId,
    forceNewMessage: options?.forceNewMessageForActor ?? false,
  });

  return { joined: true };
}
