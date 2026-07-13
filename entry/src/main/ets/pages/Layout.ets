import { AppStorageV2 } from '@kit.ArkUI';
import {Find} from "./Find"
import {Recommend} from "./Recommend"
import {Monent} from "./Monent"
import {Mind} from "./Mind"

interface TabClass{
  text:string;
  icon:ResourceStr;
}

@Builder
export function LayoutBuilder(){
  Layout()
}


@ComponentV2
struct Layout {
  @Local currentIndex: number = 0

  // 使用AppStorageV2共享导航路径栈，确保子组件(Find)可以访问同一路径栈
  pathStack: NavPathStack = AppStorageV2.connect(NavPathStack, 'navStack', () => new NavPathStack())!
  tabDate:TabClass[] = [
    {text:'推荐', icon:$r('app.media.ic_recommend')},
    {text:'发现', icon:$r('app.media.ic_find')},
    {text:'动态', icon:$r('app.media.ic_moment')},
    {text:'我的', icon:$r('app.media.ic_mine')}
  ]

  //菜单栏切换方法
  @Builder
  tabBuilder(item: TabClass, index: number){
    Column({ space: 5 }){
      Image(item.icon)
        .width(24)
        .fillColor(this.currentIndex === index ? '#E85A88' : '#63AAAA')
      Text(item.text)
        .fontSize(14)
        .fontColor(this.currentIndex === index ? '#E85A88' : '#63AAAA')
    }
  }

  build() {
    NavDestination() {
      Tabs({barPosition:BarPosition.End}){
        ForEach(this.tabDate,(item: TabClass, index: number)=>{
          //内容
          TabContent(){
            if(this.currentIndex === 0){
              Recommend()
            }else if(this.currentIndex === 1){
              Find()
            }else if(this.currentIndex === 2){
              Monent()
            }else if(this.currentIndex === 3){
              Mind()
            }
          }
          //图片,自定义导航栏
          .tabBar(this.tabBuilder(item, index))
          .backgroundColor('#131215')
          .expandSafeArea([SafeAreaType.SYSTEM],[SafeAreaEdge.TOP,SafeAreaEdge.BOTTOM])
        })
      }
      .backgroundColor('#3B3F42')
      .onChange((index: number) =>{
        this.currentIndex = index
      })
      .expandSafeArea([SafeAreaType.SYSTEM],[SafeAreaEdge.TOP,SafeAreaEdge.BOTTOM])
    }
    .onReady((context: NavDestinationContext) => {
      this.pathStack = context.pathStack
    })
    .hideTitleBar(true)
  }
}
