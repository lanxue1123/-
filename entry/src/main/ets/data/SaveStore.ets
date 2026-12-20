import { common } from '@kit.AbilityKit';
import { preferences } from '@kit.ArkData';
import { MetaState, SaveData } from '../model/StoryTypes';

const STORE_NAME: string = 'anti_fraud_story_store';
const SAVE_KEY_PREFIX: string = 'save_';
const META_KEY: string = 'meta_state';
export const AUTO_SLOT: string = 'auto';
export const MANUAL_SLOTS: string[] = ['1', '2', '3'];

export class SaveStore {
  private static instance: SaveStore | null = null;
  private prefs: preferences.Preferences | null = null;

  static getInstance(): SaveStore {
    if (SaveStore.instance === null) {
      SaveStore.instance = new SaveStore();
    }
    return SaveStore.instance;
  }

  async init(context: common.Context): Promise<void> {
    if (this.prefs === null) {
      this.prefs = await preferences.getPreferences(context, STORE_NAME);
    }
  }

  async save(slotId: string, data: SaveData): Promise<boolean> {
    if (this.prefs === null) {
      return false;
    }
    try {
      await this.prefs.put(SAVE_KEY_PREFIX + slotId, JSON.stringify(data));
      await this.prefs.flush();
      return true;
    } catch (err) {
      return false;
    }
  }

  async load(slotId: string): Promise<SaveData | null> {
    if (this.prefs === null) {
      return null;
    }
    try {
      const raw: string = await this.prefs.get(SAVE_KEY_PREFIX + slotId, '') as string;
      if (raw.length === 0) {
        return null;
      }
      const data: SaveData = JSON.parse(raw) as SaveData;
      if (data === undefined || data.state === undefined || data.state.nodeId === undefined) {
        return null;
      }
      return data;
    } catch (err) {
      return null;
    }
  }

  async listSaves(): Promise<SaveData[]> {
    const ids: string[] = [AUTO_SLOT].concat(MANUAL_SLOTS);
    const result: SaveData[] = [];
    for (let i = 0; i < ids.length; i++) {
      const data: SaveData | null = await this.load(ids[i]);
      if (data !== null) {
        result.push(data);
      }
    }
    return result;
  }

  async delete(slotId: string): Promise<void> {
    if (this.prefs === null) {
      return;
    }
    await this.prefs.delete(SAVE_KEY_PREFIX + slotId);
    await this.prefs.flush();
  }

  async saveMeta(meta: MetaState): Promise<boolean> {
    if (this.prefs === null) {
      return false;
    }
    try {
      await this.prefs.put(META_KEY, JSON.stringify(meta));
      await this.prefs.flush();
      return true;
    } catch (err) {
      return false;
    }
  }

  async loadMeta(): Promise<MetaState | null> {
    if (this.prefs === null) {
      return null;
    }
    try {
      const raw: string = await this.prefs.get(META_KEY, '') as string;
      if (raw.length === 0) {
        return null;
      }
      return JSON.parse(raw) as MetaState;
    } catch (err) {
      return null;
    }
  }
}
