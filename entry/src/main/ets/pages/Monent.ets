import { SongItemType } from '../models/music'
import { AppStorageV2 } from '@kit.ArkUI'
import { playerManager } from '../utils/AvPlayManager'

interface MomentItemType {
  author: string
  avatar: string
  content: string
  comment: number
  like: number
  song: SongItemType
}

@Component
export struct Monent {
  pathStack: NavPathStack = AppStorageV2.connect(NavPathStack, 'navStack', () => new NavPathStack())!

  momentList: MomentItemType[] = [
    {
      author: '用户A',
      avatar: 'http://26.162.151.91:3000/static/avatar/h0.png',
      content: '在这首温柔的旋律中，仿佛乘坐一叶扁舟，缓缓漂流在名为"回忆"的时光之河上。',
      comment: 604,
      like: 23382,
      song: {
        img: 'http://26.162.151.91:3000/static/song/0.png',
        name: '晨光破晓',
        author: '歌手A',
        url: 'http://26.162.151.91:3000/static/song/0.mp3',
        id: '0000'
      }
    },
    {
      author: '用户B',
      avatar: 'http://26.162.151.91:3000/static/avatar/h1.png',
      content: '无论梦想多么遥远，只要心中有火，眼里有光，就没有到达不了的远方。',
      comment: 1237,
      like: 5482,
      song: {
        img: 'http://26.162.151.91:3000/static/song/1.png',
        name: '梦想翱翔',
        author: '歌手B',
        url: 'http://26.162.151.91:3000/static/song/1.mp3',
        id: '0001'
      }
    },
    {
      author: '用户C',
      avatar: 'http://26.162.151.91:3000/static/avatar/h2.png',
      content: '轻柔的吉他弹奏，搭配歌手如泉水般清澈的嗓音，营造出一种难以言喻的宁静与安详。',
      comment: 8425,
      like: 4234,
      song: {
        img: 'http://26.162.151.91:3000/static/song/2.png',
        name: '心海扬帆',
        author: '歌手C',
        url: 'http://26.162.151.91:3000/static/song/2.mp3',
        id: '0002'
      }
    },
    {
      author: '用户D',
      avatar: 'http://26.162.151.91:3000/static/avatar/h3.png',
      content: '无论是初遇的悸动，还是相守的温馨，都能在这首歌中找到共鸣。',
      comment: 7658,
      like: 11545,
      song: {
        img: 'http://26.162.151.91:3000/static/song/3.png',
        name: '绽放的瞬间',
        author: '歌手D',
        url: 'http://26.162.151.91:3000/static/song/3.mp3',
        id: '0003'
      }
    },
    {
      author: '用户E',
      avatar: 'http://26.162.151.91:3000/static/avatar/h4.png',
      content: '即使前路坎坷，也要勇敢地张开翅膀，逆风飞翔。',
      comment: 543,
      like: 2234,
      song: {
        img: 'http://26.162.151.91:3000/static/song/4.png',
        name: '微笑向阳',
        author: '歌手E',
        url: 'http://26.162.151.91:3000/static/song/4.mp3',
        id: '0004'
      }
    },
    {
      author: '用户F',
      avatar: 'http://26.162.151.91:3000/static/avatar/h5.png',
      content: '它像是一阵温柔的晚风，轻轻拂过你的心田，带走所有的烦恼与疲惫。',
      comment: 14415,
      like: 36297,
      song: {
        img: 'http://26.162.151.91:3000/static/song/5.png',
        name: '星光引路',
        author: '歌手F',
        url: 'http://26.162.151.91:3000/static/song/5.mp3',
        id: '0005'
      }
    },
    {
      author: '用户G',
      avatar: 'http://26.162.151.91:3000/static/avatar/h6.png',
      content: '每当遇到挫折与迷茫，就让这首歌的每一个音符成为你前进的动力。',
      comment: 1237,
      like: 5482,
      song: {
        img: 'http://26.162.151.91:3000/static/song/6.png',
        name: '逆风飞翔的翅膀',
        author: '歌手G',
        url: 'http://26.162.151.91:3000/static/song/6.mp3',
        id: '0006'
      }
    },
    {
      author: '用户H',
      avatar: 'http://26.162.151.91:3000/static/avatar/h7.png',
      content: '如同晨曦中的第一缕阳光，温暖而不刺眼，让人在悠扬的曲调中，找回了那些被岁月温柔以待的瞬间。',
      comment: 7628,
      like: 36448,
      song: {
        img: 'http://26.162.151.91:3000/static/song/7.png',
        name: '彩虹之巅',
        author: '歌手H',
        url: 'http://26.162.151.91:3000/static/song/7.mp3',
        id: '0007'
      }
    },
    {
      author: '用户I',
      avatar: 'http://26.162.151.91:3000/static/avatar/h8.png',
      content: '当夜幕降临，万籁俱寂，抬头仰望那片璀璨的星空，你是否会想起某个特别的约定。',
      comment: 1237,
      like: 5482,
      song: {
        img: 'http://26.162.151.91:3000/static/song/8.png',
        name: '勇气乐章',
        author: '歌手I',
        url: 'http://26.162.151.91:3000/static/song/8.mp3',
        id: '0008'
      }
    },
    {
      author: '用户J',
      avatar: 'http://26.162.151.91:3000/static/avatar/h9.png',
      content: '无论遇到多大的困难，只要坚持不懈，总会迎来阳光明媚的日子。',
      comment: 7362,
      like: 11482,
      song: {
        img: 'http://26.162.151.91:3000/static/song/9.png',
        name: '时光之翼',
        author: '歌手J',
        url: 'http://26.162.151.91:3000/static/song/9.mp3',
        id: '0009'
      }
    },
    {
      author: '用户K',
      avatar: 'http://26.162.151.91:3000/static/avatar/h10.png',
      content: '即使生活再平凡无奇，也要勇敢地追求自己的梦想和幸福。',
      comment: 6496,
      like: 8526,
      song: {
        img: 'http://26.162.151.91:3000/static/song/10.png',
        name: '逐梦星辰',
        author: '歌手K',
        url: 'http://26.162.151.91:3000/static/song/10.mp3',
        id: '0010'
      }
    },
    {
      author: '用户L',
      avatar: 'http://26.162.151.91:3000/static/avatar/h11.png',
      content: '在这首歌中，你或许能找到自己曾经的影子，感受到那份淡淡的忧伤与不舍。',
      comment: 1237,
      like: 5482,
      song: {
        img: 'http://26.162.151.91:3000/static/song/11.png',
        name: '温暖如初',
        author: '歌手L',
        url: 'http://26.162.151.91:3000/static/song/11.mp3',
        id: '0011'
      }
    },
    {
      author: '用户M',
      avatar: 'http://26.162.151.91:3000/static/avatar/h12.png',
      content: '歌曲中充满了对美好未来的憧憬与向往，仿佛两颗心在浩瀚的宇宙中紧紧相连，共同许下永恒的誓言。',
      comment: 1237,
      like: 5482,
      song: {
        img: 'http://26.162.151.91:3000/static/song/12.png',
        name: '快乐无界',
        author: '歌手M',
        url: 'http://26.162.151.91:3000/static/song/12.mp3',
        id: '0012'
      }
    },
    {
      author: '用户N',
      avatar: 'http://26.162.151.91:3000/static/avatar/h13.png',
      content: '它像是一位老朋友，静静地坐在你身旁，与你一同回忆那些被岁月偷走的时光。',
      comment: 1237,
      like: 5482,
      song: {
        img: 'http://26.162.151.91:3000/static/song/13.png',
        name: '梦开始的地方',
        author: '歌手N',
        url: 'http://26.162.151.91:3000/static/song/13.mp3',
        id: '0013'
      }
    },
    {
      author: '用户O',
      avatar: 'http://26.162.151.91:3000/static/avatar/h14.png',
      content: '这首歌以其独特的魅力，捕捉了爱情中最纯粹、最动人的瞬间。',
      comment: 1237,
      like: 5482,
      song: {
        img: 'http://26.162.151.91:3000/static/song/14.png',
        name: '阳光下的誓言',
        author: '歌手O',
        url: 'http://26.162.151.91:3000/static/song/14.mp3',
        id: '0014'
      }
    },
    {
      author: '用户P',
      avatar: 'http://26.162.151.91:3000/static/avatar/h15.png',
      content: '这首歌以它梦幻般的旋律，带你穿越回那个星光熠熠的夜晚。',
      comment: 1237,
      like: 5482,
      song: {
        img: 'http://26.162.151.91:3000/static/song/15.png',
        name: '心灵之光',
        author: '歌手P',
        url: 'http://26.162.151.91:3000/static/song/15.mp3',
        id: '0015'
      }
    }
  ]

