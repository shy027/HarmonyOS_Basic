import { UserInfo } from "../model/UserInfo"
import { pasteboard } from '@kit.BasicServicesKit';
import { promptAction } from '@kit.ArkUI';

@Component
export struct UserProfile {
  @Prop userInfo: UserInfo;

  /** 复制并提示（兼容 API 9+） */
  private copyToClipboard(text: string): void {
    // 1. 创建 PasteData（官方推荐接口）
    const data: pasteboard.PasteData = pasteboard.createData(
      pasteboard.MIMETYPE_TEXT_PLAIN,
      text
    );
    // 2. 写入系统剪贴板
    pasteboard.getSystemPasteboard().setData(data);
    promptAction.showToast({ message: '已复制', duration: 800 });
  }

  build() {
    Row() {
      Image(this.userInfo.avatar)
        .width(60)
        .height(60)
        .borderRadius(30)
        .margin({ right: 12 })

      Column({ space: 4 }) {
        Text(`姓名：${this.userInfo.name}`)
          .fontSize(18)
          .onClick(() => this.copyToClipboard(this.userInfo.name))
        Text(`年龄：${this.userInfo.age}`)
          .fontSize(16)
          .fontColor('#666')
        if (this.userInfo.email) {
          Text(`邮箱：${this.userInfo.email}`)
            .fontSize(14)
            .fontColor('#888')
            .maxLines(2)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
            .onClick(() => this.copyToClipboard(`${this.userInfo.email}`))
        }
      }
      .layoutWeight(1)
      .alignItems(HorizontalAlign.Start)

      Button(this.userInfo.active ? '禁用' : '启用')
        .width(68)
        .height(32)
        .fontSize(14)
        .backgroundColor(this.userInfo.active ? '#f44336' : '#2196f3')
        .onClick(() => {
          this.userInfo.active = !this.userInfo.active;
        })
    }
    .width('100%')
    .padding(12)
    .backgroundColor('#ff84d5f6')
    .borderRadius(8)
    .shadow({ radius: 4, color: '#20000000' })
  }
}