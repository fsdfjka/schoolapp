import router from '@ohos.router';

@Entry
@Component
struct NoticePage {
  build() {
    Column() {
      Row() {
        Text('<')
          .fontSize(28)
          .fontColor('#1677FF')
          .onClick(() => {
            router.back();
          })

        Blank()

        Text('通知中心')
          .fontSize(30)
          .fontWeight(600)
          .fontColor('#1677FF')

        Blank()

        Text('')
          .fontSize(28)
      }
      .width('90%')
      .height(50)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F7FA')
  }
}