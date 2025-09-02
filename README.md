# Flutter & Web 混合交互项目

本项目是一个演示 Flutter 与 Web 应用进行双向通信和能力交互的混合应用方案。

## 项目结构

整个项目包含两个主要部分：

-   `flutter_app/`: 一个 Flutter 应用，作为 Web 应用的原生容器。
-   `web/`: 一个 Vue 3 Web 应用，作为在 Flutter 容器中显示的 UI 界面。

## 核心理念

通过将 Web 技术栈用于 UI 的快速开发和迭代，同时利用 Flutter 提供的原生能力桥梁，实现 Web 界面对原生设备功能的调用。这种模式结合了 Web 开发的灵活性和原生应用的强大功能。

-   **UI 层**: 使用 Vue、Vant 等前端技术栈，可以快速构建丰富的用户界面，并且支持热更新，便于调试。
-   **容器层**: 使用 Flutter 的 `InAppWebView` 作为容器加载 Web 应用。Flutter 负责提供一个原生的运行环境，并封装原生 SDK 的能力。
-   **通信层**: Flutter 和 Web 之间通过 `JavaScript Handler` 建立一座通信的桥梁。Web 通过调用注入的 JS 对象方法向 Flutter 发送请求，Flutter 处理后通过执行 JS 代码将结果返回给 Web。这种“拉”模式，结合Flutter主动向Web“推”送消息的模式，共同构成了完整的双向通信。

## 主要功能演示

-   **Web 调用原生**:
    -   HTTP 网络请求
    -   调用相机拍照或从相册选择图片
    -   获取设备信息（如 UDID）
    -   调用原生打印功能
-   **灵活的通信方式**:
    -   支持 Web 发起请求后，通过回调函数接收结果。
    -   支持 Web 发起请求后，通过 Promise 异步接收结果。

-   **原生推送到 Web**:
    -   Flutter 容器能够监听应用自身的生命周期事件（如切到后台、返回前台）。
    -   能够主动将这些事件推送给 Web 端，Web 端通过事件监听即可接收。

## 如何运行本项目

1.  **启动 Web 开发服务**:
    ```bash
    cd web
    pnpm install
    pnpm dev
    ```
    请记下服务运行的 IP 地址和端口号。

2.  **配置并运行 Flutter 应用**:
    -   打开 `flutter_app/lib/main.dart` 文件。
    -   找到 `InAppWebView` 组件，将其 `initialUrlRequest` 参数中的 URL 修改为上一步中 Web 服务运行的地址。
    -   运行 Flutter 应用：
        ```bash
        cd flutter_app
        flutter pub get
        flutter run
        ```

现在，你应该可以在模拟器或真实设备上看到 Flutter 应用加载了 Web 界面，并且可以点击界面上的按钮来测试各项原生功能的调用。
