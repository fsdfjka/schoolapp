import router from '@ohos.router';

class CourseItem {
  name: string = '';
  teacher: string = '';
  time: string = '';
  location: string = '';
  color: string = '';
  credit: number = 0;
  periodStart: number = 1;
  periodCount: number = 2;
}

class PeriodInfo {
  num: string = '';
  time: string = '';
}

class GradeItem {
  name: string = '';
  score: string = '';
  gpa: number = 0;
  examTime: string = '';
}

class BookItem {
  title: string = '';
  author: string = '';
  publisher: string = '';
  location: string = '';
  remaining: number = 0;
  isFavorited: boolean = false;
  coverColor: string = '#E0E0E0';
}

class MaterialFolder {
  name: string = '';
  icon: string = 'folder';
  count: number = 0;
}

interface PageParams {
  selectedTab?: number;
}

@Entry
@Component
struct StudyPage {
  @State currentTab: number = 2;
  @State currentCategory: number = 0;
  @State currentWeek: number = 11;
  @State selectedDay: number = 0;
  @State searchText: string = '';
  @State sortByGpa: boolean = false;
  @State isRefreshing: boolean = false;

  private dateLabels: string[] = ['周一\n5/11', '周二\n5/12', '周三\n5/13', '周四\n5/14', '周五\n5/15', '周六\n5/16', '周日\n5/17'];

  private categories: string[] = ['课程表', '成绩查询', '图书馆检索', '学习资料'];

  private weekDays: string[] = ['周一', '周二', '周三', '周四', '周五', '周六', '周日'];

  private periods: PeriodInfo[] = [
    { num: '1', time: '08:30' },
    { num: '2', time: '09:25' },
    { num: '3', time: '10:20' },
    { num: '4', time: '11:15' },
    { num: '5', time: '14:00' },
    { num: '6', time: '14:55' },
    { num: '7', time: '15:50' },
    { num: '8', time: '16:45' },
    { num: '9', time: '19:00' },
    { num: '10', time: '19:55' }
  ];

  private courseColors: string[] = ['#FF8A9B', '#6BB5FF', '#B388FF', '#FF9F4A', '#66D9B7'];

  private courseList: CourseItem[][] = [
    [
      { name: '数据结构与算法', teacher: '张教授', time: '08:00-09:40', location: '教学楼A301', color: '#FF8A9B', credit: 4, periodStart: 1, periodCount: 2 },
      { name: '高等数学', teacher: '李教授', time: '14:00-15:40', location: '教学楼B102', color: '#6BB5FF', credit: 5, periodStart: 5, periodCount: 2 }
    ],
    [
      { name: '操作系统原理', teacher: '王副教授', time: '10:00-11:40', location: '教学楼B205', color: '#B388FF', credit: 3, periodStart: 3, periodCount: 2 },
      { name: '大学英语', teacher: '刘老师', time: '16:00-17:40', location: '教学楼C301', color: '#FF9F4A', credit: 2, periodStart: 7, periodCount: 2 }
    ],
    [
      { name: '计算机网络', teacher: '赵教授', time: '08:00-09:40', location: '实验楼C412', color: '#66D9B7', credit: 4, periodStart: 1, periodCount: 2 }
    ],
    [
      { name: '体育与健康', teacher: '陈老师', time: '10:00-11:40', location: '体育馆', color: '#FF8A9B', credit: 1, periodStart: 3, periodCount: 2 }
    ],
    [
      { name: '线性代数', teacher: '周教授', time: '14:00-15:40', location: '教学楼A102', color: '#6BB5FF', credit: 3, periodStart: 5, periodCount: 2 }
    ],
    [],
    []
  ];

  private grades: GradeItem[] = [
    { name: '数据结构与算法', score: '92', gpa: 4.0, examTime: '2024-01-08' },
    { name: '高等数学', score: '88', gpa: 3.7, examTime: '2024-01-05' },
    { name: '操作系统原理', score: '85', gpa: 3.5, examTime: '2024-01-10' },
    { name: '计算机网络', score: '90', gpa: 4.0, examTime: '2024-01-12' },
    { name: '大学英语', score: '78', gpa: 3.0, examTime: '2024-01-06' }
  ];

