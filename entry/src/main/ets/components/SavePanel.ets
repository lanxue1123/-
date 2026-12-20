import { SaveData } from '../model/StoryTypes';

@Component
export struct SavePanel {
  @Link visible: boolean;
  @Prop mode: string = 'save';
  @Prop saves: SaveData[] = [];
  onSelect: (slotId: string) => void = () => {};
  onDelete: (slotId: string) => void = () => {};

  private slotIds: string[] = ['auto', '1', '2', '3'];

  private slotName(id: string): string {
    if (id === 'auto') {
      return '自动存档';
    }
    return `手动存档 ${id}`;
  }

  private findSave(id: string): SaveData | null {
    for (let i = 0; i < this.saves.length; i++) {
      if (this.saves[i].slotId === id) {
        return this.saves[i];
      }
    }
    return null;
  }

  private hasSave(id: string): boolean {
    return this.findSave(id) !== null;
  }

  private saveSubtitle(id: string): string {
    const data: SaveData | null = this.findSave(id);
    if (data === null) {
      return '暂无存档';
    }
    return `${data.chapter} · ${data.title}`;
  }

  private saveDetail(id: string): string {
    const data: SaveData | null = this.findSave(id);
    if (data === null) {
      return '';
    }
    const date: Date = new Date(data.savedAt);
    const month: string = (date.getMonth() + 1).toString().padStart(2, '0');
    const day: string = date.getDate().toString().padStart(2, '0');
    const hour: string = date.getHours().toString().padStart(2, '0');
    const minute: string = date.getMinutes().toString().padStart(2, '0');
    return `${month}-${day} ${hour}:${minute} · 第${data.state.loop}周目`;
  }

  build() {
    if (this.visible) {
      Stack({ alignContent: Alignment.Bottom }) {
        Column()
          .width('100%')
          .height('100%')
          .backgroundColor('rgba(0,0,0,0.58)')
          .onClick(() => {
            this.visible = false;
          })

        Column() {
          Row() {
            Text(this.mode === 'save' ? '保存进度' : '载入进度')
              .fontSize(22)
              .fontWeight(FontWeight.Bold)
              .fontColor('#F8FAFC')
              .layoutWeight(1)
            Text('关闭')
              .fontSize(15)
              .fontColor('#94A3B8')
              .onClick(() => {
                this.visible = false;
              })
          }
          .width('100%')
          .margin({ bottom: 14 })

          Scroll() {
            Column({ space: 10 }) {
              ForEach(this.slotIds, (id: string) => {
                Column() {
                  Row() {
                    Column() {
                      Text(this.slotName(id))
                        .fontSize(16)
                        .fontWeight(FontWeight.Medium)
                        .fontColor('#E2E8F0')
                      Text(this.saveSubtitle(id))
                        .fontSize(13)
                        .fontColor('#CBD5E1')
                        .maxLines(1)
                        .textOverflow({ overflow: TextOverflow.Ellipsis })
                        .margin({ top: 5 })
                      if (this.hasSave(id)) {
                        Text(this.saveDetail(id))
                          .fontSize(12)
                          .fontColor('#64748B')
                          .margin({ top: 4 })
                      }
                    }
                    .alignItems(HorizontalAlign.Start)
                    .layoutWeight(1)

                    if (this.hasSave(id) && this.mode === 'load') {
                      Button('载入')
                        .height(36)
                        .fontSize(14)
                        .backgroundColor('#F5B94E')
                        .fontColor('#111827')
                        .onClick(() => {
                          this.onSelect(id);
                        })
                    }
                    if (this.mode === 'save' && id !== 'auto') {
                      Button(this.hasSave(id) ? '覆盖' : '保存')
                        .height(36)
                        .fontSize(14)
                        .backgroundColor('#F5B94E')
                        .fontColor('#111827')
                        .onClick(() => {
                          this.onSelect(id);
                        })
                    }
                    if (this.hasSave(id) && id !== 'auto') {
                      Button('删除')
                        .height(36)
                        .fontSize(14)
                        .backgroundColor('#334155')
                        .fontColor('#FCA5A5')
                        .margin({ left: 8 })
                        .onClick(() => {
                          this.onDelete(id);
                        })
                    }
                  }
                  .width('100%')
                }
                .width('100%')
                .padding(14)
                .borderRadius(14)
                .backgroundColor('#111C2E')
              }, (id: string) => id)

              if (this.mode === 'save') {
                Text('自动存档会在每次选择后更新；手动存档可保留不同分支。')
                  .fontSize(12)
                  .fontColor('#64748B')
                  .width('100%')
                  .margin({ top: 4 })
              }
            }
            .width('100%')
          }
          .layoutWeight(1)
        }
        .width('100%')
        .height('68%')
        .padding(18)
        .borderRadius({ topLeft: 24, topRight: 24 })
        .backgroundColor('#0B1220')
      }
      .width('100%')
      .height('100%')
    }
  }
}
