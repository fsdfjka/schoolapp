import router from '@ohos.router';

@Entry
@Component
struct GuidePage {
  @State currentIndex: number = 0;
  private swiperController: SwiperController = new SwiperController();

  private titles: string[] = ['校园信息，实时掌握', '学习助手，高效备考', '生活服务，贴心相伴'];
  private descriptions: string[] = [
    '校园公告、资讯、地图，一手了解校园动态',
    '课程表、成绩查询、图书馆检索，助力学业提升',
    '失物招领、校园美食、音乐播放，丰富校园生活'
  ];

  build() {
    Column() {
      Swiper(this.swiperController) {
        ForEach([0, 1, 2], (index: number) => {
          this.buildPage(index)
        })
      }
      .index(this.currentIndex)
      .indicator(false)
      .loop(false)
      .onChange((index: number) => {
        this.currentIndex = index;
      })

      Column({ space: 20 }) {
        Button('开始体验')
          .width('80%')
          .height(48)
          .fontSize(26)
          .fontColor('#FFFFFF')
          .backgroundColor('#1677FF')
          .borderRadius(8)
          .onClick(() => {
            router.pushUrl({ url: 'pages/LoginPage' });
          })

        Row({ space: 12 }) {
          ForEach([0, 1, 2], (index: number) => {
            Column()
              .width(10)
              .height(10)
              .borderRadius(5)
              .backgroundColor(this.currentIndex === index ? '#1677FF' : '#FFFFFF')
              .borderWidth(1)
              .borderColor('#E0E0E0')
              .onClick(() => {
                this.currentIndex = index;
              })
          })
        }
      }
      .margin({ bottom: 40 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F7FA')
  }

  @Builder
  buildPage(index: number) {
    Column() {
      Column() {
        this.buildGuideImage(index)
      }
      .width('100%')
      .height('60%')
      .justifyContent(FlexAlign.Center)

      Column({ space: 16 }) {
        Text(this.titles[index])
          .fontSize(32)
          .fontWeight(700)
          .fontColor('#1677FF')
          .textAlign(TextAlign.Center)

        Text(this.descriptions[index])
          .fontSize(26)
          .fontColor('#333333')
          .textAlign(TextAlign.Center)
          .lineHeight(39)
      }
      .width('100%')
      .height('40%')
      .padding({ left: 40, right: 40 })
      .justifyContent(FlexAlign.Center)
    }
    .width('100%')
    .height('100%')
  }

  @Builder
  buildGuideImage(index: number) {
    Column() {
      if (index === 0) {
        Row({ space: 10 }) {
          Column()
            .width(60)
            .height(80)
            .backgroundColor('#1677FF')
            .borderRadius(4)
          Column()
            .width(20)
            .height(20)
            .backgroundColor('#4096FF')
            .borderRadius(10)
        }
      } else if (index === 1) {
        Column({ space: 8 }) {
          Row({ space: 5 }) {
            ForEach([0, 1, 2], () => {
              Column()
                .width(30)
                .height(40)
                .backgroundColor('#1677FF')
                .borderRadius(2)
            })
          }
          Row({ space: 5 }) {
            ForEach([0, 1, 2], () => {
              Column()
                .width(30)
                .height(40)
                .backgroundColor('#4096FF')
                .borderRadius(2)
            })
          }
        }
      } else {
        Row({ space: 15 }) {
          Column()
            .width(50)
            .height(50)
            .backgroundColor('#FF6B6B')
            .borderRadius(25)
          Image($r('app.media.startIcon'))
            .width(40)
            .height(40)
            .objectFit(ImageFit.Contain)
        }
      }
    }
  }
}