  private books: BookItem[] = [
    { title: '数据结构与算法分析', author: 'Mark Allen Weiss', publisher: '机械工业出版社', location: 'A区3层B架', remaining: 3, isFavorited: true, coverColor: '#1677FF' },
    { title: '计算机网络自顶向下方法', author: 'James Kurose', publisher: '人民邮电出版社', location: 'A区3层C架', remaining: 5, isFavorited: false, coverColor: '#52C41A' },
    { title: '操作系统概念', author: 'Abraham Silberschatz', publisher: '高等教育出版社', location: 'B区2层A架', remaining: 2, isFavorited: false, coverColor: '#FF7A00' },
    { title: '高等数学第七版', author: '同济大学数学系', publisher: '高等教育出版社', location: 'A区1层A架', remaining: 8, isFavorited: true, coverColor: '#FF4D4F' }
  ];

  private folders: MaterialFolder[] = [
    { name: '高数课件', icon: 'folder', count: 12 },
    { name: '计算机真题', icon: 'folder', count: 8 },
    { name: '英语资料', icon: 'folder', count: 15 },
    { name: '专业课笔记', icon: 'folder', count: 6 },
    { name: '线性代数', icon: 'folder', count: 10 },
    { name: '期末复习', icon: 'folder', count: 20 }
  ];

  private getSortedGrades(): GradeItem[] {
    let sorted = [...this.grades];
    if (this.sortByGpa) {
      sorted.sort((a, b) => b.gpa - a.gpa);
    }
    return sorted;
  }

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

      if (this.currentCategory === 0) {
        this.courseContent()
      } else if (this.currentCategory === 1) {
        this.gradeContent()
      } else if (this.currentCategory === 2) {
        this.libraryContent()
      } else {
        this.materialContent()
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

      Text('学习助手')
        .fontSize(30)
        .fontWeight(600)
        .fontColor('#1677FF')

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
    Row() {
      ForEach(this.categories, (category: string, index: number) => {
        Column({ space: 4 }) {
        Text(category)
          .fontSize(18)
          .fontColor(this.currentCategory === index ? '#1677FF' : '#86909C')

          if (this.currentCategory === index) {
            Row()
              .width(40)
              .height(2)
              .backgroundColor('#1677FF')
              .borderRadius(1)
          } else {
            Row()
              .width(40)
              .height(2)
          }
        }
        .width('25%')
        .justifyContent(FlexAlign.Center)
        .onClick(() => {
          animateTo({ duration: 200 }, () => {
            this.currentCategory = index;
          })
        })
      })
    }
    .width('100%')
    .height(50)
    .backgroundColor('#FFFFFF')
  }

