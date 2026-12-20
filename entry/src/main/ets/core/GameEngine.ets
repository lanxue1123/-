import { SAVE_VERSION, STORY_NODES } from '../data/StoryData';
import {
  ChooseResult,
  Choice,
  ChoiceEffect,
  EndingInfo,
  GameState,
  MetaState,
  SaveData,
  StoryNode
} from '../model/StoryTypes';

function createInitialState(loop: number): GameState {
  const now: number = Date.now();
  return {
    nodeId: 'start',
    money: 8000,
    guard: 20,
    evidence: 0,
    risk: 10,
    trust: 0,
    loop: loop,
    flags: [],
    history: [],
    startedAt: now,
    updatedAt: now
  };
}

export class GameEngine {
  state: GameState = createInitialState(1);
  meta: MetaState = {
    loopCount: 0,
    clearedEndings: [],
    totalChoices: 0
  };
  private nodeMap: Map<string, StoryNode> = new Map<string, StoryNode>();

  constructor() {
    STORY_NODES.forEach((node: StoryNode) => {
      this.nodeMap.set(node.id, node);
    });
  }

  getNode(nodeId?: string): StoryNode {
    const id: string = nodeId ?? this.state.nodeId;
    const node: StoryNode | undefined = this.nodeMap.get(id);
    if (node === undefined) {
      return this.nodeMap.get('start') as StoryNode;
    }
    return node;
  }

  getCurrentNode(): StoryNode {
    return this.getNode(this.state.nodeId);
  }

  getAllEndings(): EndingInfo[] {
    const endings: EndingInfo[] = [];
    STORY_NODES.forEach((node: StoryNode) => {
      if (node.ending !== undefined) {
        endings.push(node.ending);
      }
    });
    return endings;
  }

  isChoiceVisible(choice: Choice): boolean {
    if (choice.hiddenUntilMet !== true) {
      return true;
    }
    return this.isChoiceEnabled(choice);
  }

  isChoiceEnabled(choice: Choice): boolean {
    if (choice.requiredLoop !== undefined && this.state.loop < choice.requiredLoop) {
      return false;
    }
    if (choice.requiredEvidence !== undefined && this.state.evidence < choice.requiredEvidence) {
      return false;
    }
    if (choice.requiredFlag !== undefined && !this.state.flags.includes(choice.requiredFlag)) {
      return false;
    }
    return true;
  }

  lockedReason(choice: Choice): string {
    if (choice.lockedText !== undefined && choice.lockedText.length > 0) {
      return choice.lockedText;
    }
    if (choice.requiredLoop !== undefined && this.state.loop < choice.requiredLoop) {
      return `二周目选项，需要第${choice.requiredLoop}周目`;
    }
    if (choice.requiredEvidence !== undefined && this.state.evidence < choice.requiredEvidence) {
      return `需要${choice.requiredEvidence}项证据`;
    }
    if (choice.requiredFlag !== undefined && !this.state.flags.includes(choice.requiredFlag)) {
      return '当前线索不足';
    }
    return '当前条件不满足';
  }

  choose(choiceId: string): ChooseResult {
    const node: StoryNode = this.getCurrentNode();
    const emptyResult: ChooseResult = {
      ok: false,
      message: '当前选项不可用',
      nodeId: this.state.nodeId
    };
    if (node.choices === undefined) {
      return emptyResult;
    }

    let selected: Choice | null = null;
    for (let i = 0; i < node.choices.length; i++) {
      if (node.choices[i].id === choiceId) {
        selected = node.choices[i];
        break;
      }
    }
    if (selected === null) {
      return { ok: false, message: '未找到选项', nodeId: this.state.nodeId };
    }
    if (!this.isChoiceEnabled(selected)) {
      return { ok: false, message: this.lockedReason(selected), nodeId: this.state.nodeId };
    }

    this.applyEffect(selected.effect);
    this.state.history.unshift(`${node.title}：${selected.text}`);
    if (this.state.history.length > 30) {
      this.state.history = this.state.history.slice(0, 30);
    }
    this.meta.totalChoices += 1;

    let nextId: string = selected.next;
    if (nextId.startsWith('rule:')) {
      nextId = this.resolveRule(nextId.substring(5));
    }
    if (!this.nodeMap.has(nextId)) {
      return { ok: false, message: '剧情节点缺失', nodeId: this.state.nodeId };
    }

    this.state.nodeId = nextId;
    this.state.updatedAt = Date.now();
    const nextNode: StoryNode = this.getNode(nextId);
    if (nextNode.ending !== undefined) {
      this.unlockEnding(nextNode.ending.id);
    }
    return { ok: true, message: '', nodeId: nextId };
  }

