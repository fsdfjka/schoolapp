import router from '@ohos.router';

class InfoItem {
  title: string = '';
  time: string = '';
  source: string = '';
  content: string = '';
  hasImage: boolean = false;
}

class Building {
  name: string = '';
}

interface PageParams {
  selectedTab?: number;
}

@Entry
@Component
struct CampusInfoPage {
  @State currentTab: number = 0;
  @State currentCategory: number = 0;
  @State isMapMode: boolean = false;
  @State searchText: string = '';

  private categories: string[] = ['校园公告', '校园资讯', '社团活动', '学术讲座', '校园地图'];
  private noticeList: InfoItem[] = [
    { title: '关于举办2024年春季运动会的通知', time: '04-23 10:00', source: '学生处', content: '为丰富校园文化生活，提高学生身体素质，定于5月举办春季运动会...', hasImage: false },
    { title: '图书馆开放时间调整公告', time: '04-22 15:30', source: '图书馆', content: '为配合学校节能改造，图书馆开放时间调整为早8点至晚10点...', hasImage: false },
    { title: '关于开展消防安全演练的通知', time: '04-21 09:00', source: '保卫处', content: '为增强师生消防安全意识，提升应急处置能力，将开展消防演练...', hasImage: false },
    { title: '五四青年节放假通知', time: '04-20 14:00', source: '教务处', content: '根据国家规定，五四青年节放假半天，请同学们做好安排...', hasImage: false },
    { title: '校园网络维护公告', time: '04-19 16:00', source: '信息中心', content: '本周六凌晨进行网络设备维护，届时部分区域网络将受影响...', hasImage: false }
  ];
  private newsList: InfoItem[] = [
    { title: '我校获批国家级一流本科专业建设点', time: '04-23 08:00', source: '宣传部', content: '近日教育部公布2023年度一流本科专业建设点名单...', hasImage: false },
    { title: '校友企业向母校捐赠', time: '04-22 11:00', source: '校友会', content: '知名校友企业向母校捐赠1000万元支持学校教育发展...', hasImage: false },
    { title: '学生科研团队获全国大奖', time: '04-21 10:00', source: '科研处', content: '我校学生科研团队在全国大学生电子设计竞赛中荣获一等奖...', hasImage: false }
  ];
  private buildings: Building[] = [
    { name: '教学楼' },
    { name: '图书馆' },
    { name: '食堂' },
    { name: '宿舍' },
    { name: '体育馆' },
    { name: '实验楼' }
  ];

  aboutToAppear() {
    const params = router.getParams() as PageParams;
    if (params && params.selectedTab !== undefined) {
      this.currentTab = params.selectedTab;
    }
  }

