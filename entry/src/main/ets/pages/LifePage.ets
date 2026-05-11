import router from '@ohos.router';

class LostItem {
  id: number = 0;
  type: string = '';
  title: string = '';
  location: string = '';
  time: string = '';
  description: string = '';
  phone: string = '';
  isLost: boolean = true;
  hasImage: boolean = false;
  coverColor: string = '#E8E8E8';
}

class FoodItem {
  id: number = 0;
  name: string = '';
  location: string = '';
  specialty: string = '';
  rating: number = 0;
  isFavorited: boolean = false;
  coverColor: string = '#FFE4C4';
}

class SongItem {
  name: string = '';
  artist: string = '';
  duration: number = 0;
}

interface PageParams {
  selectedTab?: number;
}

@Entry
@Component
struct LifePage {
  @State currentTab: number = 3;
  @State currentCategory: number = 0;
  @State searchKeyword: string = '';
  @State filterType: string = '全部';
  @State isPlaying: boolean = false;
  @State currentSongIndex: number = 0;
  @State currentProgress: number = 0;
  @State isShowPlayer: boolean = false;

  private serviceCategories: string[] = ['失物招领', '校园美食', '音乐播放'];

  private filterTypes: string[] = ['全部', '校园卡', '书包', '电子产品', '钥匙', '其他'];

  private lostList: LostItem[] = [
    { id: 1, type: '校园卡', title: '校园卡丢失', location: '图书馆一楼', time: '04-23 14:00', description: '蓝色卡套，内有学生证', phone: '138****5678', isLost: true, hasImage: true, coverColor: '#B8D4E8' },
    { id: 2, type: '书包', title: '黑色双肩包', location: '教学楼A301', time: '04-23 10:30', description: '内含笔记本电脑', phone: '139****1234', isLost: true, hasImage: true, coverColor: '#C8E8C8' },
    { id: 3, type: '钥匙', title: '一串钥匙', location: '食堂二楼', time: '04-22 18:00', description: '共4把钥匙，带蓝色钥匙扣', phone: '137****9012', isLost: true, hasImage: false, coverColor: '#FFE4B5' },
    { id: 4, type: '电子产品', title: '无线蓝牙耳机', location: '操场看台', time: '04-22 16:00', description: '白色AirPods Pro', phone: '136****3456', isLost: true, hasImage: true, coverColor: '#E8E8FF' },
    { id: 5, type: '校园卡', title: '拾到校园卡', location: '图书馆三楼', time: '04-23 11:00', description: '黑色卡套，已放置服务台', phone: '135****7890', isLost: false, hasImage: false, coverColor: '#B8D4E8' },
    { id: 6, type: '其他', title: '眼镜盒', location: '教学楼B205', time: '04-21 15:00', description: '黑色眼镜盒，内有眼镜', phone: '134****2345', isLost: false, hasImage: true, coverColor: '#FFDAB9' }
  ];

  private foodList: FoodItem[] = [
    { id: 1, name: '学苑食堂一楼', location: '学校中心区', specialty: '麻辣香锅、麻辣烫', rating: 4.5, isFavorited: true, coverColor: '#FFE4C4' },
    { id: 2, name: '学苑食堂二楼', location: '学校中心区', specialty: '自选快餐、炒饭', rating: 4.2, isFavorited: false, coverColor: '#FFB6C1' },
    { id: 3, name: '风味餐厅', location: '东苑小区', specialty: '各地特色小吃', rating: 4.8, isFavorited: true, coverColor: '#98FB98' },
    { id: 4, name: '清真餐厅', location: '西苑小区', specialty: '手抓饭、羊肉串', rating: 4.6, isFavorited: false, coverColor: '#DEB887' },
    { id: 5, name: '西餐厅', location: '图书馆旁', specialty: '牛排、意面、咖啡', rating: 4.3, isFavorited: false, coverColor: '#B0C4DE' },
    { id: 6, name: '水果捞', location: '食堂出口', specialty: '新鲜水果拼盘、酸奶', rating: 4.7, isFavorited: true, coverColor: '#FFA07A' }
  ];

  private playlist: SongItem[] = [
    { name: '校园时光', artist: '青春乐队', duration: 245 },
    { name: '追梦少年', artist: '梦想合唱团', duration: 198 },
    { name: '晚安好梦', artist: '轻音乐社', duration: 312 },
    { name: '奋斗的路上', artist: '校园歌手', duration: 267 },
    { name: '青春纪念册', artist: '毕业季合唱', duration: 224 }
  ];

