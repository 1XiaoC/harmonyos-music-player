import { avSession } from '@kit.AVSessionKit'
import { backgroundTaskManager } from '@kit.BackgroundTasksKit'
import { bundleManager, wantAgent } from '@kit.AbilityKit'
import { SongItemType } from '../models/music'
import { GlobalMusic } from '../models/globalMusic'
import { AppStorageV2 } from '@ohos.arkui.StateManagement'
import { playerManager } from './AvPlayManager'

// 播控中心会话管理器
class AvSessionManager {
  session: avSession.AVSession | null = null
  playState: GlobalMusic = AppStorageV2.connect(GlobalMusic, 'SONG_KEY', () => new GlobalMusic())!

  async init(content: Context) {
    this.session = await avSession.createAVSession(content, 'bgPlay', 'audio')
    // 创建会话后立即注册事件并激活
    this.registerEvent()
  }

  // 申请长时任务
  async startBackgroundTask() {
    let wantAgentInfo: wantAgent.WantAgentInfo = {
      wants: [{
        bundleName: "com.example.shiyan8heima",
        abilityName: "EntryAbility"
      }],
      actionType: wantAgent.OperationType.START_ABILITY,
      requestCode: 0,
      actionFlags: [wantAgent.WantAgentFlags.UPDATE_PRESENT_FLAG],
    };
    const want = await wantAgent.getWantAgent(wantAgentInfo)
    await backgroundTaskManager.startBackgroundRunning(getContext(),
      backgroundTaskManager.BackgroundMode.AUDIO_PLAYBACK, want)
  }

  // 设置元数据（封面图、歌曲名、歌手、时长）
  setAVMetadata(song: SongItemType) {
    this.session?.setAVMetadata({
      assetId: song.id,
      title: song.name,
      artist: song.author,
      mediaImage: song.img,
      duration: this.playState.duration,
    })
  }

  // 设置播放状态（播放/暂停、当前进度、总时长）
  setAVPlaybackState() {
    this.session?.setAVPlaybackState({
      state: this.playState.isPlay
        ? avSession.PlaybackState.PLAYBACK_STATE_PLAY
        : avSession.PlaybackState.PLAYBACK_STATE_PAUSE,
      speed: 1,
      position: {
        elapsedTime: this.playState.time,
        updateTime: new Date().getTime()
      },
      duration: this.playState.duration,
    })
  }

  // 注册播控中心事件监听
  registerEvent() {
    this.session?.on('play', () => {
      playerManager.singPlay(this.playState.playList[this.playState.playIndex])
    })
    this.session?.on('pause', () => {
      playerManager.paused()
    })
    this.session?.on('playPrevious', () => {
      playerManager.prevPlay()
    })
    this.session?.on('playNext', () => {
      playerManager.nextPlay()
    })
    this.session?.on('seek', (value: number) => {
      playerManager.seekPlay(value)
    })
    // 激活会话，使播控中心可见
    this.session?.activate()
  }

  // 注销会话
  async destroy() {
    await this.session?.destroy()
  }
}

export const sessionManager: AvSessionManager = new AvSessionManager()
