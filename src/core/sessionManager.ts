import { Repositories } from '../database/repositories/index.js';
import { CoupleRecord, SessionRecord } from '../types/index.js';
import { AsyncMutex } from '../utils/helpers.js';
import { AccessControl } from './accessControl.js';

export class SessionManager {
  private readonly coupleMutexes = new Map<number, AsyncMutex>();
  private readonly userMutexes = new Map<number, AsyncMutex>();

  constructor(
    private readonly repos: Repositories,
    private readonly accessControl: AccessControl
  ) {}

  private getCoupleMutex(coupleId: number): AsyncMutex {
    let mutex = this.coupleMutexes.get(coupleId);
    if (!mutex) {
      mutex = new AsyncMutex();
      this.coupleMutexes.set(coupleId, mutex);
    }
    return mutex;
  }

  private getUserMutex(userId: number): AsyncMutex {
    let mutex = this.userMutexes.get(userId);
    if (!mutex) {
      mutex = new AsyncMutex();
      this.userMutexes.set(userId, mutex);
    }
    return mutex;
  }

  /**
   * Serializes state-mutating operations per couple (or per user if unpaired).
   */
  runLockedForUser<T>(userId: number, fn: () => Promise<T>): Promise<T> {
    const couple = this.accessControl.getActiveCouple(userId);
    if (couple) {
      return this.getCoupleMutex(couple.id).runExclusive(fn);
    }
    return this.getUserMutex(userId).runExclusive(fn);
  }

  runLockedForCouple<T>(coupleId: number, fn: () => Promise<T>): Promise<T> {
    return this.getCoupleMutex(coupleId).runExclusive(fn);
  }

  getOngoingSession(userId: number): SessionRecord | null {
    const couple = this.accessControl.getActiveCouple(userId);
    if (!couple || couple.user_2_id === null) {
      return null;
    }
    return this.repos.sessions.findOngoingSession(couple.user_1_id, couple.user_2_id, couple.id);
  }

  getAuthorizedSession(sessionId: number, actorTelegramId: number): SessionRecord | null {
    if (!this.accessControl.isValidTelegramId(actorTelegramId)) {
      return null;
    }
    const session = this.repos.sessions.findById(sessionId);
    if (!session || !this.accessControl.canAccessSession(session, actorTelegramId)) {
      return null;
    }
    return session;
  }

  cancelOngoingSession(actorTelegramId: number): { session: SessionRecord; couple: CoupleRecord } | null {
    const couple = this.accessControl.getActiveCouple(actorTelegramId);
    if (!couple || couple.user_2_id === null) {
      return null;
    }

    const session = this.repos.sessions.findOngoingSession(
      couple.user_1_id,
      couple.user_2_id,
      couple.id
    );
    if (!session) {
      return null;
    }
    if (!this.accessControl.canAccessSession(session, actorTelegramId)) {
      return null;
    }

    const updated = this.repos.sessions.setStatus(session.id, 'cancelled')!;
    this.repos.userStates.clearForSession(session.id);
    return { session: updated, couple };
  }
}
