import { SongItemType } from "./music"

@ObservedV2//自动监听
export class GlobalMusic{
  @Trace img: string = ""//封面
  @Trace name: string = ""//音乐名称
  @Trace author: string = ""//作者
  @Trace url: string = ""//链接
  @Trace time: number = 0
  @Trace duration: number = 0

  //歌曲列表
  @Trace playIndex: number = 0//当前播放的索引
  @Trace playList : SongItemType[] = []//播放列表

  //播放和暂停
  @Trace isPlay : boolean = false //播放状态

  //播放模式
  @Trace playMode : 'auto' | 'random' | 'repeat' = 'auto'

  reset(){
    this.img = ''
    this.name = ''
    this.author = ''
    this.url = ''
    this.time = 0
    this.duration = 0
    this.playIndex = 0
    this.playList = []
    this.isPlay = false
    this.playMode = 'auto'
  }

}