  // 格式化大数字为简写
  formatNum(num: number): string {
    if (num >= 10000) {
      return (num / 10000).toFixed(1) + '万'
    }
    return num.toString()
  }

  build() {
    Column() {
      List({ space: 12 }) {
        ForEach(this.momentList, (item: MomentItemType) => {
          ListItem() {
            Column({ space: 12 }) {
              // 用户信息行
              Row({ space: 10 }) {
                Image(item.avatar)
                  .width(40)
                  .height(40)
                  .borderRadius(20)
                Text(item.author)
                  .fontSize(15)
                  .fontColor(Color.White)
                  .fontWeight(FontWeight.Medium)
              }
              .width('100%')
              .alignItems(VerticalAlign.Center)

              // 动态文字内容
              Text(item.content)
                .fontSize(14)
                .fontColor('#D0D0D0')
                .width('100%')
                .maxLines(3)
                .textOverflow({ overflow: TextOverflow.Ellipsis })

              // 歌曲卡片
              Row({ space: 10 }) {
                Image(item.song.img)
                  .width(50)
                  .height(50)
                  .borderRadius(6)
                Column({ space: 3 }) {
                  Text(item.song.name)
                    .fontSize(14)
                    .fontColor(Color.White)
                    .fontWeight(FontWeight.Medium)
                    .maxLines(1)
                    .textOverflow({ overflow: TextOverflow.Ellipsis })
                  Text(item.song.author)
                    .fontSize(12)
                    .fontColor('#999999')
                    .maxLines(1)
                    .textOverflow({ overflow: TextOverflow.Ellipsis })
                }
                .layoutWeight(1)
                .alignItems(HorizontalAlign.Start)

                Image($r('app.media.ic_play'))
                  .width(28)
                  .height(28)
                  .fillColor('#E85A88')
              }
              .width('100%')
              .padding(10)
              .backgroundColor('#1E1E1E')
              .borderRadius(8)
              .onClick(() => {
                this.pathStack.pushPathByName('play', null, false)
                playerManager.singPlay(item.song)
              })

              // 互动栏
              Row({ space: 24 }) {
                Row({ space: 4 }) {
                  Image($r('app.media.ic_like'))
                    .width(16)
                    .height(16)
                    .fillColor('#999999')
                  Text(this.formatNum(item.like))
                    .fontSize(12)
                    .fontColor('#999999')
                }

                Row({ space: 4 }) {
                  Image($r('app.media.ic_comment_o'))
                    .width(14)
                    .height(14)
                    .fillColor('#999999')
                  Text(this.formatNum(item.comment))
                    .fontSize(12)
                    .fontColor('#999999')
                }

                Row({ space: 4 }) {
                  Image($r('app.media.ic_share'))
                    .width(16)
                    .height(16)
                    .fillColor('#999999')
                  Text('分享')
                    .fontSize(14)
                    .margin({left:4})
                    .fontColor('#999999')
                }
              }
            }
            .width('100%')
            .padding(16)
            .backgroundColor('#1A1A1A')
            .borderRadius(12)
          }
        })
      }
      .scrollBar(BarState.Off)
      .width('100%')
      .layoutWeight(1)
      .padding({ left: 12, right: 12 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#131313')
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])
  }
}
