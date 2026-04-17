# 🎮 Hand Gesture 3D Particle System

> 通过摄像头手势实时控制的 3D 粒子交互系统

[English](README.md) | 中文

![Demo](https://img.shields.io/badge/Demo-Video-orange)
![License](https://img.shields.io/badge/License-MIT-green)
![Tech](https://img.shields.io/badge/Tech-Three.js%20%2B%20MediaPipe-blue)

## ✨ 功能特性

- 🖐️ **手势识别** - 张开手掌，粒子炸裂散开
- ✊ **聚拢效果** - 握拳，粒子强力聚拢
- ↔️ **跟随移动** - 手掌移动方向，粒子跟随流动
- 🔗 **粒子连线** - 距离近的粒子自动连线，增强科技感
- 🌟 **发光效果** - 白色发光粒子，视觉效果震撼

## 🚀 快速开始

### 环境要求

- 现代浏览器（Chrome、Edge、Firefox 推荐）
- 支持 WebGL 的显卡
- 摄像头（用于手势识别）

### 运行方式

由于手势识别需要加载 WASM 文件，必须通过 HTTP 服务器运行：

```bash
# 方法 1：使用 Python（推荐）
cd "3D Particle Interaction System"
python -m http.server 8080
# 然后打开 http://localhost:8080

# 方法 2：使用 Node.js
npx serve .

# 方法 3：使用 VS Code Live Server 扩展
```

### 一键启动（Windows）

双击运行 `启动.bat` 即可自动打开浏览器。

## 🎯 使用说明

1. 打开页面后，允许摄像头权限
2. 等待手势识别初始化完成（状态栏显示"✅ 就绪"）
3. 将手掌放入摄像头范围
4. 操作手势：
   - 🖐️ **张开手掌** → 粒子被排斥炸开
   - ✊ **握拳** → 粒子被吸引聚拢
   - ↔️ **移动手掌** → 粒子跟随移动方向流动

## 🛠️ 技术栈

| 技术 | 用途 |
|------|------|
| [Three.js](https://threejs.org/) | 3D 渲染引擎 |
| [MediaPipe Hands](https://google.github.io/mediapipe/solutions/hands) | 手势识别（21个关键点）|
| JavaScript | 交互逻辑 |
| Canvas 2D | 手部骨架可视化 |

## 📁 项目结构

```
3D Particle Interaction System/
├── index.html          # 主页面（完整单文件）
├── 启动.bat            # Windows 一键启动脚本
└── README.md           # 项目说明文档
```

## ⚙️ 参数配置

如需自定义效果，可修改 `index.html` 中的 `CONFIG` 对象：

```javascript
const CONFIG = {
    PARTICLE_COUNT: 3500,      // 粒子数量
    PARTICLE_SIZE: 4.5,        // 粒子大小
    PARTICLE_SPREAD: 200,      // 分布范围
    HAND_RADIUS: 120,          // 手势影响半径
    REPEL_STRENGTH: 500,       // 排斥力度
    ATTRACT_STRENGTH: 400,     // 吸引力度
    MOVE_STRENGTH: 350,        // 移动跟随力度
    LINE_THRESHOLD: 45,        // 连线距离阈值
    // ...
};
```

## 🎨 效果预览

```
┌─────────────────────────────────────────────┐
│                                             │
│           ✨ 3D 粒子场效果 ✨               │
│                                             │
│        白色发光粒子 + 动态连线               │
│                                             │
│  ┌─────────┐                                │
│  │ 摄像头   │ ← 识别手部关键点               │
│  │ 预览    │                                │
│  └─────────┘                                │
│                                             │
│  🖐️ 张开 = 散开  |  ✊ 握拳 = 聚拢         │
│                                             │
└─────────────────────────────────────────────┘
```

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！

## 📄 许可证

MIT License - 详见 [LICENSE](LICENSE) 文件

---

> 💡 **提示**：首次使用需要加载 MediaPipe 模型，请确保网络连接正常。加载时间约 3-5 秒。
