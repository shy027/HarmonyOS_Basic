@Component
@Preview
export struct Card {
  @Prop Username: string = 'shy'
  @Prop Useravatar: string = 'https://class-practice.oss-cn-nanjing.aliyuncs.com/20250427/123_61042.jpg'
  @Prop Userage: number = 20
  build() {
    Column({space: 10}){
        Image(this.Useravatar)
          .width(200)
          .borderRadius(10)
      Text('用户名:' + this.Username)
        .fontSize(20)
      Text('年龄:' + this.Userage)
        .fontSize(20)
    }

  }
}