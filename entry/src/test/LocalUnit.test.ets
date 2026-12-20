import { describe, it, expect } from '@ohos/hypium';
import { GameEngine } from '../main/ets/core/GameEngine';
import { STORY_NODES } from '../main/ets/data/StoryData';
import { SaveData } from '../main/ets/model/StoryTypes';

export default function localUnitTest() {
  describe('GameEngineTest', () => {
    it('normal_friend_choice_adds_evidence_and_jumps', 0, () => {
      const engine: GameEngine = new GameEngine();
      const result = engine.choose('start_friend');

      expect(result.ok).assertEqual(true);
      expect(engine.state.nodeId).assertEqual('friend_warn');
      expect(engine.state.evidence).assertEqual(1);
      expect(engine.state.guard).assertEqual(30);
      expect(engine.state.trust).assertEqual(8);
    });

    it('normal_report_with_enough_evidence_gets_good_ending', 0, () => {
      const engine: GameEngine = new GameEngine();
      engine.state.nodeId = 'police_report';
      engine.state.evidence = 3;

      const result = engine.choose('report_submit');

      expect(result.ok).assertEqual(true);
      expect(engine.state.nodeId).assertEqual('ending_good');
      expect(engine.meta.clearedEndings.includes('ending_good')).assertEqual(true);
    });

    it('boundary_guard_is_clamped_to_100_and_money_can_be_negative', 0, () => {
      const engine: GameEngine = new GameEngine();
      engine.state.guard = 96;
      engine.state.money = 100;

      engine.choose('start_friend');

      expect(engine.state.guard).assertEqual(100);
      expect(engine.state.money).assertEqual(100);

      engine.state.nodeId = 'lawyer_offer';
      engine.choose('lawyer_pay');
      expect(engine.state.money).assertEqual(-7900);
    });

    it('boundary_locked_choice_cannot_execute_before_required_loop', 0, () => {
      const engine: GameEngine = new GameEngine();
      const ngChoice = engine.getCurrentNode().choices?.find((item) => item.id === 'start_ng_remember');

      expect(ngChoice !== undefined).assertEqual(true);
      if (ngChoice !== undefined) {
        expect(engine.isChoiceVisible(ngChoice)).assertEqual(false);
        expect(engine.isChoiceEnabled(ngChoice)).assertEqual(false);

        engine.state.loop = 2;
        expect(engine.isChoiceVisible(ngChoice)).assertEqual(true);
        expect(engine.isChoiceEnabled(ngChoice)).assertEqual(true);
      }
    });

    it('exception_unknown_choice_keeps_current_node', 0, () => {
      const engine: GameEngine = new GameEngine();
      const beforeNode: string = engine.state.nodeId;

      const result = engine.choose('not_exist_choice');

      expect(result.ok).assertEqual(false);
      expect(engine.state.nodeId).assertEqual(beforeNode);
    });

    it('exception_corrupted_save_returns_false', 0, () => {
      const engine: GameEngine = new GameEngine();
      const invalidNodeSave = {
        version: 1,
        slotId: '1',
        savedAt: 0,
        chapter: '',
        title: '',
        state: {
          nodeId: 'missing_node',
          money: 0,
          guard: 0,
          evidence: 0,
          risk: 0,
          trust: 0,
          loop: 1,
          flags: [],
          history: [],
          startedAt: 0,
          updatedAt: 0
        }
      } as SaveData;

      expect(engine.loadSave(invalidNodeSave)).assertEqual(false);
      expect(engine.loadSave(null)).assertEqual(false);
    });

    it('ng_plus_truth_flag_prefers_true_ending', 0, () => {
      const engine: GameEngine = new GameEngine();
      engine.state.nodeId = 'police_report';
      engine.state.evidence = 8;
      engine.state.flags.push('truth_ready');

      engine.choose('report_submit');

      expect(engine.state.nodeId).assertEqual('ending_truth');
      expect(engine.meta.clearedEndings.includes('ending_truth')).assertEqual(true);
    });

    it('boundary_all_choice_targets_exist', 0, () => {
      const ids: string[] = STORY_NODES.map((node) => node.id);
      let checkedChoices: number = 0;

      STORY_NODES.forEach((node) => {
        if (node.choices === undefined) {
          return;
        }
        node.choices.forEach((choice) => {
          checkedChoices += 1;
          if (!choice.next.startsWith('rule:')) {
            expect(ids.includes(choice.next)).assertEqual(true);
          }
        });
      });

      expect(checkedChoices > 30).assertEqual(true);
    });
  });
}
