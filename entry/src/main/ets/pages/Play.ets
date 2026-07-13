import { GlobalMusic } from "../models/globalMusic";
import { SongItemType } from "../models/music";
import { AppStorageV2 } from "@kit.ArkUI";
import { playerManager } from "../utils/AvPlayManager";

@Builder
export function PlayBuilder() {
  Play()
}

@ComponentV2
struct Play {
  @Local panelVisible: boolean = false
  @Local isSeeking: boolean = false
  @Local seekValue: number = 0
  pathStack: NavPathStack = new NavPathStack();

  @Local
  playState: GlobalMusic = AppStorageV2.connect(GlobalMusic, 'SONG_KEY', () => new GlobalMusic())!

  @Builder
  deleteButton(index: number) {
    Row() {
      Button('删除')
        .backgroundColor('#ec5c87')
        .fontColor(Color.White)
        .width(80)
        .height('100%')
        .type(ButtonType.Normal)
        .onClick(() => {
          playerManager.removeSong(index)
          if (this.playState.playList.length === 0) {
            this.pathStack.pop()
          }
        })
    }
    .width(80)
    .height('100%')
    .justifyContent(FlexAlign.Center)
  }

  number2time(number: number) {
    if (number > 60 * 1000) {
      const s = Math.floor(number / 1000 % 60)
      const m = Math.floor(number / 1000 / 60)
      const second = s.toString().padStart(2, '0')
      const minute = m.toString().padStart(2, '0')
      return minute + ':' + second
    } else {
      const s = Math.floor(number / 1000 % 60)
      const second = s.toString().padStart(2, '0')
      return '00:' + second
    }
  }