  @Builder
  courseContent() {
    Column() {
      // ── Top bar ──
      Row() {
        Column({ space: 2 }) {
          Text('第' + this.currentWeek + '周 周一')
            .fontSize(16)
            .fontColor('#333333')
            .fontWeight(FontWeight.Medium)
          Text('2026/5/11')
            .fontSize(13)
            .fontColor('#86909C')
        }
        .alignItems(HorizontalAlign.Start)

        Blank()

        Row({ space: 6 }) {
          Image($r('app.media.startIcon'))
            .width(22).height(22).fillColor('#86909C')
          Image($r('app.media.startIcon'))
            .width(22).height(22).fillColor('#86909C')
          Image($r('app.media.startIcon'))
            .width(22).height(22).fillColor('#86909C')
          Image($r('app.media.startIcon'))
            .width(22).height(22).fillColor('#86909C')
          Image($r('app.media.startIcon'))
            .width(22).height(22).fillColor('#86909C')
        }
      }
      .width('92%')
      .height(48)

      // ── Date nav ──
      Row() {
        ForEach(this.dateLabels, (label: string, index: number) => {
          Column() {
            Text(label)
              .fontSize(12)
              .fontColor(this.selectedDay === index ? '#FFFFFF' : '#333333')
              .textAlign(TextAlign.Center)
              .lineHeight(18)
          }
          .width('14.285%')
          .height(48)
          .justifyContent(FlexAlign.Center)
          .alignItems(HorizontalAlign.Center)
          .backgroundColor(this.selectedDay === index ? '#333333' : '#F5F7FA')
          .borderRadius(8)
          .onClick(() => {
            this.selectedDay = index;
          })
        })
      }
      .width('92%')
      .height(48)

      // ── Schedule grid ──
      Row() {
        // Time axis
        Column() {
          Text('')
            .height(20)
          Column({ space: 0 }) {
            ForEach(this.periods, (period: PeriodInfo) => {
              Row() {
                Text(period.num)
                  .fontSize(11)
                  .fontColor('#86909C')
                Text(period.time)
                  .fontSize(11)
                  .fontColor('#86909C')
              }
              .height(56)
              .width('100%')
              .justifyContent(FlexAlign.Center)
              .alignItems(VerticalAlign.Center)
            })
          }
        }
        .width(44)

        // Day columns
        Scroll() {
          Row() {
            ForEach(this.weekDays, (day: string, dayIndex: number) => {
              Stack() {
                // Period grid lines
                Column({ space: 0 }) {
                  ForEach(this.periods, (period: PeriodInfo) => {
                    Row()
                      .width('100%')
                      .height(56)
                      .border({ width: { bottom: 1 }, color: { bottom: '#F0F0F0' } })
                  })
                }
                .width('100%')

                // Course cards
                Column() {
                  ForEach(this.courseList[dayIndex], (course: CourseItem) => {
                    Column({ space: 2 }) {
                      Text(course.name)
                        .fontSize(13)
                        .fontColor('#FFFFFF')
                        .fontWeight(FontWeight.Medium)
                        .maxLines(1)
                        .textOverflow({ overflow: TextOverflow.Ellipsis })
                        .lineHeight(18)
                      Text(course.location)
                        .fontSize(10)
                        .fontColor('rgba(255,255,255,0.85)')
                        .lineHeight(14)
                      Text(course.teacher)
                        .fontSize(10)
                        .fontColor('rgba(255,255,255,0.85)')
                        .lineHeight(14)
                    }
                    .width('92%')
                    .height(course.periodCount * 56 - 6)
                    .justifyContent(FlexAlign.Center)
                    .alignItems(HorizontalAlign.Center)
                    .backgroundColor(course.color)
                    .borderRadius(8)
                    .position({ y: (course.periodStart - 1) * 56 + 3 })
                    .margin({ left: 3 })
                  })
                }
                .width('100%')
              }
              .width('14.285%')
              .height(10 * 56)
            })
          }
          .width('100%')
        }
        .layoutWeight(1)
      }
      .width('92%')
      .layoutWeight(1)
      .backgroundColor('#FFFFFF')
      .borderRadius(12)
      .padding({ top: 4, bottom: 4 })
    }
    .width('100%')
    .layoutWeight(1)
    .backgroundColor('#F5F7FA')
  }

