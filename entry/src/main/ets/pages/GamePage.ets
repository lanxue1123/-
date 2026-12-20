import { common } from '@kit.AbilityKit';
import { router } from '@kit.ArkUI';
import { gameSession } from '../core/GameSession';
import { AUTO_SLOT, SaveStore } from '../data/SaveStore';
import { ImageAssets } from '../common/ImageAssets';
import { Choice, GameState, SaveData, StoryNode } from '../model/StoryTypes';
import { SavePanel } from '../components/SavePanel';

@Entry
@Component
struct GamePage {
  @State state: GameState = gameSession.engine.cloneState(gameSession.engine.state);
  @State node: StoryNode = gameSession.engine.getCurrentNode();
  @State lineCount: number = 1;
  @State saves: SaveData[] = [];
  @State showSave: boolean = false;
  @State showLoad: boolean = false;
  @State toast: string = '';
  private context: common.UIAbilityContext = getContext(this) as common.UIAbilityContext;
  private store: SaveStore = SaveStore.getInstance();
  private toastTimer: number = -1;

  async aboutToAppear(): Promise<void> {
    await this.store.init(this.context);
    await this.refreshSaves();
    await this.store.save(AUTO_SLOT, gameSession.engine.toSaveData(AUTO_SLOT));
  }

  refreshView(): void {
    this.state = gameSession.engine.cloneState(gameSession.engine.state);
    this.node = gameSession.engine.getCurrentNode();
    this.lineCount = 1;
  }

  async refreshSaves(): Promise<void> {
    this.saves = await this.store.listSaves();
  }

  showMessage(message: string): void {
    this.toast = message;
    if (this.toastTimer !== -1) {
      clearTimeout(this.toastTimer);
    }
    this.toastTimer = setTimeout(() => {
      this.toast = '';
    }, 1800);
  }

  async choose(choice: Choice): Promise<void> {
    if (!gameSession.engine.isChoiceEnabled(choice)) {
      this.showMessage(gameSession.engine.lockedReason(choice));
      return;
    }
    const result = gameSession.engine.choose(choice.id);
    if (!result.ok) {
      this.showMessage(result.message);
      return;
    }
    await this.store.save(AUTO_SLOT, gameSession.engine.toSaveData(AUTO_SLOT));
    await this.store.saveMeta(gameSession.engine.meta);
    await this.refreshSaves();
    this.refreshView();
  }

  async saveToSlot(slotId: string): Promise<void> {
    const ok: boolean = await this.store.save(slotId, gameSession.engine.toSaveData(slotId));
    if (ok) {
      this.showSave = false;
      this.showMessage('存档成功');
      await this.refreshSaves();
    } else {
      this.showMessage('存档失败');
    }
  }

  async loadFromSlot(slotId: string): Promise<void> {
    const data: SaveData | null = await this.store.load(slotId);
    if (data === null || !gameSession.engine.loadSave(data)) {
      this.showMessage('存档已损坏或不存在');
      return;
    }
    this.showLoad = false;
    this.refreshView();
    await this.store.save(AUTO_SLOT, gameSession.engine.toSaveData(AUTO_SLOT));
    this.showMessage('读档成功');
  }

  async deleteSlot(slotId: string): Promise<void> {
    await this.store.delete(slotId);
    await this.refreshSaves();
    this.showMessage('存档已删除');
  }

  async startNewGamePlus(): Promise<void> {
    gameSession.engine.startNewGame(true);
    await this.store.saveMeta(gameSession.engine.meta);
    await this.store.save(AUTO_SLOT, gameSession.engine.toSaveData(AUTO_SLOT));
    await this.refreshSaves();
    this.refreshView();
  }

  backToMenu(): void {
    router.back();
  }

  advanceText(): void {
    if (this.lineCount < this.node.texts.length) {
      this.lineCount += 1;
    }
  }

  visibleChoices(): Choice[] {
    if (this.node.choices === undefined) {
      return [];
    }
    return this.node.choices.filter((choice: Choice) => gameSession.engine.isChoiceVisible(choice));
  }

  moneyColor(): string {
    return this.state.money < 0 ? '#F87171' : '#FDE68A';
  }

  @Builder
  statPill(label: string, value: string, color: string) {
    Row({ space: 5 }) {
      Text(label)
        .fontSize(11)
        .fontColor('#94A3B8')
      Text(value)
        .fontSize(12)
        .fontWeight(FontWeight.Bold)
        .fontColor(color)
    }
    .padding({ left: 9, right: 9, top: 5, bottom: 5 })
    .borderRadius(12)
    .backgroundColor('#111C2E')
    .margin({ right: 6, bottom: 6 })
  }

  @Builder
  choiceItem(choice: Choice) {
    Column() {
      Text(choice.text)
        .fontSize(15)
        .fontColor(gameSession.engine.isChoiceEnabled(choice) ? '#E2E8F0' : '#64748B')
        .lineHeight(22)
        .width('100%')
      if (!gameSession.engine.isChoiceEnabled(choice)) {
        Text(gameSession.engine.lockedReason(choice))
          .fontSize(12)
          .fontColor('#FBBF24')
          .margin({ top: 6 })
          .width('100%')
      }
    }
    .width('100%')
    .padding(14)
    .borderRadius(14)
    .backgroundColor(gameSession.engine.isChoiceEnabled(choice) ? '#16233A' : '#0F172A')
    .border({ width: 1, color: gameSession.engine.isChoiceEnabled(choice) ? '#26364F' : '#1E293B' })
    .margin({ bottom: 10 })
    .onClick(() => {
      this.choose(choice);
    })
  }