  build() {
    Column() {
      this.navBar()

      this.categoryTabs()

      if (this.isMapMode) {
        this.mapContent()
      } else {
        this.listContent()
      }

      this.tabBar()
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F7FA')
  }

  @Builder
  navBar() {
    Row() {
      Image($r('app.media.startIcon'))
        .width(24)
        .height(24)
        .fillColor('#1677FF')
        .onClick(() => {
          router.back();
        })

      Blank()

      Text('校园信息')
        .fontSize(24)
        .fontWeight(600)
        .fontColor('#333333')

      Blank()

      Blank()
        .width(24)
    }
    .width('100%')
    .height(50)
    .padding({ left: 16, right: 16 })
    .backgroundColor('#FFFFFF')
  }

  @Builder
  categoryTabs() {
    Scroll() {
      Row({ space: 12 }) {
        ForEach(this.categories, (category: string, index: number) => {
          Text(category)
            .fontSize(20)
            .fontColor(this.currentCategory === index ? '#FFFFFF' : '#333333')
            .padding({ left: 14, right: 14 })
            .height(32)
            .backgroundColor(this.currentCategory === index ? '#1677FF' : '#E0E0E0')
            .borderRadius(16)
            .onClick(() => {
              this.currentCategory = index;
              if (category === '校园地图') {
                this.isMapMode = true;
              } else {
                this.isMapMode = false;
              }
            })
        })
      }
      .padding({ left: 16, right: 16 })
    }
    .width('100%')
    .height(56)
    .scrollable(ScrollDirection.Horizontal)
    .backgroundColor('#FFFFFF')
  }

  @Builder
  listContent() {
    List() {
      ForEach(this.currentCategory === 0 ? this.noticeList : this.newsList, (item: InfoItem) => {
        ListItem() {
          Row({ space: 12 }) {
            if (item.hasImage) {
              Image($r('app.media.startIcon'))
                .width(80)
                .height(80)
                .borderRadius(8)
                .objectFit(ImageFit.Cover)
            } else {
              Column()
                .width(80)
                .height(80)
                .borderRadius(8)
                .backgroundColor('#E0E0E0')
                .justifyContent(FlexAlign.Center)
            }

            Column({ space: 8 }) {
              Text(item.title)
                .fontSize(26)
                .fontColor('#333333')
                .maxLines(1)
                .textOverflow({ overflow: TextOverflow.Ellipsis })

              Text(item.time + ' · ' + item.source)
                .fontSize(22)
                .fontColor('#86909C')

              Text(item.content)
                .fontSize(24)
                .fontColor('#86909C')
                .maxLines(2)
                .textOverflow({ overflow: TextOverflow.Ellipsis })
            }
            .alignItems(HorizontalAlign.Start)
            .layoutWeight(1)
          }
          .width('100%')
          .padding(16)
          .backgroundColor('#FFFFFF')
          .borderRadius(12)
        }
        .margin({ left: 12, right: 12, top: 6 })
      })
    }
    .width('100%')
    .layoutWeight(1)
  }

  @Builder
  mapContent() {
    Column({ space: 16 }) {
      Column() {
        Image($r('app.media.startIcon'))
          .width(100)
          .height(100)
          .fillColor('#1677FF')

        Text('校园平面地图')
          .fontSize(24)
          .fontColor('#86909C')
      }
      .width('100%')
      .height(200)
      .backgroundColor('#FFFFFF')
      .borderRadius(8)
      .justifyContent(FlexAlign.Center)
      .alignItems(HorizontalAlign.Center)

      Row({ space: 12 }) {
        Image($r('app.media.startIcon'))
          .width(24)
          .height(24)
          .fillColor('#1677FF')

        Text('搜索校园建筑')
          .fontSize(24)
          .fontColor('#86909C')
      }
      .width('95%')
      .height(48)
      .backgroundColor('#FFFFFF')
      .borderRadius(24)
      .padding({ left: 16, right: 16 })

      Scroll() {
        Row({ space: 12 }) {
          ForEach(this.buildings, (building: Building) => {
            Text(building.name)
              .fontSize(24)
              .fontColor('#1677FF')
              .padding({ left: 16, right: 16 })
              .height(36)
              .backgroundColor('#E6F0FF')
              .borderRadius(18)
              .onClick(() => {
              })
          })
        }
        .padding({ left: 16, right: 16 })
      }
      .width('100%')
      .height(56)
      .scrollable(ScrollDirection.Horizontal)
    }
    .width('100%')
    .layoutWeight(1)
    .padding({ top: 12 })
  }

  @Builder
  tabBar() {
    Row() {
      this.tabItem('首页', 0)
      this.tabItem('校园信息', 1)
      this.tabItem('学习助手', 2)
      this.tabItem('生活服务', 3)
      this.tabItem('我的', 4)
    }
    .width('100%')
    .height(56)
    .backgroundColor('#FFFFFF')
    .position({ bottom: 0 })
  }

  @Builder
  tabItem(name: string, index: number) {
    Column({ space: 4 }) {
      Image($r('app.media.startIcon'))
        .width(28)
        .height(28)
        .fillColor(this.currentTab === index ? '#1677FF' : '#86909C')

      Text(name)
        .fontSize(18)
        .fontColor(this.currentTab === index ? '#1677FF' : '#86909C')
    }
    .width('20%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
    .onClick(() => {
      this.currentTab = index;
      if (index === 0) {
        router.back();
      } else       if (index === 2) {
        router.pushUrl({ url: 'pages/StudyPage', params: { selectedTab: index } });
      } else if (index === 3) {
        router.pushUrl({ url: 'pages/LifePage', params: { selectedTab: index } });
      } else if (index === 4) {
        router.pushUrl({ url: 'pages/MinePage', params: { selectedTab: index } });
      }
    })
  }
}