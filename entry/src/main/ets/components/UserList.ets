import { UserInfo } from "../model/UserInfo";
import { UserProfile } from "./UserProfile";

@Component
export struct UserList{
  @Prop userInfo: UserInfo[] = [
    {
    id: 0, name: '默认', age: 18, avatar: $r('app.media.makoto'), active: true
    }
  ]

  build() {
    Column({ space: 12 }) {
      Text('好友列表')
        .fontSize(22)
        .fontWeight(FontWeight.Medium)
        .padding(12)

      List({ space: 10 }) {
        ForEach(this.userInfo, (item: UserInfo) => {
          ListItem() {
            UserProfile({ userInfo: item })
          }
        })
      }
      .layoutWeight(1)
      .width('100%')
    }
    .padding(12)
  }
}