/*
 * @Author: Andy 桂义
 * @Date: 2025-09-02 16:45:20
 * @LastEditors: Andy 454846659@qq.com
 * @LastEditTime: 2025-09-02 17:43:15
 * @FilePath: /flutter-web-interaction/flutter_app/lib/main.dart
 * @Description: 
 */
import 'package:flutter/material.dart';
import 'package:flutter_app/common/bridge.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Web Interaction',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Web Interaction'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> with WidgetsBindingObserver {
  InAppWebViewSettings settings = InAppWebViewSettings(
    clearCache: true,
    cacheEnabled: true,
    javaScriptEnabled: true,
    mediaPlaybackRequiresUserGesture: false,
    allowsInlineMediaPlayback: true,
    iframeAllow: "camera; microphone",
    iframeAllowFullscreen: true,
  );

  InAppWebViewController? webViewController;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // 页面加载结束
      debugPrint('页面加载结束');
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    // 根据AppLifecycleState执行相应操作
    try {
      debugPrint(state.toString());
      // ignore: unnecessary_null_comparison
      if (webViewController == null) return;
      switch (state) {
        case AppLifecycleState.paused:
        case AppLifecycleState.detached:
          debugPrint("屏幕被锁屏或者应用退到后台");
          webViewController?.postWebMessage(message: WebMessage(data: '锁屏'));
          break;
        case AppLifecycleState.resumed:
          webViewController?.postWebMessage(message: WebMessage(data: '解锁'));
          debugPrint("应用回到前台并且可见");
          break;
        default:
          break;
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: InAppWebView(
        initialUrlRequest: URLRequest(url: WebUri('http://10.5.100.59:8090')),
        initialSettings: settings,
        onWebViewCreated: (inAppWebViewController) async {
          setState(() {
            webViewController = inAppWebViewController;
          });
          inAppWebViewController.addJavaScriptHandler(
            handlerName: "FlutterApp",
            callback: (args) async {
              return handerWebMessage(args[0], (runJSFunctionString) {
                inAppWebViewController.evaluateJavascript(
                  source: runJSFunctionString,
                );
              });
            },
          );
        },
        onConsoleMessage: (
          InAppWebViewController controller,
          ConsoleMessage consoleMessage,
        ) {
          // debugPrint("控制台消息: ${consoleMessage.message}");
        },
      ),
    );
  }
}
