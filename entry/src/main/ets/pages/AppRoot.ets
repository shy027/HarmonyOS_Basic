import { UserInfo } from '../model/UserInfo'

// 根组件提供数据
@Entry
@Component
struct AppRoot {
  @Provide('userInfo') userInfo: UserInfo = { id: 1, name: 'shy', age: 18, avatar: $r('app.media.makoto'), active: true, role: 'admin' }
  @Provide('theme') currentTheme: string = 'light'

  build() {
    Column() {
      // HeaderComponent()
      ContentComponent()
      // FooterComponent()
    }
  }
}

// 中间层组件（不需要接收数据）
@Component
struct ContentComponent {
  build() {
    Column() {
      UserProfileComponent() // 这个组件需要用户信息
      ThemeControlComponent() // 这个组件需要主题信息
    }
  }
}

// 深层子组件消费数据
@Component
struct UserProfileComponent {
  @Consume('userInfo') userInfo: UserInfo

  build() {
    Row() {
      Image($r('app.media.Yukari'))
        .width(40)
        .height(40)

      Column() {
        Text(this.userInfo.name)
          .fontSize(16)
          .fontWeight(FontWeight.Bold)

        Text(this.userInfo.role)
          .fontSize(14)
          .fontColor('#666666')
      }
    }
  }
}

@Component
struct ThemeControlComponent {
  @Consume('theme') currentTheme: string

  build() {
    Button(this.currentTheme === 'light' ? '切换到深色' : '切换到浅色')
      .onClick(() => {
        // 修改主题
      })
  }
}

function FooterComponent() {
  throw new Error('Function not implemented.')
}
