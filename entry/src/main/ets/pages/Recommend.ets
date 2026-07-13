interface recommendDailyType {
  img : string
  title : string
  type : string
  top : string
  bottom : string
}

interface recommendListType{
  img : string
  title : string
  count : string
}

// 标题构建器函数

@Component
//导出文件
export struct Recommend {
  //轮播图数据
  swiperList : string[] = [
    "http://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/HeimaCloudMusic/banner1.png",
    "http://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/HeimaCloudMusic/banner2.png",
    "http://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/HeimaCloudMusic/banner3.png",
    "http://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/HeimaCloudMusic/banner4.png",
    "http://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/HeimaCloudMusic/banner4.png"
  ]

  dailyRecommend : recommendDailyType[] = [
    {
      "img": "http://26.162.151.91:3000/static/dailyRecommend/recommend1.png",
      "title": "每日推荐 | 今天从《逐梦星辰》听起 | 私人雷达",
      "type": "每日推荐",
      "top": "#660000",
      "bottom": "#382e2f"
    },
    {
      "img": "http://26.162.151.91:3000/static/dailyRecommend/recommend2.png",
      "title": "从 《彩虹之巅》开启无限漫游",
      "type": "私人漫游",
      "top": "#382e2f",
      "bottom": "#a37862"
    },
    {
      "img": "http://26.162.151.91:3000/static/dailyRecommend/recommend3.png",
      "title": "每日推荐 | 今天从《快乐无界》听起 | 私人雷达",
      "type": "华语流行",
      "top": "#a37862",
      "bottom": "#174847"
    },
    {
      "img": "http://26.162.151.91:3000/static/dailyRecommend/recommend4.png",
      "title": "每日推荐 | 今天从《阳光下的誓言》听起 | 私人雷达",
      "type": "私人雷达",
      "top": "#174847",
      "bottom": "#174847"
    }
  ]

  recommendList : recommendListType[] = [
    {
      "img": "http://26.162.151.91:3000/static/recommendList/list1.png",
      "title": "每日推荐 | 今天从《彩虹之巅》听起 | 私人雷达",
      "count": "270.9万"
    },
    {
      "img": "http://26.162.151.91:3000/static/recommendList/list2.png",
      "title": "更多好听的 | 华语私人雷达 | 逐梦星辰",
      "count": "476.1万"
    },
    {
      "img": "http://26.162.151.91:3000/static/recommendList/list3.png",
      "title": "时光之翼丨找回那些被岁月温柔以待的瞬间",
      "count": "186.3万"
    },
    {
      "img": "http://26.162.151.91:3000/static/recommendList/list4.png",
      "title": "满级人类进化之路必备BGM | 根本停不下来",
      "count": "186.3万"
    },
    {
      "img": "http://26.162.151.91:3000/static/recommendList/list5.png",
      "title": "认真去聆听这个世界的每一分每一秒 (强烈推荐)",
      "count": "362.8万"
    }
  ]


  @Builder
  titleBuilder(title: string) {
  Row(){
    Text(title)
      .fontColor('#fff')
      .fontWeight(700)
      .layoutWeight(1)
    Image($r('app.media.ic_more'))
      .width(22)
      .fillColor('#fff')
  }
  .width('100%')
  .height(40)
}

  build() {
    Column({ space: 10 }) {
      //搜索
      Row() {
        Image($r('app.media.ic_search'))
          .width(22)
          .fillColor('#817D83')
        TextInput({ placeholder: '只因你太美' })
          .placeholderColor('#817D83')
          .padding({ left: 5 })
          .fontColor('#999')
          .layoutWeight(1)
        Image($r('app.media.ic_code'))
          .width(20)
          .fillColor('#817D83')
      }
      .width('100%')
      .backgroundColor('#202B29')
      .border({ radius: 20 })
      .padding({ left: 8, right: 8 })

      //轮播图
      Swiper() {
        ForEach(this.swiperList, (item: string) => {
          Image(item)
            .width('100%')
            .aspectRatio(2)
            .border({ radius: 10 })
        })
      }
      .autoPlay(true) //自动轮播

      //每日推荐区域
      this.titleBuilder('每日推荐')
      List(){
        ForEach(this.dailyRecommend, (item: recommendDailyType) => {
          ListItem(){
            Column(){
              Text(item.type)
                .width('100%')
                .height(40)
                .background(item.top)
                .padding({left:5})
                .fontSize(14)
                .fontColor('#fff')
              //图片
              Image(item.img)
                .width('100%')

              // 下方描述（两行省略）
              Text(item.title)
                .width('100%')
                .background(item.bottom)
                .padding(5)
                .fontSize(14)
                .fontColor('#fff')
                .maxLines(2)//最大限制两行字
                .textOverflow({overflow:TextOverflow.Ellipsis})//超出字体显示...
            }
            .width('40%')
            .border({radius: 10})
            .margin({right:10})
            .clip(true)//裁剪边缘，确保字体会显示圆角
          }
        })
      }
      .listDirection(Axis.Horizontal) //改变排列方向
      .height(230)//取消默认高度
      .scrollBar(BarState.Off)//取消滑动条

      //推荐歌单
      this.titleBuilder('推荐歌单')
      List(){
        ForEach(this.recommendList,(item:recommendListType) =>{
          ListItem(){
            Column(){
              Stack({alignContent:Alignment.TopStart}){
                Image(item.img)
                  .width('100%')
                  .height(100)
                  .border({radius:10})
                Text(item.count)
                  .fontColor('#fff')
                  .fontSize(12)
                  .fontWeight(700)
                  .margin(5)
              }
              Text(item.title)
                .fontColor('#fff')
                .fontSize(14)
                .width('100%')
                .padding(5)
                .maxLines(2)
                .textOverflow({overflow:TextOverflow.Ellipsis})
            }
            .width('30%')
            .height(200)
            .background(Color.Black)
            .margin({right: 10})
          }
        })
      }
      .listDirection(Axis.Horizontal) //改变排列方向
    }
    .height('100%')
    .width('100%')
    .padding({ left: 10, right: 10, top: 5, bottom: 5 })

  }
}