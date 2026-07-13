# 华为黑马音乐 - HarmonyOS 音乐播放器

## 项目简介

基于 HarmonyOS (ArkTS) 开发的移动端音乐播放器应用，使用华为原生开发框架构建。项目采用 Navigation 组件实现页面路由，集成 AVPlayer 实现音频播放，支持后台音频播放和媒体会话管理。

## 技术栈

| 类别 | 技术 | 说明 |
|------|------|------|
| **开发语言** | ArkTS | HarmonyOS 声明式开发语言 |
| **UI 框架** | ArkUI | 声明式 UI 开发框架 |
| **构建工具** | Hvigor | HarmonyOS 构建工具链 |
| **运行平台** | HarmonyOS NEXT | 华为鸿蒙原生系统 |
| **设备类型** | Phone | 手机端应用 |
| **音频播放** | AVPlayer | 媒体播放引擎 |
| **媒体会话** | AVSessionManager | 系统媒体控制集成 |

## 项目结构

```
华为黑马音乐/
├── entry/                           # 主模块
│   ├── src/main/
│   │   ├── ets/
│   │   │   ├── entryability/
│   │   │   │   └── EntryAbility.ets      # 应用入口 Ability
│   │   │   ├── entrybackupability/
│   │   │   │   └── EntryBackupAbility.ets # 备份恢复 Ability
│   │   │   ├── models/
│   │   │   │   ├── music.ets             # 音乐数据模型
│   │   │   │   └── globalMusic.ets       # 全局音乐状态
│   │   │   ├── pages/
│   │   │   │   ├── Index.ets             # 导航入口
│   │   │   │   ├── Start.ets             # 启动页（3秒闪屏）
│   │   │   │   ├── Layout.ets            # 主布局页
│   │   │   │   ├── Play.ets              # 播放页
│   │   │   │   ├── Find.ets              # 发现页
│   │   │   │   ├── Mind.ets              # 思念页
│   │   │   │   ├── Monent.ets            # 动态页
│   │   │   │   └── Recommend.ets         # 推荐页
│   │   │   └── utils/
│   │   │       ├── AvPlayManager.ets     # 音频播放管理器
│   │   │       └── AvSessionManager.ets  # 媒体会话管理器
│   │   ├── resources/                     # 资源文件
│   │   │   └── base/
│   │   │       ├── element/              # 字符串、颜色配置
│   │   │       └── media/               # 图片资源
│   │   └── module.json5                  # 模块配置
│   ├── oh-package.json5                  # 包管理配置
│   ├── build-profile.json5               # 构建配置
│   └── .gitignore
├── build-profile.json5                   # 工程构建配置
├── code-linter.json5                     # 代码规范配置
└── .gitignore                            # Git 忽略配置
```

## 功能模块

### 页面导航
- **启动页 (Start)**：3 秒闪屏广告，支持跳过
- **主布局 (Layout)**：底部 Tab 导航
- **发现页 (Find)**：音乐发现与推荐
- **推荐页 (Recommend)**：个性化推荐内容
- **思念页 (Mind)**：用户互动
- **动态页 (Monent)**：社交动态
- **播放页 (Play)**：音乐播放界面

### 音频播放
- **AvPlayManager**：封装 AVPlayer 引擎，管理播放生命周期
- **AvSessionManager**：系统媒体会话管理，支持通知栏控制
- **后台播放**：支持应用退到后台继续播放（audioPlayback 模式）

### 数据模型
- **SongItemType**：歌曲数据结构（封面、名称、作者、URL、ID）
- **globalMusic**：全局音乐状态管理

## 应用权限

| 权限 | 用途 |
|------|------|
| ohos.permission.INTERNET | 网络访问（在线音乐） |
| ohos.permission.KEEP_BACKGROUND_RUNNING | 后台持续运行（背景播放） |

## 快速开始

### 1. 环境准备
- 安装 [DevEco Studio](https://developer.harmonyos.com/cn/develop/deveco-studio/)
- 配置 HarmonyOS SDK

### 2. 导入项目
1. 打开 DevEco Studio
2. 选择 `File > Open`
3. 导入本项目根目录

### 3. 运行
1. 连接 HarmonyOS 设备或启动模拟器
2. 点击 Run 运行项目

## 架构设计

```
Navigation (Index)
├── Start (启动页, 3s 闪屏)
├── Layout (主布局, Tab 导航)
│   ├── Find (发现)
│   ├── Recommend (推荐)
│   ├── Mind (思念)
│   └── Monent (动态)
└── Play (播放页)
```

## 作者

1XiaoC
