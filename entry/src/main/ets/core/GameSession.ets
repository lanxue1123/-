import { GameEngine } from './GameEngine';

export class GameSession {
  private static instance: GameSession | null = null;
  engine: GameEngine = new GameEngine();
  pendingSlot: string = '';

  static getInstance(): GameSession {
    if (GameSession.instance === null) {
      GameSession.instance = new GameSession();
    }
    return GameSession.instance;
  }
}

export const gameSession: GameSession = GameSession.getInstance();
