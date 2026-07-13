import { AppStorageV2 } from "@kit.ArkUI";
import {playerManager} from '../utils/AvPlayManager'
import { SongItemType } from '../models/music'
import { GlobalMusic } from "../models/globalMusic";

@ComponentV2
  //导出文件
export struct Find{
  playIndex: number = -1

  songs: SongItemType[] = [

      {
        "img": "http://26.162.151.91:3000/static/song/0.png",
        "name": "晨光破晓",
        "author": "歌手A",
        "url": "http://26.162.151.91:3000/static/song/0.mp3",
        "id": "0000"
      },
      {
        "img": "http://26.162.151.91:3000/static/song/1.png",
        "name": "梦想翱翔",
        "author": "歌手B",
        "url": "http://26.162.151.91:3000/static/song/1.mp3",
        "id": "0001"
      },
      {
        "img": "http://26.162.151.91:3000/static/song/2.png",
        "name": "心海扬帆",
        "author": "歌手C",
        "url": "http://26.162.151.91:3000/static/song/2.mp3",
        "id": "0002"
      },
      {
        "img": "http://26.162.151.91:3000/static/song/3.png",
        "name": "绽放的瞬间",
        "author": "歌手D",
        "url": "http://26.162.151.91:3000/static/song/3.mp3",
        "id": "0003"
      },
      {
        "img": "http://26.162.151.91:3000/static/song/4.png",
        "name": "微笑向阳",
        "author": "歌手E",
        "url": "http://26.162.151.91:3000/static/song/4.mp3",
        "id": "0004"
      },
      {
        "img": "http://26.162.151.91:3000/static/song/5.png",
        "name": "星光引路",
        "author": "歌手F",
        "url": "http://26.162.151.91:3000/static/song/5.mp3",
        "id": "0005"
      },
      {
        "img": "http://26.162.151.91:3000/static/song/6.png",
        "name": "逆风飞翔的翅膀",
        "author": "歌手G",
        "url": "http://26.162.151.91:3000/static/song/6.mp3",
        "id": "0006"
      },
      {
        "img": "http://26.162.151.91:3000/static/song/7.png",
        "name": "彩虹之巅",
        "author": "歌手H",
        "url": "http://26.162.151.91:3000/static/song/7.mp3",
        "id": "0007"
      },
      {
        "img": "http://26.162.151.91:3000/static/song/8.png",
        "name": "勇气乐章",
        "author": "歌手I",
        "url": "http://26.162.151.91:3000/static/song/8.mp3",
        "id": "0008"
      },
      {
        "img": "http://26.162.151.91:3000/static/song/9.png",
        "name": "时光之翼",
        "author": "歌手J",
        "url": "http://26.162.151.91:3000/static/song/9.mp3",
        "id": "0009"
      },
      {
        "img": "http://26.162.151.91:3000/static/song/10.png",
        "name": "逐梦星辰",
        "author": "歌手K",
        "url": "http://26.162.151.91:3000/static/song/10.mp3",
        "id": "0010"
      },
      {
        "img": "http://26.162.151.91:3000/static/song/11.png",
        "name": "温暖如初",
        "author": "歌手L",
        "url": "http://26.162.151.91:3000/static/song/11.mp3",
        "id": "0011"
      },
      {
        "img": "http://26.162.151.91:3000/static/song/12.png",
        "name": "快乐无界",
        "author": "歌手M",
        "url": "http://26.162.151.91:3000/static/song/12.mp3",
        "id": "0012"
      },
      {
        "img": "http://26.162.151.91:3000/static/song/13.png",
        "name": "梦开始的地方",
        "author": "歌手N",
        "url": "http://26.162.151.91:3000/static/song/13.mp3",
        "id": "0013"
      },
      {
        "img": "http://26.162.151.91:3000/static/song/14.png",
        "name": "阳光下的誓言",
        "author": "歌手O",
        "url": "http://26.162.151.91:3000/static/song/14.mp3",
        "id": "0014"
      },
      {
        "img": "http://26.162.151.91:3000/static/song/15.png",
        "name": "心灵之光",
        "author": "歌手P",
        "url": "http://26.162.151.91:3000/static/song/15.mp3",
        "id": "0015"
      }

  ]
  pathStack: NavPathStack = AppStorageV2.connect(NavPathStack, 'navStack',() =>new NavPathStack())!

  @Local
  playState:GlobalMusic = AppStorageV2.connect(GlobalMusic, 'SONG_KEY', () => new GlobalMusic())!



  build() {
    Column() {
      Text('猜你喜欢')
        .fontColor('#fff')
        .width('100%')
        .margin({ bottom: 10 })
      List() {
        ForEach(this.songs, (item: SongItemType, index: number) => {
          ListItem() {
            Row() {
              // 图
              Stack() {
                Image(item.img)
                  .width(80)
                  .border({ radius: 8 })
                  .margin({ right: 10 })
                //条件渲染：正在播放的音乐才渲染这个图 》currentSong.url === item.url
                if (this.playState.url === item.url  && this.playState.isPlay) {
                  Image($r('app.media.ic_bells_o'))
                    .width(24)
                }
              }

              // 字
              Column() {
                Text(item.name)
                  .fontColor('#F3F3F3')
                  .width('100%')
                  .fontWeight(700)
                  .margin({ bottom: 15 })
                Row() {
                  Text('VIP')
                    .fontColor('#9A8E28')
                    .border({ width: 1, color: '#9A8E28', radius: 12 })
                    .padding({
                      left: 5,
                      right: 5,
                      top: 3,
                      bottom: 3
                    })
                    .margin({ right: 10 })
                  Text(item.author)
                    .fontColor('#696969')
                }
                .width('100%')
              }
              .layoutWeight(1)

              // 更多
              Image($r('app.media.ic_more'))
                .width(24)
                .fillColor('#FEFEFE')
            }
            .width('100%')
            .height(80)
            // .backgroundColor(Color.Pink)
            .margin({ bottom: 10 })
            .onClick(() => {
              this.pathStack.pushPathByName('play', null, false)
              playerManager.singPlay(item)
            })
          }
        })
      }
      .scrollBar(BarState.Off)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#131313')
    .padding({ left: 10, right: 10 })
    // 扩充组件安全区域
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])
  }
}