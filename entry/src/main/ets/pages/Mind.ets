interface ImgItem {
  url: ResourceStr
}

interface AccountItem {
  count: number
  label: string
}

interface UserInfo {
  name: string
  id: string
  vipLevel: number
  followCount: number
  fansCount: number
  likeCount: number
}

@Component
export struct Mind {
  imgList: ImgItem[] = [
    { url: 'http://26.162.151.91:3000/static/song/0.png' },
    { url: 'http://26.162.151.91:3000/static/song/1.png' },
    { url: 'http://26.162.151.91:3000/static/song/2.png' },
    { url: 'http://26.162.151.91:3000/static/song/3.png' },
    { url: 'http://26.162.151.91:3000/static/song/4.png' },
    { url: 'http://26.162.151.91:3000/static/song/5.png' },
    { url: 'http://26.162.151.91:3000/static/song/6.png' },
    { url: 'http://26.162.151.91:3000/static/song/7.png' },
    { url: 'http://26.162.151.91:3000/static/song/8.png' },
    { url: 'http://26.162.151.91:3000/static/song/9.png' },
    { url: 'http://26.162.151.91:3000/static/song/10.png' },
    { url: 'http://26.162.151.91:3000/static/song/11.png' },
    { url: 'http://26.162.151.91:3000/static/song/12.png' },
    { url: 'http://26.162.151.91:3000/static/song/13.png' },
    { url: 'http://26.162.151.91:3000/static/song/14.png' },
    { url: 'http://26.162.151.91:3000/static/song/15.png' }
  ]

  userInfo: UserInfo = {
    name: '黑云音乐人',
    id: '88888888',
    vipLevel: 6,
    followCount: 128,
    fansCount: 36297,
    likeCount: 5482
  }

  accountList: AccountItem[] = [
    { count: 128, label: '关注' },
    { count: 36297, label: '粉丝' },
    { count: 5482, label: '点赞' }
  ]

  @Builder GridBackground() {
    // 4列网格展示背景封面图
    Grid() {
      ForEach(this.imgList, (item: ImgItem) => {
        GridItem() {
          Image(item.url)
            .width('100%')
            .aspectRatio(1)
            .objectFit(ImageFit.Cover)
        }
      })
    }
    .columnsTemplate('1fr 1fr 1fr 1fr')
    .rowsGap(2)
    .columnsGap(2)
    .width('100%')
  }

  build() {
    Column() {
      // 图片区域 - 占70%高度
      Stack({ alignContent: Alignment.Bottom }) {
        this.GridBackground()

        // Logo 底部居中
        Image($r('app.media.logo'))
          .width(80)
          .height(80)
          .borderRadius(40)
          .margin({ bottom: 20 })
      }
      .width('100%')
      .layoutWeight(7)

      // 介绍区域 - 占30%高度
      Column({ space: 10 }) {
        Text('黑马云音乐')
          .fontSize(22)
          .fontColor(Color.White)
          .fontWeight(FontWeight.Bold)

        Row({ space: 8 }) {
          Text('ID: ' + this.userInfo.id)
            .fontSize(13)
            .fontColor('#AAAAAA')
          Text('VIP' + this.userInfo.vipLevel.toString())
            .fontSize(11)
            .fontColor('#E8C27A')
            .backgroundColor('#332200')
            .borderRadius(4)
            .padding({ left: 6, right: 6, top: 2, bottom: 2 })
        }

        Row({ space: 40 }) {
          ForEach(this.accountList, (item: AccountItem) => {
            Column({ space: 4 }) {
              Text(item.count.toString())
                .fontSize(18)
                .fontColor(Color.White)
                .fontWeight(FontWeight.Bold)
              Text(item.label)
                .fontSize(12)
                .fontColor('#AAAAAA')
            }
          })
        }
      }
      .width('100%')
      .layoutWeight(3)
      .justifyContent(FlexAlign.Center)
      .alignItems(HorizontalAlign.Center)
      .backgroundColor('#131313')
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#131313')
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])
  }
}
