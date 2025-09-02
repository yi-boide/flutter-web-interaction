# Flutter Web 混合应用容器

本项目是一个 Flutter 应用，其核心功能是作为 Web 应用的容器，并为 Web 提供与原生系统交互的桥梁。

## 核心功能

- **Web 容器**: 使用 `flutter_inappwebview` 插件加载指定的 Web 应用。
- **原生能力桥接**: 通过 JavaScript Handler (`FlutterApp`) 将设备的原生能力暴露给 Web 应用，使 Web 能够调用原生功能。

## 已实现桥接功能

- **网络请求**: 允许 Web 端通过原生发起 HTTP 请求。
- **图片选择**: 支持从相册选择图片或使用相机拍照。
- **设备信息**: 获取设备唯一标识符 (UDID)。
- **应用信息**: 获取应用版本等信息。
- **权限处理**: 封装了常用的系统权限请求。
- **打印**: 调用系统打印服务，支持单页和多页打印。

## 原生推送功能

- **应用生命周期**: 监听应用的生命周期事件（如进入后台、返回前台），并主动将事件通知给 Web 端。

## 如何运行

1.  **启动配套 Web 服务**: 首先需要运行 `web` 目录下的前端项目，确保 Web 服务在本地正常运行。
2.  **修改 Web 加载地址**: 在 `lib/main.dart` 文件中，将 `InAppWebView` 的 `initialUrlRequest` 参数中的 URL (`http://10.5.100.59:8090`) 修改为你的本地 Web 服务地址。
3.  **运行 Flutter 应用**:
    ```bash
    flutter pub get
    flutter run
    ```

## 通信机制

本项目包含两种通信方式：

1.  **Web 调用 Flutter**: Web 端通过 `window.flutter_inappwebview.callHandler('FlutterApp', ...)` 发送消息。Flutter 端在 `lib/common/bridge.dart` 文件中统一处理这些消息，并根据 `method` 字段分发到不同的原生功能中。
2.  **Flutter 调用 Web**: Flutter 端可以通过 `webViewController.postWebMessage(...)` 主动向 Web 端发送消息。Web 端通过 `window.addEventListener('message', ...)` 来监听和接收这些消息。
