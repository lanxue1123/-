import { common } from '@kit.AbilityKit';
import { router } from '@kit.ArkUI';
import { GAME_TITLE } from '../data/StoryData';
import { gameSession } from '../core/GameSession';
import { AUTO_SLOT, SaveStore } from '../data/SaveStore';
import { EndingInfo, MetaState, SaveData } from '../model/StoryTypes';
import { SavePanel } from '../components/SavePanel';

@Entry
@Component
struct Index {
  @State screen: string = 'menu';
  @State saves: SaveData[] = [];
  @State showLoad: boolean = false;
  @State meta: MetaState = { loopCount: 0, clearedEndings: [], totalChoices: 0 };
  private context: common.UIAbilityContext = getContext(this) as common.UIAbilityContext;
  private store: SaveStore = SaveStore.getInstance();
  private tips: string[] = [
    '正规继承、公证、银行验资不会要求向个人账户转账，也不会用倒计时逼你操作。',
    '短信验证码、支付密码和人脸识别都可能直接产生转账或贷款授权。',
    '陌生APP不要随意读取短信、通讯录，更不要开启屏幕共享、自动扣款和贷款授权。',
    '小额返利、导师带单、提现前缴税或交解冻金，是虚假投资诈骗的常见流程。',
    '遇到诈骗后立即报警、联系银行冻结账户，并保留聊天、转账、合同、APP和录屏证据。',
    '声称可以付费帮你追回损失的“黑客”“维权大师”，可能是第二轮诈骗。'
  ];

  async aboutToAppear(): Promise<void> {
    await this.store.init(this.context);
    await this.refreshData();
  }

  async refreshData(): Promise<void> {
    this.saves = await this.store.listSaves();
    const savedMeta: MetaState | null = await this.store.loadMeta();
    if (savedMeta !== null) {
      this.meta = savedMeta;
      gameSession.engine.loadMeta(savedMeta);
    }
  }

  hasAutoSave(): boolean {
    for (let i = 0; i < this.saves.length; i++) {
      if (this.saves[i].slotId === AUTO_SLOT) {
        return true;
      }
    }
    return false;
  }

  async startNewGame(): Promise<void> {
    gameSession.engine.startNewGame(false);
    await this.store.saveMeta(gameSession.engine.meta);
    router.pushUrl({ url: 'pages/GamePage' });
  }

  async continueGame(): Promise<void> {
    const data: SaveData | null = await this.store.load(AUTO_SLOT);
    if (data !== null && gameSession.engine.loadSave(data)) {
      router.pushUrl({ url: 'pages/GamePage' });
    }
  }

  async loadSlot(slotId: string): Promise<void> {
    const data: SaveData | null = await this.store.load(slotId);
    if (data !== null && gameSession.engine.loadSave(data)) {
      this.showLoad = false;
      router.pushUrl({ url: 'pages/GamePage' });
    }
  }

  async deleteSlot(slotId: string): Promise<void> {
    await this.store.delete(slotId);
    await this.refreshData();
  }

  isEndingUnlocked(id: string): boolean {
    return this.meta.clearedEndings.includes(id);
  }

  @Builder
  topBar(title: string) {
    Row() {
      Text('返回')
        .fontSize(15)
        .fontColor('#F5B94E')
        .onClick(() => {
          this.screen = 'menu';
        })
      Text(title)
        .fontSize(22)
        .fontWeight(FontWeight.Bold)
        .fontColor('#F8FAFC')
        .layoutWeight(1)
        .textAlign(TextAlign.Center)
        .margin({ right: 36 })
    }
    .width('100%')
    .padding({ top: 18, bottom: 14 })
  }

