import { media } from '@kit.MediaKit'
import { GlobalMusic } from '../models/globalMusic'
import { SongItemType } from '../models/music'
import { AppStorageV2 } from '@kit.ArkUI'
import { sessionManager } from './AvSessionManager'
//播放器工具
class AvPlayerManager{
  //播放器
  //属性加方法
  player: media.AVPlayer | null = null

  //共享播放数据
  currentSong :GlobalMusic = AppStorageV2.connect(GlobalMusic, 'SONG_KEY', () => new GlobalMusic())!

  //定义方法 播放器 + 监听状态
  async init(){
    if (!this.player) {
      this.player =await media.createAVPlayer()
    }

    this.player.on('stateChange', (State) =>{
      if (State ==='initialized') {
        this.player?.prepare()
      }else if (State === 'prepared') {
        this.player?.play()
        this.currentSong.isPlay =true
      } else if (State ==='completed') {
        this.nextPlay(true)
      }else if (State === 'released') {
        this.currentSong.reset()
      }
    })
    //时间变化
    this.player.on('durationUpdate', (duration) => {
      this.currentSong.duration = duration
      sessionManager.setAVMetadata(this.currentSong.playList[this.currentSong.playIndex])
    })
    this.player.on('timeUpdate', (time) => {
      this.currentSong.time = time
      sessionManager.setAVPlaybackState()
    })
  }
  //播放歌曲，设置资源
  singPlay(song :SongItemType){
    //申请长时任务
    sessionManager.startBackgroundTask()
    //立即更新播控中心元数据
    sessionManager.setAVMetadata(song)
    sessionManager.setAVPlaybackState()

    //是否在列表 ——> SOME 检查数组里面数据是否满足条件，符合就返回true
    const inList = this.currentSong.playList.some(item => item.id ===song.id)
    if (inList) {
      //在列表里
        if(this.currentSong.url === song.url){
          this.player?.play()
          this.currentSong.isPlay =true
        }else{
          //设置新的索引来去切歌
          this.currentSong.playIndex = this.currentSong.playList.findIndex( item =>item.id ===song.id)
          //切歌
          this.changeSong()
        }
    }else {
      //不在列表 -> 添加列表
      this.currentSong.playList.unshift(song)
      this.currentSong.playList = [...this.currentSong.playList]
      this.currentSong.playIndex = 0
      //切换歌曲
      this.changeSong()
    }
  }

  //切换歌曲
  async  changeSong(){
    await this.player?.reset()
    this.currentSong.duration =0
    this.currentSong.time =0
    this.currentSong.img = this.currentSong.playList[this.currentSong.playIndex].img
    this.currentSong.name = this.currentSong.playList[this.currentSong.playIndex].name
    this.currentSong.author = this.currentSong.playList[this.currentSong.playIndex].author
    this.currentSong.url = this.currentSong.playList[this.currentSong.playIndex].url
    this.player!.url = this.currentSong.url
  }

  //跳转进度seek
  seekPlay(value:number){
    this.player?.seek(value)
  }

  //暂停
  paused(){
    this.player?.pause()
    this.currentSong.isPlay = false
    sessionManager.setAVPlaybackState()
  }

  //上一首
  prevPlay(){
    if (this.currentSong.playList.length === 0) {
      return
    }
    if (this.currentSong.playMode === 'random') {
      this.currentSong.playIndex = Math.floor(Math.random() * this.currentSong.playList.length)
    }else {
      this.currentSong.playIndex--
      if (this.currentSong.playIndex < 0) {
        this.currentSong.playIndex = this.currentSong.playList.length - 1
      }
    }
    this.singPlay(this.currentSong.playList[this.currentSong.playIndex])
  }

  //下一首
  nextPlay(autoNextPlay?: boolean) {
    if (this.currentSong.playList.length === 0) {
      return
    }
    if (this.currentSong.playMode === 'repeat' && autoNextPlay){
      this.currentSong.playIndex = this.currentSong.playIndex
   }else if(this.currentSong.playMode ==='random') {
      this.currentSong.playIndex = Math.floor(Math.random() * this.currentSong.playList.length)
    }else{
      this.currentSong.playIndex++
      if (this.currentSong.playIndex >= this.currentSong.playList.length) {
        this.currentSong.playIndex = 0
      }
    }
    this.singPlay(this.currentSong.playList[this.currentSong.playIndex])
  }

  //列表移除歌曲
  removeSong(index : number){
    if (index === this.currentSong.playIndex) {
      //删除正在播放的
      if (this.currentSong.playList.length > 1) {
        //列表里面有多首歌
        this.currentSong.playList.splice(index,1)
        this.currentSong.playList = [...this.currentSong.playList]
        //播放索引如果大于等于了长度，回第一首
        if (this.currentSong.playIndex >= this.currentSong.playList.length) {
          this.currentSong.playIndex = 0
        }
        this.singPlay(this.currentSong.playList[this.currentSong.playIndex])
      }else {
        //列表只有一首歌
        this.player?.reset()
        this.currentSong.reset()
      }
    }else {
      //删除不是正在播放的
      if (index < this.currentSong.playIndex) {
        //要删除在播放的前面
        this.currentSong.playIndex--
      }
      //移除 —— 删除索引 ， 个数
      this.currentSong.playList.splice(index, 1)
      this.currentSong.playList = [...this.currentSong.playList]
    }
  }

  //释放播放器
  async release(){
    await this.player?.release()
  }

}

export const playerManager:AvPlayerManager = new AvPlayerManager()