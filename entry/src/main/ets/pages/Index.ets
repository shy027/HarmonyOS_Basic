import {MyButton} from '../components/MyButton'
import {Card} from '../components/Card'
import {UserProfile} from '../components/UserProfile'
import { UserList } from '../components/UserList';
import { UserInfo } from '../model/UserInfo';
import { router } from '@kit.ArkUI';

@Entry
@Component
struct Index {
  @State users: UserInfo[] = [
    { id: 1, name: 'shy', age: 18, avatar: $r('app.media.makoto'), active: true },
    { id: 2, name: 'bc',  age: 20, avatar: $r('app.media.Yukari'), active: true, email: '123456@qq.com' },
    { id: 3, name: '啦啦啦', age: 23, avatar: $r('app.media.makoto'), active: true, email: '123456789@qq.com' }
  ];
  // @Prop isOnline: boolean = false;
  build() {
    Column(){
      // Text(this.isOnline ? "在线" : "离线")
      // Card()
      // MyButton()
      // UserProfile()
      UserList({ userInfo: this.users })
      Row({ space: 16 }) {
        Button('前往 AppRoot')
          .layoutWeight(1)
          .onClick(() => router.pushUrl({ url: 'pages/AppRoot' }))

        Button('前往设置')
          .layoutWeight(1)
          .onClick(() => router.pushUrl({ url: 'pages/SettingsPage' }))

        Button('前往DataWatch')
          .layoutWeight(1)
          .onClick(() => router.pushUrl({ url: 'pages/DataWatch' }))
      }
      .width('100%')
      .padding({ bottom: 12 })
    }
    .padding(12)
  }
}