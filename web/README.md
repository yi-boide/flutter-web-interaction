# Flutter Web 交互前端界面

本项目是基于 Vue 3、Vite 和 TypeScript 构建的 Web 应用，作为 `flutter_app` 项目的交互界面运行在 `InAppWebView` 中。

## 项目简介

该项目主要负责提供用户界面，并通过封装好的 JavaScript 方法与 Flutter 原生容器进行双向通信，以调用设备的原生能力。

技术栈:
- **框架**: Vue 3
- **构建工具**: Vite
- **语言**: TypeScript
- **UI 库**: Vant 4
- **CSS 方案**: UnoCSS

## 功能点

- **调用原生 API**: 封装了 `callAppMethod` 和 `serverApi` 方法，用于调用 Flutter 提供的原生接口。
- **UI 交互**: 提供了多个按钮，用于演示和测试不同的原生功能调用，例如：
  - 发起网络请求（同步回调/异步 Promise）
  - 打印当前页面或多页内容
  - 获取设备 ID
  - 拍照或从相册选择图片，并在页面上进行预览
- **监听原生推送**: 监听 Flutter 容器主动推送的应用生命周期事件（例如锁屏、解锁）。

## 如何运行

1.  **安装依赖**:
    ```bash
    pnpm install
    ```
2.  **启动开发服务**:
    ```bash
    pnpm dev
    ```
3.  **在 Flutter 应用中加载**: 确保 `flutter_app` 项目中的 `InAppWebView` 指向该服务的本地地址 (例如 `http://<your-ip>:8090`)。

## 通信机制

项目通过 `src/utils/request.ts` 中封装的方法，调用 `window.flutter_inappwebview.callHandler('FlutterApp', ...)` 来向 Flutter 容器发送指令和数据。

同时，通过 `window.addEventListener('message', ...)` 来接收 Flutter 容器主动推送的消息。

通过这两种方式，实现了 Web 与 Flutter 容器之间的双向通信。
