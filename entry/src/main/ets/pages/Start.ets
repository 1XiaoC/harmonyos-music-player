//跳转页面入口函数
@Builder
export function StartBuilder(){
  Start()
}
@Component
struct Start {
  // 创建一个导航控制器对象并传入Navigation
  pathStack: NavPathStack = new NavPathStack();
  //过3秒自动跳转到Layout （生命周期）
  aboutToAppear(): void {
    setTimeout(() =>{
      this.pathStack.replacePathByName("Layout",null,false);
    },3000) //毫秒为单位
  }
  build() {
    NavDestination() {
      Stack({alignContent:Alignment.TopEnd}){//叠层,将内容调整到右上角
        Image($r('app.media.ad'))
          .width('%100')
          .height('%100')
          .expandSafeArea([SafeAreaType.SYSTEM],[SafeAreaEdge.TOP,SafeAreaEdge.BOTTOM])//将页面撑大
        Button('跳过')
          .backgroundColor(Color.Gray)
          .margin(15)
          .onClick(() => {
            this.pathStack.replacePathByName("Layout",null,false);
          })
      }
    }
    .onReady((context: NavDestinationContext) =>{
      this.pathStack = context.pathStack
    })//当导航准备完成时，获取并保存当前的页面路由历史栈，方便后续页面跳转、返回、路由判断使用。

  }
}