  @Builder
  gradeContent() {
    Column({ space: 12 }) {
      Row() {
        Column({ space: 4 }) {
          Text('学号：2024001234')
            .fontSize(24)
            .fontColor('#333333')

          Text('姓名：张三')
            .fontSize(24)
            .fontColor('#333333')
        }
        .alignItems(HorizontalAlign.Start)

        Blank()

        Button('刷新成绩')
          .fontSize(22)
          .fontColor('#1677FF')
          .backgroundColor('#E6F0FF')
          .borderRadius(20)
          .height(40)
          .onClick(() => {
            this.isRefreshing = true;
            setTimeout(() => {
              this.isRefreshing = false;
            }, 1000);
          })
      }
      .width('90%')
      .height(60)

      Row() {
        Text('成绩列表')
          .fontSize(26)
          .fontColor('#333333')
          .fontWeight(FontWeight.Medium)

        Blank()

        Row({ space: 4 }) {
          Text('按绩点排序')
            .fontSize(22)
            .fontColor(this.sortByGpa ? '#1677FF' : '#86909C')

          Text(this.sortByGpa ? '▼' : '▲')
            .fontSize(20)
            .fontColor(this.sortByGpa ? '#1677FF' : '#86909C')
        }
        .onClick(() => {
          this.sortByGpa = !this.sortByGpa;
        })
      }
      .width('90%')

      List() {
        ForEach(this.getSortedGrades(), (grade: GradeItem) => {
          ListItem() {
            Row({ space: 12 }) {
              Column({ space: 4 }) {
                Text(grade.name)
                  .fontSize(24)
                  .fontColor('#333333')

                Text('考试时间：' + grade.examTime)
                  .fontSize(20)
                  .fontColor('#86909C')
              }
              .alignItems(HorizontalAlign.Start)
              .layoutWeight(1)

              Column({ space: 4 }) {
                Text(grade.score + ' 分')
                  .fontSize(26)
                  .fontColor('#333333')
                  .fontWeight(FontWeight.Bold)

                Text('绩点 ' + grade.gpa.toFixed(1))
                  .fontSize(20)
                  .fontColor('#86909C')
              }
              .alignItems(HorizontalAlign.End)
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
    .width('100%')
    .layoutWeight(1)
    .padding({ top: 12 })
  }

  @Builder
  libraryContent() {
    Column({ space: 12 }) {
      Row({ space: 8 }) {
        Image($r('app.media.startIcon'))
          .width(24)
          .height(24)
          .fillColor('#1677FF')

        TextInput({ placeholder: '请输入图书名称 / 作者 / ISBN' })
          .fontSize(24)
          .placeholderColor('#86909C')
          .backgroundColor('#FFFFFF')
          .layoutWeight(1)
          .borderRadius(24)
          .height(40)
          .padding({ left: 12 })
          .onChange((value: string) => {
            this.searchText = value;
          })

        Button('搜索')
          .fontSize(22)
          .fontColor('#FFFFFF')
          .backgroundColor('#1677FF')
          .borderRadius(20)
          .height(40)
          .onClick(() => {
          })
      }
      .width('90%')
      .height(48)

      List() {
        ForEach(this.books, (book: BookItem) => {
          ListItem() {
            Row({ space: 12 }) {
              Column()
                .width(60)
                .height(80)
                .backgroundColor(book.coverColor)
                .borderRadius(8)
                .justifyContent(FlexAlign.Center)

              Column({ space: 6 }) {
                Text(book.title)
                  .fontSize(24)
                  .fontColor('#333333')
                  .maxLines(1)
                  .textOverflow({ overflow: TextOverflow.Ellipsis })

                Text('作者：' + book.author)
                  .fontSize(20)
                  .fontColor('#86909C')

                Text('出版社：' + book.publisher)
                  .fontSize(20)
                  .fontColor('#86909C')

                Row({ space: 8 }) {
                  Text('馆藏：' + book.location)
                    .fontSize(20)
                    .fontColor('#86909C')

                  Text('剩余 ' + book.remaining + ' 本')
                    .fontSize(20)
                    .fontColor('#52C41A')
                }
              }
              .alignItems(HorizontalAlign.Start)
              .layoutWeight(1)

              Column() {
                Text(book.isFavorited ? '❤' : '♡')
                  .fontSize(28)
                  .fontColor(book.isFavorited ? '#1677FF' : '#86909C')
              }
              .onClick(() => {
                book.isFavorited = !book.isFavorited;
              })
            }
            .width('100%')
            .padding(12)
            .backgroundColor('#FFFFFF')
            .borderRadius(12)
          }
          .margin({ left: 12, right: 12, top: 6 })
        })
      }
      .width('100%')
      .layoutWeight(1)
    }
    .width('100%')
    .layoutWeight(1)
    .padding({ top: 12 })
  }

  @Builder
  materialContent() {
    Column({ space: 12 }) {
      Text('我的资料')
        .fontSize(26)
        .fontColor('#333333')
        .fontWeight(FontWeight.Medium)
        .width('90%')

      List() {
        ForEach(this.folders, (folder: MaterialFolder) => {
          ListItem() {
            Row({ space: 12 }) {
              Image($r('app.media.startIcon'))
                .width(40)
                .height(40)
                .fillColor('#1677FF')

              Column({ space: 4 }) {
                Text(folder.name)
                  .fontSize(24)
                  .fontColor('#333333')

                Text(folder.count + ' 个文件')
                  .fontSize(20)
                  .fontColor('#86909C')
              }
              .alignItems(HorizontalAlign.Start)
              .layoutWeight(1)

              Image($r('app.media.startIcon'))
                .width(24)
                .height(24)
                .fillColor('#86909C')
            }
            .width('100%')
            .padding(16)
            .backgroundColor('#FFFFFF')
            .borderRadius(12)
            .onClick(() => {
            })
          }
          .margin({ left: 12, right: 12, top: 6 })
        })
      }
      .width('100%')
      .layoutWeight(1)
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
      router.pushUrl({ url: 'pages/Index', params: { selectedTab: index } });
    } else if (index === 1) {
      router.pushUrl({ url: 'pages/CampusInfoPage', params: { selectedTab: index } });
    } else if (index === 3) {
      router.pushUrl({ url: 'pages/LifePage', params: { selectedTab: index } });
    } else if (index === 4) {
      router.pushUrl({ url: 'pages/MinePage', params: { selectedTab: index } });
    }
    })
  }
}