  startNewGame(plus: boolean): void {
    const loop: number = plus ? Math.max(2, this.meta.loopCount + 1) : 1;
    this.state = createInitialState(loop);
  }

  loadSave(data: SaveData | null): boolean {
    if (data === null || data === undefined || data.state === undefined ||
      !this.nodeMap.has(data.state.nodeId)) {
      return false;
    }
    this.state = this.cloneState(data.state);
    this.state.updatedAt = Date.now();
    return true;
  }

  toSaveData(slotId: string): SaveData {
    const node: StoryNode = this.getCurrentNode();
    return {
      version: SAVE_VERSION,
      slotId: slotId,
      savedAt: Date.now(),
      chapter: node.chapter,
      title: node.title,
      state: this.cloneState(this.state)
    };
  }

  loadMeta(meta: MetaState): void {
    if (meta === undefined) {
      return;
    }
    this.meta = {
      loopCount: meta.loopCount ?? 0,
      clearedEndings: meta.clearedEndings ?? [],
      totalChoices: meta.totalChoices ?? 0
    };
  }

  cloneState(source: GameState): GameState {
    return {
      nodeId: source.nodeId,
      money: source.money,
      guard: this.clamp(source.guard, 0, 100),
      evidence: Math.max(0, source.evidence),
      risk: this.clamp(source.risk, 0, 100),
      trust: this.clamp(source.trust, 0, 100),
      loop: Math.max(1, source.loop),
      flags: source.flags.slice(),
      history: source.history.slice(),
      startedAt: source.startedAt,
      updatedAt: source.updatedAt
    };
  }

  private applyEffect(effect?: ChoiceEffect): void {
    if (effect === undefined) {
      return;
    }
    if (effect.money !== undefined) {
      this.state.money += effect.money;
    }
    if (effect.guard !== undefined) {
      this.state.guard = this.clamp(this.state.guard + effect.guard, 0, 100);
    }
    if (effect.evidence !== undefined) {
      this.state.evidence = Math.max(0, this.state.evidence + effect.evidence);
    }
    if (effect.risk !== undefined) {
      this.state.risk = this.clamp(this.state.risk + effect.risk, 0, 100);
    }
    if (effect.trust !== undefined) {
      this.state.trust = this.clamp(this.state.trust + effect.trust, 0, 100);
    }
    if (effect.addFlags !== undefined) {
      effect.addFlags.forEach((flag: string) => {
        if (!this.state.flags.includes(flag)) {
          this.state.flags.push(flag);
        }
      });
    }
  }

  private resolveRule(rule: string): string {
    if (rule === 'reportResult') {
      if (this.state.flags.includes('truth_ready') && this.state.evidence >= 5) {
        return 'ending_truth';
      }
      if (this.state.evidence >= 3) {
        return 'ending_good';
      }
      if (this.state.evidence >= 1) {
        return 'ending_neutral';
      }
      return 'ending_late';
    }
    return 'ending_block';
  }

  private unlockEnding(endingId: string): void {
    if (!this.meta.clearedEndings.includes(endingId)) {
      this.meta.clearedEndings.push(endingId);
    }
    this.meta.loopCount = Math.max(this.meta.loopCount, this.state.loop);
  }

  private clamp(value: number, min: number, max: number): number {
    return Math.min(max, Math.max(min, value));
  }
}
