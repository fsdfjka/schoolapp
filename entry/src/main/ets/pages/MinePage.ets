import router from '@ohos.router';

class TodoItem {
  id: number = 0;
  content: string = '';
  category: string = '其他';
  isCompleted: boolean = false;
  reminderTime: string = '';
}

class FavoriteItem {
  id: number = 0;
  type: string = '';
  title: string = '';
  time: string = '';
  coverColor: string = '#E8E8E8';
}

interface PageParams {
  selectedTab?: number;
}

@Entry
@Component
struct MinePage {
  @State currentTab: number = 4;
  @State currentCategory: number = 0;
  @State nickname: string = '张三';
  @State studentId: string = '2024001234';
  @State college: string = '计算机学院';
  @State major: string = '计算机科学与技术';
  @State themeMode: number = 0;
  @State fontSize: number = 1;
  @State courseReminder: boolean = true;
  @State noticeReminder: boolean = true;
  @State todoReminder: boolean = true;
  @State cacheSize: string = '12.5 MB';
  @State selectedTodos: number[] = [];
  @State isSelectMode: boolean = false;

  private mineCategories: string[] = ['个人信息', '我的收藏', '待办事项', '应用设置'];

  private favorites: FavoriteItem[] = [
    { id: 1, type: '公告', title: '关于举办2024年春季运动会的通知', time: '04-23', coverColor: '#FFE4C4' },
    { id: 2, type: '图书', title: '数据结构与算法分析', time: '04-20', coverColor: '#B8D4E8' },
    { id: 3, type: '美食', title: '学苑食堂一楼', time: '04-18', coverColor: '#98FB98' },
    { id: 4, type: '公告', title: '图书馆开放时间调整公告', time: '04-22', coverColor: '#FFE4C4' },
    { id: 5, type: '图书', title: '计算机网络自顶向下方法', time: '04-15', coverColor: '#B8D4E8' }
  ];

  private todoList: TodoItem[] = [
    { id: 1, content: '完成数据结构作业', category: '学习', isCompleted: false, reminderTime: '04-24 10:00' },
    { id: 2, content: '参加班会', category: '其他', isCompleted: true, reminderTime: '04-25 14:00' },
    { id: 3, content: '洗衣', category: '生活', isCompleted: false, reminderTime: '' },
    { id: 4, content: '复习高数', category: '学习', isCompleted: false, reminderTime: '04-26 18:00' },
    { id: 5, content: '取快递', category: '生活', isCompleted: false, reminderTime: '04-24 16:00' }
  ];

  private todoCategories: string[] = ['全部', '学习', '生活', '其他'];

  aboutToAppear() {
    const params = router.getParams() as PageParams;
    if (params && params.selectedTab !== undefined) {
      this.currentTab = params.selectedTab;
    }
  }