  build() {
    NavDestination() {
      Stack({ alignContent: Alignment.Bottom }) {
        // 播放主界面
        Stack() {
          // 变色背景
          Image(this.playState.img)
            .width('100%')
            .height('100%')
            .blur(1000)
            .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])

          Column() {
            Column() {
              Stack({ alignContent: Alignment.Top }) {
                Row() {
                  Row() {
                    Image(this.playState.img)
                      .width('70%')
                      .borderRadius(400)
                  }
                  .backgroundImage($r('app.media.ic_cd'))
                  .backgroundImageSize(ImageSize.Cover)
                  .justifyContent(FlexAlign.Center)
                  .width('100%')
                  .borderRadius(400)
                  .clip(true)
                  .aspectRatio(1)
                }
                .margin({ top: 50 })
                .width('90%')
                .aspectRatio(1)
                .justifyContent(FlexAlign.Center)
                .padding(24)

                // 唱针
                Image($r('app.media.ic_stylus'))
                  .width(200)
                  .aspectRatio(1)
                  .rotate({
                    angle: -55,
                    centerX: 100,
                    centerY: 30,
                  })
                  .animation({ duration: 500 })
              }

              // 歌曲信息
              Stack() {
                Column({ space: 8 }) {
                  Text(this.playState.name)
                    .fontSize(28)
                    .fontWeight(FontWeight.Bold)
                    .fontColor('#4bb0c4')
                  Text(this.playState.author)
                    .fontSize(18)
                    .fontColor('#4bb0c4')
                }
                .layoutWeight(1)
                .justifyContent(FlexAlign.Center)
                .zIndex(1)

                Column({ space: 8 }) {
                  Text(this.playState.name)
                    .fontSize(28)
                    .fontWeight(FontWeight.Bold)
                    .fontColor('#ec5c87')
                  Text(this.playState.author)
                    .fontSize(18)
                    .fontColor('#ec5c87')
                }
                .layoutWeight(1)
                .justifyContent(FlexAlign.Center)
                .zIndex(2)

                Column({ space: 8 }) {
                  Text(this.playState.name)
                    .fontSize(28)
                    .fontWeight(FontWeight.Bold)
                    .fontColor(Color.White)
                  Text(this.playState.author)
                    .fontSize(18)
                    .fontColor(Color.White)
                }
                .layoutWeight(1)
                .justifyContent(FlexAlign.Center)
                .zIndex(3)
              }
              .layoutWeight(1)

              // 操作按钮
              Row({ space: 12 }) {
                Badge({ value: '99+', style: { badgeSize: 12, badgeColor: '#45CCCCCC' } }) {
                  Image($r("app.media.ic_like"))
                    .fillColor(Color.White)
                    .width(24)
                }

                Badge({ value: '10W', style: { badgeSize: 12, badgeColor: '#45CCCCCC' } }) {
                  Image($r("app.media.ic_comment_o"))
                    .fillColor(Color.White)
                    .width(18)
                }

                Badge({ value: 'hot', style: { badgeSize: 12, badgeColor: '#a8ff3131' } }) {
                  Image($r("app.media.ic_bells_o"))
                    .fillColor(Color.White)
                    .width(24)
                }

                Badge({ value: 'vip', style: { badgeSize: 12, badgeColor: '#b7efd371' } }) {
                  Image($r("app.media.ic_download_o"))
                    .fillColor(Color.White)
                    .width(24)
                }
              }
              .width('100%')
              .justifyContent(FlexAlign.SpaceAround)

              // 进度条
              Column() {
                Row({ space: 4 }) {
                  Text(this.number2time(this.isSeeking ? this.seekValue : this.playState.time))
                    .fontSize(12)
                    .fontColor(Color.White)
                  Slider({
                    value: this.isSeeking ? this.seekValue : this.playState.time,
                    min: 0,
                    max: this.playState.duration
                  })
                    .layoutWeight(1)
                    .blockColor(Color.White)
                    .selectedColor(Color.White)
                    .trackColor('#ccc5c5c5')
                    .trackThickness(2)
                    .onChange((value: number) => {
                      this.seekValue = value
                      this.isSeeking = true
                    })
                  Text(this.number2time(this.playState.duration))
                    .fontSize(12)
                    .fontColor(Color.White)
                }
                .width('100%')
                .onTouch((event: TouchEvent) => {
                  if (event.type === TouchType.Up || event.type === TouchType.Cancel) {
                    this.isSeeking = false
                    playerManager.seekPlay(this.seekValue)
                  }
                })
                .padding(24)
              }

              // 播放控制
              Row({ space: 24 }) {
                if (this.playState.playMode === 'auto') {
                  Image($r('app.media.ic_auto'))
                    .fillColor(Color.White)
                    .width(26)
                    .height(26)
                    .onClick(() => {
                      this.playState.playMode = 'random'
                    })
                } else if (this.playState.playMode === 'random') {
                  Image($r('app.media.ic_random'))
                    .fillColor(Color.White)
                    .width(26)
                    .height(26)
                    .onClick(() => {
                      this.playState.playMode = 'repeat'
                    })
                } else if (this.playState.playMode === 'repeat') {
                  Image($r('app.media.ic_repeat'))
                    .fillColor(Color.White)
                    .width(26)
                    .height(26)
                    .onClick(() => {
                      this.playState.playMode = 'auto'
                    })
                }

                Image($r('app.media.ic_prev'))
                  .fillColor(Color.White)
                  .width(32)
                  .height(32)
                  .onClick(() => {
                    playerManager.prevPlay()
                  })

                Image(this.playState.isPlay ? $r('app.media.ic_paused') : $r('app.media.ic_play'))
                  .fillColor(Color.White)
                  .width(52)
                  .height(52)
                  .onClick(() => {
                    this.playState.isPlay ? playerManager.paused() :
                    playerManager.singPlay(this.playState.playList[this.playState.playIndex])
                  })

                Image($r('app.media.ic_next'))
                  .fillColor(Color.White)
                  .width(32)
                  .height(32)
                  .onClick(() => {
                    playerManager.nextPlay()
                  })

                Image($r('app.media.ic_song_list'))
                  .fillColor(Color.White)
                  .width(26)
                  .height(26)
                  .onClick(() => {
                    this.panelVisible = true
                  })
              }
              .justifyContent(FlexAlign.Center)
              .alignItems(VerticalAlign.Center)
              .width('100%')
              .padding({ left: 16, right: 16, bottom: 24 })
            }
            .width('100%')
          }
          .layoutWeight(1)
          .width('100%')
        }

        // 播放列表面板
        Column() {
          Column() {
          }
          .width('100%')
          .backgroundColor('#80000000')
          .layoutWeight(1)
          .onClick(() => {
            this.panelVisible = false
          })

          Column() {
            // 面板标题栏
            Row({ space: 8 }) {
              Row() {
                Image($r("app.media.ic_play"))
                  .width(20)
                  .fillColor('#ff5186')
              }
              .width(50)
              .aspectRatio(1)
              .justifyContent(FlexAlign.Center)

              Text(`播放列表 (${this.playState.playList.length})`)
                .fontColor(Color.White)
                .fontSize(14)
                .layoutWeight(1)

              Image($r('app.media.ic_close'))
                .fillColor('#ffa49a9a')
                .width(24)
                .height(24)
                .onClick(() => {
                  this.panelVisible = false
                })
            }
            .width('100%')
            .backgroundColor('#ff353333')
            .padding(8)
            .border({
              width: { bottom: 1 },
              color: '#12ec5c87'
            })
            .borderRadius({
              topLeft: 4,
              topRight: 4
            })

            // 歌曲列表（支持左滑删除）
            List({ space: 8 }) {
              ForEach(this.playState.playList,
                (item: SongItemType, index: number) => {
                  ListItem() {
                    Row({ space: 10 }) {
                      Text((index + 1).toString())
                        .fontColor('#ffa49a9a')
                        .width(50)
                        .textAlign(TextAlign.Center)

                      Text(item.name)
                        .fontSize(14)
                        .fontColor(Color.White)
                        .layoutWeight(1)
                    }
                    .alignItems(VerticalAlign.Center)
                    .width('100%')
                    .height('100%')
                    .padding({ left: 8, right: 8 })
                  }
                  .height(48)
                  .onClick(() => {
                    playerManager.singPlay(item)
                  })
                  .swipeAction({
                    end: {
                      builder: () => {
                        this.deleteButton(index)
                      }
                    }
                  })
                },
                (item: SongItemType) => item.id
              )
            }
            .layoutWeight(1)
            .backgroundColor('#ff353333')
            .divider({
              strokeWidth: 1,
              color: '#26ec5c87',
              startMargin: 56,
              endMargin: 8
            })
          }
          .height(400)
        }
        .height(this.panelVisible ? '50%' : '0%')
        .opacity(this.panelVisible ? 1 : 0)
        .animation({ duration: 300, curve: Curve.EaseInOut })
        .width('100%')
        .clip(true)
      }
      .width('100%')
      .height('100%')
      .backgroundColor(Color.Transparent)
    }
    .onReady((context: NavDestinationContext) => {
      this.pathStack = context.pathStack
    })
    .hideTitleBar(true)
  }
}
