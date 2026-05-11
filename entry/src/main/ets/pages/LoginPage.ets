import router from '@ohos.router';

@Entry
@Component
struct LoginPage {
  @State currentTab: number = 0;
  @State loginId: string = '';
  @State loginPassword: string = '';
  @State registerName: string = '';
  @State registerId: string = '';
  @State registerPassword: string = '';
  @State registerConfirmPassword: string = '';
  @State verificationCode: string = '';
  @State rememberPassword: boolean = false;
  @State agreeProtocol: boolean = false;
  @State isLoginActive: boolean = false;
  @State isRegisterActive: boolean = false;

  onPageShow() {
    this.updateButtonState();
  }

  updateButtonState() {
    this.isLoginActive = this.loginId.length > 0 && this.loginPassword.length > 0;
    this.isRegisterActive = this.registerName.length > 0 && this.registerId.length > 0 &&
      this.registerPassword.length > 0 && this.registerConfirmPassword.length > 0 &&
      this.verificationCode.length > 0 && this.agreeProtocol;
  }

  build() {
    Column() {
      Column() {
        Row() {
          Column() {
            Text('登录')
              .fontSize(28)
              .fontColor(this.currentTab === 0 ? '#1677FF' : '#86909C')
            Row()
              .width(this.currentTab === 0 ? 44 : 0)
              .height(3)
              .backgroundColor('#1677FF')
              .borderRadius(2)
              .margin({ top: 6 })
          }
          .layoutWeight(1)
          .alignItems(HorizontalAlign.Center)
          .onClick(() => {
            animateTo({ duration: 300 }, () => {
              this.currentTab = 0;
            });
          })

          Column() {
            Text('注册')
              .fontSize(28)
              .fontColor(this.currentTab === 1 ? '#1677FF' : '#86909C')
            Row()
              .width(this.currentTab === 1 ? 44 : 0)
              .height(3)
              .backgroundColor('#1677FF')
              .borderRadius(2)
              .margin({ top: 6 })
          }
          .layoutWeight(1)
          .alignItems(HorizontalAlign.Center)
          .onClick(() => {
            animateTo({ duration: 300 }, () => {
              this.currentTab = 1;
            });
          })
        }
        .width('100%')
        .height(40)
      }
      .width('90%')
      .margin({ top: 60 })

      Scroll() {
        Column({ space: 24 }) {
          if (this.currentTab === 0) {
            this.loginForm()
          } else {
            this.registerForm()
          }
        }
        .width('100%')
        .padding({ top: 24 })
      }
      .width('90%')
      .layoutWeight(1)
      .scrollable(ScrollDirection.Vertical)
      .align(Alignment.Top)

      Column({ space: 20 }) {
        Text('其他登录方式')
          .fontSize(24)
          .fontColor('#86909C')

        Row({ space: 16 }) {
          Column() {
            Image($r('app.media.startIcon'))
              .width(36)
              .height(36)
              .borderRadius(18)
              .fillColor('#07C160')
          }
          .width(36)
          .height(36)
          .borderRadius(18)
          .backgroundColor('#F5F5F5')
          .justifyContent(FlexAlign.Center)

          Column() {
            Image($r('app.media.startIcon'))
              .width(36)
              .height(36)
              .borderRadius(18)
              .fillColor('#12B7F5')
          }
          .width(36)
          .height(36)
          .borderRadius(18)
          .backgroundColor('#F5F5F5')
          .justifyContent(FlexAlign.Center)
        }

        Row({ space: 8 }) {
          if (this.currentTab === 0) {
            Text('暂无账号？')
              .fontSize(24)
              .fontColor('#86909C')
            Text('立即注册')
              .fontSize(24)
              .fontColor('#1677FF')
              .onClick(() => {
                animateTo({ duration: 300 }, () => {
                  this.currentTab = 1;
                });
              })
          } else {
            Text('已有账号？')
              .fontSize(24)
              .fontColor('#86909C')
            Text('立即登录')
              .fontSize(24)
              .fontColor('#1677FF')
              .onClick(() => {
                animateTo({ duration: 300 }, () => {
                  this.currentTab = 0;
                });
              })
          }
        }
      }
      .width('100%')
      .margin({ bottom: 30 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F7FA')
  }

  @Builder
  loginForm() {
    Column({ space: 16 }) {
      this.inputField('请输入你的学号', $r('app.media.startIcon'), InputType.Normal, (value: string) => {
        this.loginId = value;
        this.updateButtonState();
      })

      this.passwordField('请输入你的密码', (value: string) => {
        this.loginPassword = value;
        this.updateButtonState();
      })

      Row() {
        Row({ space: 8 }) {
          Checkbox()
            .select(this.rememberPassword)
            .onChange((value: boolean) => {
              this.rememberPassword = value;
            })
          Text('记住密码')
            .fontSize(24)
            .fontColor('#86909C')
        }

        Text('忘记密码')
          .fontSize(24)
          .fontColor('#1677FF')
      }
      .width('100%')
      .justifyContent(FlexAlign.SpaceBetween)

      Button('登录')
        .width('100%')
        .height(48)
        .fontSize(26)
        .fontColor(this.isLoginActive ? '#FFFFFF' : '#86909C')
        .backgroundColor(this.isLoginActive ? '#1677FF' : '#C6E2FF')
        .borderRadius(8)
        .enabled(this.isLoginActive)
        .onClick(() => {
          if (this.loginId === '123456' && this.loginPassword === '123456') {
            router.replaceUrl({ url: 'pages/Index' });
          }
        })
    }
  }

  @Builder
  registerForm() {
    Column({ space: 16 }) {
      this.inputField('请输入你的姓名', $r('app.media.startIcon'), InputType.Normal, (value: string) => {
        this.registerName = value;
        this.updateButtonState();
      })

      this.inputField('请输入你的学号', $r('app.media.startIcon'), InputType.Normal, (value: string) => {
        this.registerId = value;
        this.updateButtonState();
      })

      this.passwordField('请输入密码', (value: string) => {
        this.registerPassword = value;
        this.updateButtonState();
      })

      this.passwordField('请确认密码', (value: string) => {
        this.registerConfirmPassword = value;
        this.updateButtonState();
      })

      Row({ space: 12 }) {
        this.inputField('请输入验证码', $r('app.media.startIcon'), InputType.Number, (value: string) => {
          this.verificationCode = value;
          this.updateButtonState();
        })

        Button('获取验证码')
          .fontSize(24)
          .fontColor('#FFFFFF')
          .backgroundColor('#FF7A00')
          .borderRadius(4)
          .height(44)
          .padding({ left: 12, right: 12 })
      }

      Row({ space: 8 }) {
        Checkbox()
          .select(this.agreeProtocol)
          .onChange((value: boolean) => {
            this.agreeProtocol = value;
            this.updateButtonState();
          })
        Text('我已阅读并同意') .fontSize(18).fontColor('#86909C')
        Text('《用户注册协议》') .fontSize(18).fontColor('#1677FF')
      }

      Button('注册')
        .width('100%')
        .height(48)
        .fontSize(26)
        .fontColor(this.isRegisterActive ? '#FFFFFF' : '#86909C')
        .backgroundColor(this.isRegisterActive ? '#1677FF' : '#C6E2FF')
        .borderRadius(8)
        .enabled(this.isRegisterActive)
        .onClick(() => {
          router.replaceUrl({ url: 'pages/Index' });
        })
    }
  }

  @Builder
  inputField(placeholder: string, icon: Resource, inputType: InputType, callback: (value: string) => void) {
    Row({ space: 12 }) {
      Image(icon)
        .width(24)
        .height(24)
        .fillColor('#1677FF')

      TextInput({ placeholder: placeholder })
        .type(inputType)
        .layoutWeight(1)
        .onChange(callback)
    }
    .width('100%')
    .height(48)
    .padding({ left: 16, right: 16 })
    .backgroundColor('#FFFFFF')
    .borderRadius(8)
    .alignItems(VerticalAlign.Center)
  }

  @Builder
  passwordField(placeholder: string, callback: (value: string) => void) {
    this.inputField(placeholder, $r('app.media.startIcon'), InputType.Password, callback)
  }
}