@Component
@Preview
export struct MyButton {
  @Prop ButtonName: string = '提交'
  @Prop ButtonColor: string = '#26A4D1'

  build() {
    Row({space: 10}) {
      Button(this.ButtonName)
        .type(ButtonType.Normal)
        .backgroundColor(this.ButtonColor)
    }
  }
}