import router from '@ohos.router';

class NoticeItem {
  title: string = '';
  time: string = '';
  content: string = '';
}

class CourseItem {
  name: string = '';
  time: string = '';
  location: string = '';
  isCurrent: boolean = false;
}

class QuickEntry {
  icon: string = '';
  name: string = '';
}

interface PageParams {
  selectedTab?: number;
}

@Entry
@Component
struct Index {
  @State currentTab: number = 0;
  @State notifications: NoticeItem[] = [
    { title: '关于举办2024年春季运动会的通知', time: '04-23', content: '为丰富校园文化生活，提高学生身体素质...' },
    { title: '图书馆开放时间调整公告', time: '04-22', content: '为配合学校节能改造，图书馆开放时间调整为...' },
    { title: '关于开展消防安全演练的通知', time: '04-21', content: '为增强师生消防安全意识，提升应急处置能力...' }
  ];
  @State courses: CourseItem[] = [
    { name: '数据结构与算法', time: '08:00-09:40', location: '教学楼A301', isCurrent: true },
    { name: '操作系统原理', time: '10:00-11:40', location: '教学楼B205', isCurrent: false },
    { name: '计算机网络', time: '14:00-15:40', location: '实验楼C412', isCurrent: false }
  ];
  @State hasCourse: boolean = true;
  @State weatherTemp: string = '25';
  @State weatherStatus: string = '晴 微风';
  @State weatherLocation: string = '北京市海淀区';

  private quickEntries: QuickEntry[] = [
    { icon: 'notice', name: '校园公告' },
    { icon: 'schedule', name: '课程表' },
    { icon: 'score', name: '成绩查询' },
    { icon: 'lost', name: '失物招领' },
    { icon: 'map', name: '校园地图' },
    { icon: 'library', name: '图书馆' },
    { icon: 'food', name: '校园美食' },
    { icon: 'music', name: '音乐播放' },
    { icon: 'todo', name: '待办提醒' },
    { icon: 'more', name: '更多功能' }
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

      Scroll() {
        Column({ space: 16 }) {
          this.searchBar()

          this.quickEntry()

          this.noticeCard()

          this.courseCard()

          this.weatherCard()
        }
        .width('100%')
        .padding({ bottom: 70 })
      }
      .width('100%')
      .layoutWeight(1)
      .scrollable(ScrollDirection.Vertical)

      this.tabBar()
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F7FA')
  }

  @Builder
  navBar() {
    Row() {
      Blank()

      Text('校园助手')
        .fontSize(30)
        .fontWeight(600)
        .fontColor('#1677FF')

      Blank()

      Stack() {
        Image($r('app.media.startIcon'))
          .width(24)
          .height(24)
          .fillColor('#1677FF')

        Column()
          .width(8)
          .height(8)
          .borderRadius(4)
          .backgroundColor('#FF7A00')
          .position({ x: 16, y: 0 })
      }
      .width(24)
      .height(24)
      .onClick(() => {
        router.pushUrl({ url: 'pages/NoticePage' });
      })
    }
    .width('95%')
    .height(50)
    .margin({ top: 40 })
  }

  @Builder
  searchBar() {
    Row({ space: 12 }) {
      Image($r('app.media.startIcon'))
        .width(24)
        .height(24)
        .fillColor('#1677FF')

      Text('搜索校园信息 / 课程 / 美食')
        .fontSize(24)
        .fontColor('#86909C')

      Blank()

      Image($r('app.media.startIcon'))
        .width(24)
        .height(24)
        .fillColor('#1677FF')
    }
    .width('95%')
    .height(48)
    .backgroundColor('#FFFFFF')
    .borderRadius(24)
    .padding({ left: 16, right: 16 })
    .onClick(() => {
    })
  }

  @Builder
  quickEntry() {
    Column({ space: 16 }) {
      Row() {
        ForEach(this.quickEntries.slice(0, 4), (item: QuickEntry) => {
          this.entryItem(item)
        })
      }
      .width('95%')
      .alignSelf(ItemAlign.Center)
      .alignItems(VerticalAlign.Top)

      Row() {
        ForEach(this.quickEntries.slice(4, 8), (item: QuickEntry) => {
          this.entryItem(item)
        })
      }
      .width('95%')
      .alignSelf(ItemAlign.Center)
      .alignItems(VerticalAlign.Top)
    }
    .width('100%')
  }