  @Builder
  endingsView() {
    Column() {
      this.topBar('结局图鉴')
      Scroll() {
        Column({ space: 12 }) {
          ForEach(gameSession.engine.getAllEndings(), (ending: EndingInfo) => {
            Column() {
              Text(this.isEndingUnlocked(ending.id) ? ending.title : '未解锁结局')
                .fontSize(17)
                .fontWeight(FontWeight.Bold)
                .fontColor(this.isEndingUnlocked(ending.id) ? '#F8FAFC' : '#64748B')
                .width('100%')
              if (this.isEndingUnlocked(ending.id)) {
                Text(ending.summary)
                  .fontSize(14)
                  .fontColor('#CBD5E1')
                  .lineHeight(22)
                  .margin({ top: 8 })
                Text(`反诈提示：${ending.lesson}`)
                  .fontSize(13)
                  .fontColor('#FDE68A')
                  .lineHeight(21)
                  .margin({ top: 8 })
              } else {
                Text('完成对应分支后解锁。不同证据、资金和选择会导向不同结局。')
                  .fontSize(13)
                  .fontColor('#475569')
                  .margin({ top: 8 })
              }
            }
            .width('100%')
            .padding(16)
            .borderRadius(16)
            .backgroundColor('#111C2E')
          }, (ending: EndingInfo) => ending.id)
        }
        .width('100%')
        .padding({ bottom: 30 })
      }
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
    .padding({ left: 20, right: 20 })
    .backgroundColor('#070D18')
  }

  @Builder
  tipsView() {
    Column() {
      this.topBar('反诈手册')
      Scroll() {
        Column({ space: 12 }) {
          ForEach(this.tips, (tip: string, index: number) => {
            Row({ space: 12 }) {
              Text(`${index + 1}`)
                .fontSize(15)
                .fontWeight(FontWeight.Bold)
                .fontColor('#111827')
                .backgroundColor('#F5B94E')
                .borderRadius(14)
                .width(28)
                .height(28)
                .textAlign(TextAlign.Center)
              Text(tip)
                .fontSize(14)
                .fontColor('#CBD5E1')
                .lineHeight(22)
                .layoutWeight(1)
            }
            .width('100%')
            .padding(14)
            .borderRadius(14)
            .backgroundColor('#111C2E')
          }, (tip: string, index: number) => `${index}-${tip}`)
        }
        .width('100%')
        .padding({ bottom: 30 })
      }
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
    .padding({ left: 20, right: 20 })
    .backgroundColor('#070D18')
  }

  build() {
    Stack() {
      if (this.screen === 'menu') {
        Stack({ alignContent: Alignment.BottomStart }) {
          Image($r('app.media.cover'))
            .width('100%')
            .height('100%')
            .objectFit(ImageFit.Cover)
          Column()
            .width('100%')
            .height('100%')
            .backgroundColor('rgba(7,13,24,0.46)')

          Column() {
            Text('搞笑反诈互动文字游戏')
              .fontSize(14)
              .fontColor('#FDE68A')
              .letterSpacing(3)
              .margin({ bottom: 8 })
            Text(GAME_TITLE)
              .fontSize(48)
              .fontWeight(FontWeight.Bold)
              .fontColor('#F8FAFC')
              .margin({ bottom: 10 })
            Text('一个亿还没到账，验证码、存款和贷款授权先危在旦夕。识破离谱套路，打出你的结局。')
              .fontSize(15)
              .fontColor('#E2E8F0')
              .lineHeight(23)
              .margin({ bottom: 26 })

            Button('继续游戏')
              .width('100%')
              .height(50)
              .fontSize(17)
              .fontWeight(FontWeight.Bold)
              .backgroundColor('#F5B94E')
              .fontColor('#111827')
              .borderRadius(14)
              .margin({ bottom: 12 })
              .onClick(() => {
                this.continueGame();
              })
            if (!this.hasAutoSave()) {
              Text('暂无自动存档，请先开始新游戏')
                .fontSize(12)
                .fontColor('#CBD5E1')
                .width('100%')
                .textAlign(TextAlign.Center)
                .margin({ top: -4, bottom: 10 })
            }
            Button('新的游戏')
              .width('100%')
              .height(50)
              .fontSize(17)
              .backgroundColor('#16233A')
              .fontColor('#E2E8F0')
              .borderRadius(14)
              .margin({ bottom: 12 })
              .onClick(() => {
                this.startNewGame();
              })
            Button('读取存档')
              .width('100%')
              .height(50)
              .fontSize(17)
              .backgroundColor('#16233A')
              .fontColor('#E2E8F0')
              .borderRadius(14)
              .margin({ bottom: 12 })
              .onClick(() => {
                this.refreshData().then(() => {
                  this.showLoad = true;
                });
              })
            Row({ space: 10 }) {
              Button('结局图鉴')
                .layoutWeight(1)
                .height(44)
                .backgroundColor('#111C2E')
                .fontColor('#CBD5E1')
                .onClick(() => {
                  this.screen = 'endings';
                })
              Button('反诈手册')
                .layoutWeight(1)
                .height(44)
                .backgroundColor('#111C2E')
                .fontColor('#CBD5E1')
                .onClick(() => {
                  this.screen = 'tips';
                })
            }
            .width('100%')

            if (this.meta.clearedEndings.length > 0) {
              Text(`已解锁 ${this.meta.clearedEndings.length} 个结局 · 通关后可开启二周目隐藏选项`)
                .fontSize(12)
                .fontColor('#7DD3FC')
                .width('100%')
                .textAlign(TextAlign.Center)
                .margin({ top: 14 })
            }
          }
          .width('100%')
          .padding({ left: 26, right: 26, bottom: 42 })
          .alignItems(HorizontalAlign.Start)
        }
        .width('100%')
        .height('100%')
      } else if (this.screen === 'endings') {
        this.endingsView()
      } else {
        this.tipsView()
      }

      SavePanel({
        visible: $showLoad,
        mode: 'load',
        saves: this.saves,
        onSelect: (slotId: string) => {
          this.loadSlot(slotId);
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
