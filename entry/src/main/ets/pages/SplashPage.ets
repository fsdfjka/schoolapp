import router from '@ohos.router';

@Entry
@Component
struct SplashPage {
  @State progress: number = 0;

  aboutToAppear() {
    setTimeout(() => {
      router.pushUrl({
        url: 'pages/GuidePage'
      });
    }, 3000);

    setInterval(() => {
      this.progress += 3.33;
      if (this.progress >= 100) {
        this.progress = 100;
      }
    }, 100);
  }

  build() {
    Stack() {
      Column()
        .width('100%')
        .height('100%')
        .backgroundColor('#1677FF')

      Column()
        .width('100%')
        .height('100%')
        .backgroundColor('#4096FF')

      Column() {
        Blank()

        Column({ space: 20 }) {
          Image($r('app.media.startIcon'))
            .width(120)
            .height(120)
            .objectFit(ImageFit.Contain)

          Text('高校校园助手')
            .fontSize(36)
            .fontWeight(700)
            .fontColor('#FFFFFF')

          Text('HarmonyOS NEXT 版')
            .fontSize(24)
            .fontWeight(400)
            .fontColor('#FFFFFF')
        }
        .alignItems(HorizontalAlign.Center)

        Blank()

        Column({ space: 12 }) {
          Progress({
            value: this.progress,
            total: 100,
            type: ProgressType.Ring
          })
            .width(40)
            .height(40)
            .color('#FFFFFF')
            .backgroundColor('rgba(255,255,255,0.3)')

          Text('开发团队')
            .fontSize(22)
            .fontColor('#FFFFFF')
        }
        .alignItems(HorizontalAlign.Center)
        .margin({ bottom: 30 })
      }
      .width('100%')
      .height('100%')
    }
    .width('100%')
    .height('100%')
    .onClick(() => {
      router.pushUrl({
        url: 'pages/GuidePage'
      });
    })
  }
}