  private getFilteredLostList(): LostItem[] {
    let filtered = this.lostList;
    if (this.filterType !== '全部') {
      filtered = filtered.filter(item => item.type === this.filterType);
    }
    if (this.searchKeyword !== '') {
      filtered = filtered.filter(item =>
        item.title.includes(this.searchKeyword) ||
        item.description.includes(this.searchKeyword) ||
        item.location.includes(this.searchKeyword)
      );
    }
    return filtered;
  }

  aboutToAppear() {
    const params = router.getParams() as PageParams;
    if (params && params.selectedTab !== undefined) {
      this.currentTab = params.selectedTab;
    }
  }

  build() {
    Stack() {
      Column() {
        this.navBar()
        this.serviceTabs()

        if (this.currentCategory === 0) {
          this.lostContent()
        } else if (this.currentCategory === 1) {
          this.foodContent()
        } else {
          this.musicContent()
        }

        this.tabBar()
      }
      .width('100%')
      .height('100%')
      .backgroundColor('#F5F7FA')

      if (this.isShowPlayer) {
        this.floatingPlayer()
      }
    }
    .width('100%')
    .height('100%')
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

      Text('生活服务')
        .fontSize(30)
        .fontWeight(600)
        .fontColor('#1677FF')

      Blank()

      if (this.currentCategory === 2) {
        Image($r('app.media.startIcon'))
          .width(24)
          .height(24)
          .fillColor('#1677FF')
          .onClick(() => {
            this.isShowPlayer = !this.isShowPlayer;
          })
      } else {
        Blank()
          .width(24)
      }
    }
    .width('100%')
    .height(50)
    .padding({ left: 16, right: 16 })
    .backgroundColor('#FFFFFF')
  }

  @Builder
  serviceTabs() {
    Row() {
      ForEach(this.serviceCategories, (category: string, index: number) => {
        Column({ space: 4 }) {
          Text(category)
            .fontSize(22)
            .fontColor(this.currentCategory === index ? '#1677FF' : '#86909C')

          if (this.currentCategory === index) {
            Row()
              .width(50)
              .height(2)
              .backgroundColor('#1677FF')
              .borderRadius(1)
          } else {
            Row()
              .width(50)
              .height(2)
          }
        }
        .width('33.33%')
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
  lostContent() {
    Column({ space: 12 }) {
      Row({ space: 8 }) {
        Image($r('app.media.startIcon'))
          .width(20)
          .height(20)
          .fillColor('#1677FF')

        TextInput({ placeholder: '搜索失物/拾物信息' })
          .fontSize(20)
          .placeholderColor('#86909C')
          .backgroundColor('#FFFFFF')
          .layoutWeight(1)
          .borderRadius(20)
          .height(36)
          .padding({ left: 10 })
          .onChange((value: string) => {
            this.searchKeyword = value;
          })

        Button('发布')
          .fontSize(20)
          .fontColor('#FFFFFF')
          .backgroundColor('#1677FF')
          .borderRadius(18)
          .height(36)
          .onClick(() => {
          })
      }
      .width('90%')

      Scroll() {
        Row({ space: 8 }) {
          ForEach(this.filterTypes, (type: string) => {
            Text(type)
              .fontSize(18)
              .fontColor(this.filterType === type ? '#FFFFFF' : '#333333')
              .padding({ left: 14, right: 14, top: 6, bottom: 6 })
              .backgroundColor(this.filterType === type ? '#1677FF' : '#E8E8E8')
              .borderRadius(14)
              .onClick(() => {
                this.filterType = type;
              })
          })
        }
        .padding({ left: 16, right: 16 })
      }
      .width('100%')
      .height(44)
      .scrollable(ScrollDirection.Horizontal)

      List() {
        ForEach(this.getFilteredLostList(), (item: LostItem) => {
          ListItem() {
            Row({ space: 12 }) {
              Column()
                .width(70)
                .height(70)
                .backgroundColor(item.coverColor)
                .borderRadius(8)
                .justifyContent(FlexAlign.Center)

              Column({ space: 6 }) {
                Row({ space: 8 }) {
                  Text(item.isLost ? '寻物' : '招领')
                    .fontSize(16)
                    .fontColor('#FFFFFF')
                    .padding({ left: 8, right: 8, top: 2, bottom: 2 })
                    .backgroundColor(item.isLost ? '#FF7A00' : '#52C41A')
                    .borderRadius(4)

                  Text(item.title)
                    .fontSize(22)
                    .fontColor('#333333')
                    .maxLines(1)
                    .textOverflow({ overflow: TextOverflow.Ellipsis })
                }
                .width('100%')

                Text('丢失地点：' + item.location + '  |  ' + item.time)
                  .fontSize(18)
                  .fontColor('#86909C')

                Text(item.description)
                  .fontSize(18)
                  .fontColor('#86909C')
                  .maxLines(1)
                  .textOverflow({ overflow: TextOverflow.Ellipsis })

                Text('联系电话：' + item.phone)
                  .fontSize(18)
                  .fontColor('#1677FF')
              }
              .alignItems(HorizontalAlign.Start)
              .layoutWeight(1)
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
  foodContent() {
    Column({ space: 12 }) {
      List() {
        ForEach(this.foodList, (food: FoodItem) => {
          ListItem() {
            Row({ space: 12 }) {
              Column()
                .width(80)
                .height(80)
                .backgroundColor(food.coverColor)
                .borderRadius(8)
                .justifyContent(FlexAlign.Center)

              Column({ space: 6 }) {
                Text(food.name)
                  .fontSize(24)
                  .fontColor('#333333')
                  .maxLines(1)
                  .textOverflow({ overflow: TextOverflow.Ellipsis })

                Text('位置：' + food.location)
                  .fontSize(18)
                  .fontColor('#86909C')

                Text('特色：' + food.specialty)
                  .fontSize(18)
                  .fontColor('#86909C')
                  .maxLines(1)
                  .textOverflow({ overflow: TextOverflow.Ellipsis })

                Row({ space: 4 }) {
                  Text('评分：')
                    .fontSize(18)
                    .fontColor('#86909C')

                  ForEach(Array(Math.floor(food.rating)), (star: number) => {
                    Text('★')
                      .fontSize(18)
                      .fontColor('#FFD700')
                  })

                  if (food.rating % 1 !== 0) {
                    Text('☆')
                      .fontSize(18)
                      .fontColor('#FFD700')
                  }

                  Text(food.rating.toFixed(1))
                    .fontSize(18)
                    .fontColor('#FF7A00')
                }
              }
              .alignItems(HorizontalAlign.Start)
              .layoutWeight(1)

              Column() {
                Text(food.isFavorited ? '❤' : '♡')
                  .fontSize(28)
                  .fontColor(food.isFavorited ? '#FF4D4F' : '#C0C0C0')
              }
              .onClick(() => {
                food.isFavorited = !food.isFavorited;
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
  musicContent() {
    Column({ space: 12 }) {
      Column({ space: 16 }) {
        Column()
          .width(180)
          .height(180)
          .backgroundColor('#E8E8FF')
          .borderRadius(90)
          .justifyContent(FlexAlign.Center)
          .alignItems(HorizontalAlign.Center)

        Text(this.playlist[this.currentSongIndex].name)
          .fontSize(28)
          .fontColor('#333333')
          .fontWeight(FontWeight.Bold)

        Text(this.playlist[this.currentSongIndex].artist)
          .fontSize(20)
          .fontColor('#86909C')

        Column({ space: 8 }) {
          Row() {
            Text(this.formatTime(this.currentProgress))
              .fontSize(16)
              .fontColor('#86909C')

            Slider({ value: this.currentProgress, min: 0, max: this.playlist[this.currentSongIndex].duration })
              .blockColor('#1677FF')
              .trackColor('#E8E8E8')
              .selectedColor('#1677FF')
              .layoutWeight(1)
              .onChange((value: number) => {
                this.currentProgress = value;
              })

            Text(this.formatTime(this.playlist[this.currentSongIndex].duration))
              .fontSize(16)
              .fontColor('#86909C')
          }
          .width('90%')
        }
        .width('100%')

        Row({ space: 40 }) {
          Image($r('app.media.startIcon'))
            .width(32)
            .height(32)
            .fillColor('#333333')
            .rotate({ angle: 180 })
            .onClick(() => {
              if (this.currentSongIndex > 0) {
                this.currentSongIndex--;
                this.currentProgress = 0;
              }
            })

          Image(this.isPlaying ? $r('app.media.startIcon') : $r('app.media.startIcon'))
            .width(48)
            .height(48)
            .fillColor('#1677FF')
            .onClick(() => {
              this.isPlaying = !this.isPlaying;
              if (this.isPlaying) {
              }
            })

          Image($r('app.media.startIcon'))
            .width(32)
            .height(32)
            .fillColor('#333333')
            .onClick(() => {
              if (this.currentSongIndex < this.playlist.length - 1) {
                this.currentSongIndex++;
                this.currentProgress = 0;
              }
            })
        }
      }
      .width('100%')
      .padding(24)
      .backgroundColor('#FFFFFF')
      .borderRadius(16)
      .margin({ left: 16, right: 16 })

      List() {
        ForEach(this.playlist, (song: SongItem, index: number) => {
          ListItem() {
            Row({ space: 12 }) {
              Text((index + 1).toString().padStart(2, '0'))
                .fontSize(20)
                .fontColor(this.currentSongIndex === index ? '#1677FF' : '#86909C')
                .width(30)

              Column({ space: 4 }) {
                Text(song.name)
                  .fontSize(22)
                  .fontColor(this.currentSongIndex === index ? '#1677FF' : '#333333')

                Text(song.artist)
                  .fontSize(18)
                  .fontColor('#86909C')
              }
              .alignItems(HorizontalAlign.Start)
              .layoutWeight(1)

              Text(this.formatTime(song.duration))
                .fontSize(18)
                .fontColor('#86909C')

              Text(this.currentSongIndex === index && this.isPlaying ? '▶' : '')
                .fontSize(20)
                .fontColor('#1677FF')
            }
            .width('100%')
            .padding({ left: 16, right: 16, top: 12, bottom: 12 })
            .backgroundColor(this.currentSongIndex === index ? '#F0F5FF' : '#FFFFFF')
            .onClick(() => {
              this.currentSongIndex = index;
              this.currentProgress = 0;
              this.isPlaying = true;
            })
          }
        })
      }
      .width('90%')
      .layoutWeight(1)
      .divider({ strokeWidth: 1, color: '#F0F0F0', startMargin: 16, endMargin: 16 })
    }
    .width('100%')
    .layoutWeight(1)
    .padding({ top: 12 })
  }

  @Builder
  floatingPlayer() {
    Column() {
      Row({ space: 12 }) {
        Column()
          .width(44)
          .height(44)
          .backgroundColor('#E8E8FF')
          .borderRadius(22)

        Column({ space: 2 }) {
          Text(this.playlist[this.currentSongIndex].name)
            .fontSize(18)
            .fontColor('#FFFFFF')

          Text(this.playlist[this.currentSongIndex].artist)
            .fontSize(14)
            .fontColor('rgba(255,255,255,0.7)')
        }
        .alignItems(HorizontalAlign.Start)
        .layoutWeight(1)

        Row({ space: 16 }) {
          Image($r('app.media.startIcon'))
            .width(24)
            .height(24)
            .fillColor('#FFFFFF')
            .onClick(() => {
              if (this.currentSongIndex > 0) {
                this.currentSongIndex--;
                this.currentProgress = 0;
              }
            })

          Image($r('app.media.startIcon'))
            .width(28)
            .height(28)
            .fillColor('#FFFFFF')
            .onClick(() => {
              this.isPlaying = !this.isPlaying;
            })

          Image($r('app.media.startIcon'))
            .width(24)
            .height(24)
            .fillColor('#FFFFFF')
            .onClick(() => {
              if (this.currentSongIndex < this.playlist.length - 1) {
                this.currentSongIndex++;
                this.currentProgress = 0;
              }
            })

          Image($r('app.media.startIcon'))
            .width(20)
            .height(20)
            .fillColor('#FFFFFF')
            .onClick(() => {
              this.isShowPlayer = false;
            })
        }
      }
      .width('100%')
      .padding(12)
      .alignItems(VerticalAlign.Center)
    }
    .width('90%')
    .height(64)
    .backgroundColor('#1A1A2E')
    .borderRadius(32)
    .position({ x: '5%', y: '75%' })
    .shadow({ radius: 20, color: 'rgba(0,0,0,0.3)' })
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
    } else if (index === 4) {
      router.pushUrl({ url: 'pages/MinePage', params: { selectedTab: index } });
    }
    })
  }

  private formatTime(seconds: number): string {
    const mins = Math.floor(seconds / 60);
    const secs = seconds % 60;
    return mins.toString().padStart(2, '0') + ':' + secs.toString().padStart(2, '0');
  }
}