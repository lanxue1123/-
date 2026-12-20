export interface ChoiceEffect {
  money?: number;
  guard?: number;
  evidence?: number;
  risk?: number;
  trust?: number;
  addFlags?: string[];
}

export interface Choice {
  id: string;
  text: string;
  next: string;
  effect?: ChoiceEffect;
  requiredEvidence?: number;
  requiredLoop?: number;
  requiredFlag?: string;
  lockedText?: string;
  hiddenUntilMet?: boolean;
}

export interface EndingInfo {
  id: string;
  title: string;
  tone: 'bad' | 'neutral' | 'good' | 'true';
  summary: string;
  lesson: string;
}

export interface StoryNode {
  id: string;
  chapter: string;
  title: string;
  speaker?: string;
  image?: string;
  texts: string[];
  choices?: Choice[];
  ending?: EndingInfo;
}

export interface GameState {
  nodeId: string;
  money: number;
  guard: number;
  evidence: number;
  risk: number;
  trust: number;
  loop: number;
  flags: string[];
  history: string[];
  startedAt: number;
  updatedAt: number;
}

export interface SaveData {
  version: number;
  slotId: string;
  savedAt: number;
  chapter: string;
  title: string;
  state: GameState;
}

export interface MetaState {
  loopCount: number;
  clearedEndings: string[];
  totalChoices: number;
}

export interface ChooseResult {
  ok: boolean;
  message: string;
  nodeId: string;
}