  @Builder
  endingPanel() {
    Column() {
      Text(this.node.ending === undefined ? '' : this.node.ending.title)
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .fontColor('#FDE68A')
        .width('100%')
      Text(this.node.ending === undefined ? '' : this.node.ending.lesson)
        .fontSize(14)
        .fontColor('#CBD5E1')
        .lineHeight(23)
        .margin({ top: 10 })
        .width('100%')
      Button('开启二周目（保留结局与隐藏线索）')
        .width('100%')
        .height(46)
        .backgroundColor('#F5B94E')
        .fontColor('#111827')
        .borderRadius(14)
        .margin({ top: 16 })
        .onClick(() => {
          this.startNewGamePlus();
        })
      Button('回到主菜单')
        .width('100%')
        .height(44)
        .backgroundColor('#16233A')
        .fontColor('#CBD5E1')
        .borderRadius(14)
        .margin({ top: 10 })
        .onClick(() => {
          this.backToMenu();
        })
    }
    .width('100%')
    .padding(16)
    .borderRadius(16)
    .backgroundColor('#111C2E')
  }

  build() {
    Stack() {
      Column() {
        Row() {
          Text('菜单')
            .fontSize(14)
            .fontColor('#94A3B8')
            .onClick(() => {
              this.backToMenu();
            })
          Text(this.node.chapter)
            .fontSize(13)
            .fontColor('#7DD3FC')
            .layoutWeight(1)
            .textAlign(TextAlign.Center)
            .maxLines(1)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
          Text('存档')
            .fontSize(14)
            .fontColor('#F5B94E')
            .margin({ right: 14 })
            .onClick(() => {
              this.refreshSaves().then(() => {
                this.showSave = true;
              });
            })
          Text('读档')
            .fontSize(14)
            .fontColor('#F5B94E')
            .onClick(() => {
              this.refreshSaves().then(() => {
                this.showLoad = true;
              });
            })
        }
        .width('100%')
        .padding({ top: 14, bottom: 8 })

        Flex({ wrap: FlexWrap.Wrap }) {
          this.statPill('余额', `¥${this.state.money}`, this.moneyColor())
          this.statPill('警惕', `${this.state.guard}`, '#4ADE80')
          this.statPill('证据', `${this.state.evidence}`, '#7DD3FC')
          this.statPill('风险', `${this.state.risk}`, '#FB7185')
          this.statPill('周目', `${this.state.loop}`, '#C4B5FD')
        }
        .width('100%')

        Scroll() {
          Column() {
            Image(ImageAssets.get(this.node.image))
              .width('100%')
              .height(178)
              .objectFit(ImageFit.Cover)
              .borderRadius(18)
              .margin({ bottom: 14 })

            Text(this.node.title)
              .fontSize(24)
              .fontWeight(FontWeight.Bold)
              .fontColor('#F8FAFC')
              .width('100%')
              .margin({ bottom: 12 })

            Column() {
              ForEach(this.node.texts.slice(0, this.lineCount), (text: string, index: number) => {
                Text(text)
                  .fontSize(16)
                  .fontColor('#D7E0EE')
                  .lineHeight(27)
                  .width('100%')
                  .margin({ bottom: index < this.lineCount - 1 ? 12 : 0 })
              }, (text: string, index: number) => `${index}-${text.length}`)
            }
            .width('100%')
            .padding(16)
            .borderRadius(18)
            .backgroundColor('#101A2C')
            .onClick(() => {
              this.advanceText();
            })

            if (this.lineCount < this.node.texts.length) {
              Text('点击文本继续 ▾')
                .fontSize(12)
                .fontColor('#64748B')
                .margin({ top: 10, bottom: 6 })
            }

            if (this.lineCount >= this.node.texts.length && this.node.ending !== undefined) {
              Column() {
                this.endingPanel()
              }
              .width('100%')
              .margin({ top: 14, bottom: 24 })
            } else if (this.lineCount >= this.node.texts.length) {
              Column() {
                ForEach(this.visibleChoices(), (choice: Choice) => {
                  this.choiceItem(choice)
                }, (choice: Choice) => choice.id)
              }
              .width('100%')
              .margin({ top: 14, bottom: 24 })
            }
          }
          .width('100%')
        }
        .layoutWeight(1)
        .scrollBar(BarState.Off)
        .align(Alignment.Top)
      }
      .width('100%')
      .height('100%')
      .padding({ left: 18, right: 18 })
      .backgroundColor('#070D18')

      if (this.toast.length > 0) {
        Text(this.toast)
          .fontSize(14)
          .fontColor('#111827')
          .backgroundColor('#FDE68A')
          .padding({ left: 16, right: 16, top: 10, bottom: 10 })
          .borderRadius(20)
          .position({ bottom: 90 })
      }

      SavePanel({
        visible: $showSave,
        mode: 'save',
        saves: this.saves,
        onSelect: (slotId: string) => {
          this.saveToSlot(slotId);
        },
        onDelete: (slotId: string) => {
          this.deleteSlot(slotId);
        }
      })

      SavePanel({
        visible: $showLoad,
        mode: 'load',
        saves: this.saves,
        onSelect: (slotId: string) => {
          this.loadFromSlot(slotId);
        },
        onDelete: (slotId: string) => {
          this.deleteSlot(slotId);
        }
      })
    }
    .width('100%')
    .height('100%')
  }
}