  build() {
    Column() {
      this.navBar()
      this.mineTabs()

      if (this.currentCategory === 0) {
        this.profileContent()
      } else if (this.currentCategory === 1) {
        this.favoriteContent()
      } else if (this.currentCategory === 2) {
        this.todoContent()
      } else {
        this.settingsContent()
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

      Text('我的')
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
  mineTabs() {
    Row() {
      ForEach(this.mineCategories, (category: string, index: number) => {
        Column({ space: 4 }) {
          Text(category)
            .fontSize(20)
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
    .height(48)
    .backgroundColor('#FFFFFF')
    .padding({ left: 16, right: 16 })
  }

  @Builder
  profileContent() {
    Scroll() {
      Column({ space: 16 }) {
        Row() {
          Column() {
            Column()
              .width(80)
              .height(80)
              .backgroundColor('#E8E8FF')
              .borderRadius(40)
              .justifyContent(FlexAlign.Center)
              .alignItems(HorizontalAlign.Center)

            Text('点击更换头像')
              .fontSize(16)
              .fontColor('#1677FF')
              .margin({ top: 8 })
          }
          .onClick(() => {
          })

          Column({ space: 8 }) {
            Text(this.nickname)
              .fontSize(28)
              .fontColor('#333333')
              .fontWeight(FontWeight.Bold)

            Text('编辑个人资料')
              .fontSize(18)
              .fontColor('#1677FF')
              .onClick(() => {
              })
          }
          .alignItems(HorizontalAlign.Start)
          .margin({ left: 20 })
        }
        .width('100%')
        .padding(20)
        .backgroundColor('#FFFFFF')
        .borderRadius(16)

        Column({ space: 12 }) {
          this.profileItem('学号', this.studentId)
          this.profileItem('学院', this.college)
          this.profileItem('专业', this.major)
          this.profileItem('修改密码', '', true)
        }
        .width('100%')
        .padding(16)
        .backgroundColor('#FFFFFF')
        .borderRadius(16)
      }
      .width('100%')
      .padding({ top: 8, left: 16, right: 16 })
    }
    .width('100%')
    .layoutWeight(1)
  }

  @Builder
  profileItem(label: string, value: string, isLink: boolean = false) {
    Row() {
      Text(label)
        .fontSize(22)
        .fontColor('#333333')

      Blank()

      if (isLink) {
        Text('去修改 >')
          .fontSize(20)
          .fontColor('#1677FF')
          .onClick(() => {
          })
      } else {
        Text(value)
          .fontSize(20)
          .fontColor('#86909C')
      }
    }
    .width('100%')
  }

  @Builder
  favoriteContent() {
    Column({ space: 12 }) {
      List() {
        ForEach(this.favorites, (item: FavoriteItem) => {
          ListItem() {
            Row({ space: 12 }) {
              Column()
                .width(60)
                .height(60)
                .backgroundColor(item.coverColor)
                .borderRadius(8)
                .justifyContent(FlexAlign.Center)

              Column({ space: 4 }) {
                Text(item.title)
                  .fontSize(22)
                  .fontColor('#333333')
                  .maxLines(1)
                  .textOverflow({ overflow: TextOverflow.Ellipsis })

                Row({ space: 8 }) {
                  Text(item.type)
                    .fontSize(16)
                    .fontColor('#FFFFFF')
                    .padding({ left: 6, right: 6, top: 2, bottom: 2 })
                    .backgroundColor('#1677FF')
                    .borderRadius(4)

                  Text(item.time)
                    .fontSize(16)
                    .fontColor('#86909C')
                }
              }
              .alignItems(HorizontalAlign.Start)
              .layoutWeight(1)

              Text('♡')
                .fontSize(24)
                .fontColor('#FF4D4F')
                .onClick(() => {
                })
            }
            .width('100%')
            .padding(12)
            .backgroundColor('#FFFFFF')
            .borderRadius(12)
          }
          .margin({ top: 6 })
        })
      }
      .width('100%')
      .layoutWeight(1)
    }
    .width('100%')
    .layoutWeight(1)
    .padding({ top: 8, left: 16, right: 16 })
  }

  @Builder
  todoContent() {
    Column({ space: 12 }) {
      Row() {
        Scroll() {
          Row({ space: 8 }) {
            ForEach(this.todoCategories, (category: string) => {
              Text(category)
                .fontSize(18)
                .fontColor(this.todoList.filter(t => category === '全部' || t.category === category).length > 0 ? '#FFFFFF' : '#333333')
                .padding({ left: 14, right: 14, top: 6, bottom: 6 })
                .backgroundColor(this.todoList.filter(t => category === '全部' || t.category === category).length > 0 ? '#1677FF' : '#E8E8E8')
                .borderRadius(14)
            })
          }
          .padding({ left: 12, right: 12 })
        }
        .width('75%')
        .height(44)
        .scrollable(ScrollDirection.Horizontal)

        Button(this.isSelectMode ? '完成' : '批量')
          .fontSize(18)
          .fontColor('#FFFFFF')
          .backgroundColor('#1677FF')
          .borderRadius(16)
          .height(36)
          .onClick(() => {
            this.isSelectMode = !this.isSelectMode;
            if (!this.isSelectMode) {
              this.selectedTodos = [];
            }
          })

        Button('新增')
          .fontSize(18)
          .fontColor('#FFFFFF')
          .backgroundColor('#FF7A00')
          .borderRadius(16)
          .height(36)
          .onClick(() => {
          })
      }
      .width('100%')

      List() {
        ForEach(this.todoList, (todo: TodoItem) => {
          ListItem() {
            Row({ space: 12 }) {
              if (this.isSelectMode) {
                Checkbox()
                  .select(this.selectedTodos.includes(todo.id))
                  .selectedColor('#1677FF')
                  .onChange((selected: boolean) => {
                    if (selected) {
                      this.selectedTodos.push(todo.id);
                    } else {
                      this.selectedTodos = this.selectedTodos.filter(id => id !== todo.id);
                    }
                  })
              }

              Text(todo.isCompleted ? '●' : '○')
                .fontSize(24)
                .fontColor(todo.isCompleted ? '#52C41A' : '#86909C')

              Column({ space: 4 }) {
                Text(todo.content)
                  .fontSize(22)
                  .fontColor(todo.isCompleted ? '#86909C' : '#333333')
                  .decoration(todo.isCompleted ? { type: TextDecorationType.LineThrough } : { type: TextDecorationType.None })

                Row({ space: 8 }) {
                  Text(todo.category)
                    .fontSize(14)
                    .fontColor('#FFFFFF')
                    .padding({ left: 6, right: 6, top: 2, bottom: 2 })
                    .backgroundColor(this.getCategoryColor(todo.category))
                    .borderRadius(4)

                  if (todo.reminderTime !== '') {
                    Text('⏰ ' + todo.reminderTime)
                      .fontSize(14)
                      .fontColor('#86909C')
                  }
                }
              }
              .alignItems(HorizontalAlign.Start)
              .layoutWeight(1)

              if (!this.isSelectMode) {
                Text('删除')
                  .fontSize(18)
                  .fontColor('#FF4D4F')
                  .onClick(() => {
                    this.todoList = this.todoList.filter(t => t.id !== todo.id);
                  })
              }
            }
            .width('100%')
            .padding({ left: 12, right: 12, top: 12, bottom: 12 })
            .backgroundColor('#FFFFFF')
            .borderRadius(12)
            .onClick(() => {
              if (!this.isSelectMode) {
                todo.isCompleted = !todo.isCompleted;
              }
            })
          }
          .margin({ top: 6 })
        })
      }
      .width('100%')
      .layoutWeight(1)

      if (this.isSelectMode && this.selectedTodos.length > 0) {
        Row({ space: 16 }) {
          Button('批量删除')
            .fontSize(18)
            .fontColor('#FFFFFF')
            .backgroundColor('#FF4D4F')
            .borderRadius(20)
            .height(40)
            .onClick(() => {
              this.todoList = this.todoList.filter(t => !this.selectedTodos.includes(t.id));
              this.selectedTodos = [];
              this.isSelectMode = false;
            })

          Button('批量完成')
            .fontSize(18)
            .fontColor('#FFFFFF')
            .backgroundColor('#52C41A')
            .borderRadius(20)
            .height(40)
            .onClick(() => {
              this.todoList.forEach(t => {
                if (this.selectedTodos.includes(t.id)) {
                  t.isCompleted = true;
                }
              });
              this.selectedTodos = [];
              this.isSelectMode = false;
            })
        }
        .width('100%')
        .justifyContent(FlexAlign.Center)
      }
    }
    .width('100%')
    .layoutWeight(1)
    .padding({ top: 8, left: 16, right: 16 })
  }

  @Builder
  settingsContent() {
    Scroll() {
      Column({ space: 16 }) {
        Column({ space: 0 }) {
          Text('通用设置')
            .fontSize(20)
            .fontColor('#86909C')
            .width('100%')
            .padding({ top: 12, bottom: 8 })

          this.settingItem('主题切换', '浅色模式')
          this.settingItemWithToggle('深色模式', this.themeMode === 1, (selected: boolean) => {
            this.themeMode = selected ? 1 : 0;
          })
          Row() {
            Text('字体大小')
              .fontSize(22)
              .fontColor('#333333')

            Blank()

            Row({ space: 8 }) {
              ForEach(['小', '中', '大'], (size: string, index: number) => {
                Text(size)
                  .fontSize(18)
                  .fontColor(this.fontSize === index ? '#FFFFFF' : '#333333')
                  .padding({ left: 12, right: 12, top: 6, bottom: 6 })
                  .backgroundColor(this.fontSize === index ? '#1677FF' : '#E8E8E8')
                  .borderRadius(14)
                  .onClick(() => {
                    this.fontSize = index;
                  })
              })
            }
          }
          .width('100%')
          .padding({ left: 16, right: 16, top: 12, bottom: 12 })
          .backgroundColor('#FFFFFF')
        }
        .width('100%')
        .backgroundColor('#FFFFFF')
        .borderRadius(12)

        Column({ space: 0 }) {
          Text('通知设置')
            .fontSize(20)
            .fontColor('#86909C')
            .width('100%')
            .padding({ top: 12, bottom: 8 })

          this.settingItemWithToggle('课程提醒', this.courseReminder, (selected: boolean) => {
            this.courseReminder = selected;
          })
          this.settingItemWithToggle('公告提醒', this.noticeReminder, (selected: boolean) => {
            this.noticeReminder = selected;
          })
          this.settingItemWithToggle('待办提醒', this.todoReminder, (selected: boolean) => {
            this.todoReminder = selected;
          })
        }
        .width('100%')
        .backgroundColor('#FFFFFF')
        .borderRadius(12)

        Column({ space: 0 }) {
          Text('存储与清理')
            .fontSize(20)
            .fontColor('#86909C')
            .width('100%')
            .padding({ top: 12, bottom: 8 })

          Row() {
            Column({ space: 4 }) {
              Text('清理缓存')
                .fontSize(22)
                .fontColor('#333333')

              Text('当前缓存：' + this.cacheSize)
                .fontSize(18)
                .fontColor('#86909C')
            }
            .alignItems(HorizontalAlign.Start)

            Blank()

            Button('清理')
              .fontSize(18)
              .fontColor('#FFFFFF')
              .backgroundColor('#1677FF')
              .borderRadius(16)
              .height(36)
              .onClick(() => {
                this.cacheSize = '0 MB';
              })
          }
          .width('100%')
          .padding({ left: 16, right: 16, top: 12, bottom: 12 })
          .backgroundColor('#FFFFFF')
        }
        .width('100%')
        .backgroundColor('#FFFFFF')
        .borderRadius(12)

        Column({ space: 0 }) {
          Text('关于我们')
            .fontSize(20)
            .fontColor('#86909C')
            .width('100%')
            .padding({ top: 12, bottom: 8 })

          this.settingItem('APP 版本', 'v1.0.0')
          this.settingItem('开发团队', '校园助手开发组')
          this.settingItem('相关课程', '鸿蒙应用开发实战')
        }
        .width('100%')
        .backgroundColor('#FFFFFF')
        .borderRadius(12)
      }
      .width('100%')
      .padding({ top: 8, left: 16, right: 16 })
    }
    .width('100%')
    .layoutWeight(1)
  }

  @Builder
  settingItem(label: string, value: string, isLink: boolean = false) {
    Row() {
      Text(label)
        .fontSize(22)
        .fontColor('#333333')

      Blank()

      if (isLink) {
        Text(value + ' >')
          .fontSize(20)
          .fontColor('#1677FF')
      } else {
        Text(value)
          .fontSize(20)
          .fontColor('#86909C')
      }
    }
    .width('90%')
    .padding({ left: 16, right: 16, top: 12, bottom: 12 })
    .backgroundColor('#FFFFFF')
  }

  @Builder
  settingItemWithToggle(label: string, isOn: boolean, onChange: (selected: boolean) => void) {
    Row() {
      Text(label)
        .fontSize(22)
        .fontColor('#333333')

      Blank()

      Toggle({ type: ToggleType.Switch, isOn: isOn })
        .selectedColor('#1677FF')
        .onChange((selected: boolean) => {
          onChange(selected);
        })
    }
    .width('90%')
    .padding({ left: 16, right: 16, top: 12, bottom: 12 })
    .backgroundColor('#FFFFFF')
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
    } else if (index === 2) {
      router.pushUrl({ url: 'pages/StudyPage', params: { selectedTab: index } });
    } else if (index === 3) {
      router.pushUrl({ url: 'pages/LifePage', params: { selectedTab: index } });
    }
    })
  }

  private getCategoryColor(category: string): string {
    if (category === '学习') return '#1677FF';
    if (category === '生活') return '#52C41A';
    return '#FF7A00';
  }
}