  @Builder
  entryItem(item: QuickEntry) {
    Column({ space: 8 }) {
      Image($r('app.media.startIcon'))
        .width(32)
        .height(32)
        .fillColor('#1677FF')

      Text(item.name)
        .fontSize(20)
        .fontColor('#333333')
        .textAlign(TextAlign.Center)
        .width('100%')
    }
    .layoutWeight(1)
    .alignItems(HorizontalAlign.Center)
    .onClick(() => {
    })
  }

  @Builder
  noticeCard() {
    Column({ space: 12 }) {
      Row() {
        Text('校园公告')
          .fontSize(28)
          .fontWeight(600)
          .fontColor('#1677FF')

        Blank()

        Text('更多')
          .fontSize(24)
          .fontColor('#1677FF')
          .onClick(() => {
          })
      }
      .width('100%')

      ForEach(this.notifications, (item: NoticeItem) => {
        Column({ space: 8 }) {
          Text(item.title)
            .fontSize(26)
            .fontColor('#333333')
            .maxLines(1)
            .textOverflow({ overflow: TextOverflow.Ellipsis })

          Text(item.time)
            .fontSize(22)
            .fontColor('#86909C')

          Text(item.content)
            .fontSize(24)
            .fontColor('#86909C')
            .maxLines(1)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
        }
        .width('100%')
        .alignItems(HorizontalAlign.Start)
      })
    }
    .width('95%')
    .padding(16)
    .backgroundColor('#FFFFFF')
    .borderRadius(12)
  }

  @Builder
  courseCard() {
    Column({ space: 12 }) {
      Text('今日课程')
        .fontSize(28)
        .fontWeight(600)
        .fontColor('#1677FF')
        .width('100%')

      if (this.hasCourse) {
        ForEach(this.courses, (course: CourseItem) => {
          Row({ space: 12 }) {
            if (course.isCurrent) {
              Column()
                .width(4)
                .height(40)
                .backgroundColor('#FF7A00')
            }

            Column({ space: 4 }) {
              Text(course.name)
                .fontSize(26)
                .fontColor(course.isCurrent ? '#FF7A00' : '#333333')
                .fontWeight(course.isCurrent ? FontWeight.Bold : FontWeight.Normal)

              Text(course.time + ' | ' + course.location)
                .fontSize(22)
                .fontColor('#86909C')
            }
            .alignItems(HorizontalAlign.Start)
            .layoutWeight(1)
          }
          .width('100%')
          .alignItems(VerticalAlign.Center)
        })
      } else {
        Text('今日无课程，好好休息吧～')
          .fontSize(26)
          .fontColor('#86909C')
          .width('100%')
          .textAlign(TextAlign.Center)
      }
    }
    .width('95%')
    .padding(16)
    .backgroundColor('#FFFFFF')
    .borderRadius(12)
  }

  @Builder
  weatherCard() {
    Row() {
      Image($r('app.media.startIcon'))
        .width(48)
        .height(48)
        .fillColor('#FFD700')

      Column({ space: 4 }) {
        Text(this.weatherTemp + '℃')
          .fontSize(32)
          .fontColor('#333333')

        Text(this.weatherStatus)
          .fontSize(26)
          .fontColor('#86909C')
      }
      .alignItems(HorizontalAlign.Start)

      Blank()

      Column({ space: 4 }) {
        Text(this.weatherLocation)
          .fontSize(24)
          .fontColor('#86909C')

        Text('点击查看详情')
          .fontSize(22)
          .fontColor('#1677FF')
      }
      .alignItems(HorizontalAlign.End)
    }
    .width('95%')
    .padding(16)
    .backgroundColor('#FFFFFF')
    .borderRadius(12)
    .onClick(() => {
    })
  }

  @Builder
  tabBar() {
    Row() {
      this.tabItem('首页', 'home', 0)
      this.tabItem('校园信息', 'notice', 1)
      this.tabItem('学习助手', 'study', 2)
      this.tabItem('生活服务', 'life', 3)
      this.tabItem('我的', 'mine', 4)
    }
    .width('100%')
    .height(56)
    .backgroundColor('#FFFFFF')
    .position({ bottom: 0 })
  }

  @Builder
  tabItem(name: string, icon: string, index: number) {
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
    if (index === 1) {
      router.pushUrl({ url: 'pages/CampusInfoPage', params: { selectedTab: index } });
    } else if (index === 2) {
      router.pushUrl({ url: 'pages/StudyPage', params: { selectedTab: index } });
    } else if (index === 3) {
      router.pushUrl({ url: 'pages/LifePage', params: { selectedTab: index } });
    } else if (index === 4) {
      router.pushUrl({ url: 'pages/MinePage', params: { selectedTab: index } });
    }
    })
  }
}