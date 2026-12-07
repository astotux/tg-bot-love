import { Api, InlineKeyboard } from 'grammy';

export type QuestionLevel = 'EASY' | 'MEDIUM' | 'HOT';

export type SessionStatus = 'selecting_level' | 'active' | 'paused' | 'completed' | 'cancelled';

export interface UserRecord {
  id: number;
  telegram_id: number;
  display_name: string;
  created_at: string;
}

export interface GameRecord {
  id: number;
  game_key: string;
  name: string;
  description: string;
  enabled: number;
}

export interface QuestionRecord {
  id: number;
  game_key: string;
  level: QuestionLevel;
  question_text: string;
  enabled: number;
  created_at: string;
}

export type CoupleStatus = 'pending' | 'active' | 'unpaired';

export type PlayMode = 'online' | 'in_person';

export interface CoupleRecord {
  id: number;
  user_1_id: number;
  user_2_id: number | null;
  invite_code: string | null;
  status: CoupleStatus;
  group_chat_id: number | null;
  group_message_id: number | null;
  auto_delete_group_answers: number;
  keep_group_reveals: number;
  play_mode: PlayMode;
  play_mode_configured: number;
  inline_message_id: string | null;
  created_at: string;
  updated_at: string;
}

export interface SessionRecord {
  id: number;
  couple_id: number | null;
  game_key: string;
  level: QuestionLevel | null;
  play_mode: PlayMode;
  user_1_id: number;
  user_2_id: number;
  status: SessionStatus;
  current_round: number;
  current_question_id: number | null;
  chat_id: number | null;
  message_id: number | null;
  user_1_chat_id: number | null;
  user_1_message_id: number | null;
  user_2_chat_id: number | null;
  user_2_message_id: number | null;
  group_chat_id: number | null;
  group_message_id: number | null;
  inline_message_id: string | null;
  created_at: string;
  updated_at: string;
}

export interface AnswerRecord {
  id: number;
  session_id: number;
  question_id: number;
  user_id: number;
  answer_text: string;
  created_at: string;
  updated_at: string;
}

export interface SessionQuestionRecord {
  id: number;
  session_id: number;
  question_id: number;
  round_number: number;
  status: 'active' | 'answered' | 'skipped';
}

export type UserStateType =
  | 'idle'
  | 'awaiting_answer'
  | 'confirming_overwrite'
  | 'awaiting_display_name'
  | 'awaiting_pair_code';

export interface UserStateRecord {
  user_id: number;
  session_id: number | null;
  state: UserStateType;
  payload: string | null;
  updated_at: string;
}

export interface GameHistoryRecord {
  id: number;
  session_id: number;
  summary: string;
  completed_at: string;
}

export interface UserMessageRecord {
  user_id: number;
  chat_id: number;
  message_id: number;
  updated_at: string;
}

export interface RenderedView {
  text: string;
  replyMarkup: InlineKeyboard;
  parseMode?: 'HTML';
}

export interface GameContext {
  api: Api;
  actorTelegramId: number;
  coupleIds: [number, number];
  session: SessionRecord | null;
  isGroupChat?: boolean;
  isInlineMode?: boolean;
  inlineMessageId?: string;
  botUsername?: string;
  isReplyAnswer?: boolean;
  callbackData?: string;
  messageText?: string;
}

export interface GameActionResult {
  handled: boolean;
  alertText?: string;
  /** Render updated view for both partners */
  syncBoth?: boolean;
  /** Render updated view only for the acting user */
  renderActorOnly?: boolean;
  /** Custom view to show to actor if not using module.render() */
  actorView?: RenderedView;
  /** Return to main menu for actor */
  returnToMainMenu?: boolean;
  /** In group mode, send a fresh message at the bottom instead of editing in place */
  moveGroupMessageToBottom?: boolean;
  /** When moving to bottom, preserve the previous group message if keep_group_reveals is enabled */
  preservePreviousIfRevealed?: boolean;
}

export interface RenderViewContext {
  isGroupView?: boolean;
  isInlineView?: boolean;
  botUsername?: string;
}

export interface GameModule {
  readonly id: string;
  readonly name: string;
  readonly emoji: string;
  readonly description: string;

  /** Start or resume this game for the couple */
  start(ctx: GameContext): Promise<GameActionResult>;

  /** Handle callback_data starting with `game:<id>:` */
  handleCallback(ctx: GameContext, action: string, args: string[]): Promise<GameActionResult>;

  /** Handle incoming text message when user has an active state for this game */
  handleMessage(ctx: GameContext, text: string): Promise<GameActionResult>;

  /** Render the current game screen for a specific partner (or shared group/inline view) */
  render(
    session: SessionRecord,
    viewerTelegramId: number,
    isGroupView?: boolean,
    renderCtx?: RenderViewContext
  ): RenderedView;
}
