/*
 * @Author: Andy
 * @Date: 2024-06-24 10:28:02
 * @LastEditors: Andy 454846659@qq.com
 * @LastEditTime: 2025-09-02 17:35:01
 * @FilePath: /flutter-web-interaction/flutter_app/lib/common/common_utils.dart
 * @Description: 工具类
 */
import 'dart:async';
import 'dart:io';
import 'package:flutter_udid/flutter_udid.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

Future<bool> directoryExists(String path) async {
  final Directory directory = Directory(path);
  try {
    // 尝试获取目录的元数据，如果目录不存在，这会抛出一个异常
    return await directory.exists();
  } on FileSystemException {
    return false; // 如果捕获到FileSystemException异常，说明目录不存在
  }
}

// 校验链接是否是http/https/ws/wss等网络协议请求
bool isNetworkUrl(String url) {
  return url.startsWith('http://') ||
      url.startsWith('https://') ||
      url.startsWith('ws://') ||
      url.startsWith('wss://');
}

Function(Function() callback) onComboEvent({num? count = 4}) {
  int clickCount = 0;
  Timer? timer;
  void startTimer() {
    const duration = Duration(milliseconds: 300); // 设置连击的间隔时间
    timer = Timer.periodic(duration, (timer) {
      clickCount = 0;
      timer.cancel();
    });
  }

  onTapUp(Function() callback) {
    debugPrint('onTapUp');
    if (timer != null) {
      timer?.cancel();
      timer = null;
    }
    clickCount++;
    startTimer();
    // 这里可以添加你的连击事件处理代码
    debugPrint('Connected clicks: $clickCount');
    if (clickCount == count) {
      callback();
    }
  }

  return onTapUp;
}

Map<String, int> convertToMapOfInts(Map<String, dynamic> input) {
  return Map.fromEntries(
    input.entries.map((e) => MapEntry(e.key, e.value as int)),
  );
}

Future<String> getDeviceId() async {
  return await FlutterUdid.udid;
}

String getMimeType(String filePath) {
  if (filePath.isEmpty || !filePath.contains('.')) {
    return 'application/octet-stream';
  }
  final mimeTypes = {
    'html': 'text/html',
    'htm': 'text/html',
    'css': 'text/css',
    'js': 'application/javascript',
    'png': 'image/png',
    'jpg': 'image/jpeg',
    'jpeg': 'image/jpeg',
    'gif': 'image/gif',
    'svg': 'image/svg+xml',
    'webp': 'image/webp',
    'ico': 'image/x-icon',
    'json': 'application/json',
    'xml': 'application/xml',
    'mp4': 'video/mp4',
    // 可以轻松地添加更多 MIME 类型
  };
  // 从 filePath 中提取扩展名并转为小写
  final extension = filePath.split('.').last.toLowerCase();
  // 查找对应的 MIME 类型，如果找不到则返回默认的二进制流类型
  return mimeTypes[extension] ?? 'application/octet-stream';
}

Function debounceFun(Function func, Duration duration) {
  Timer? timer;

  return () {
    if (timer != null) {
      timer!.cancel();
    }

    timer = Timer(duration, () {
      func();
      timer = null; // Reset the timer after execution.
    });
  };
}

Future<bool> checkAndRequestCameraPermission() async {
  // 检查当前权限状态
  var status = await Permission.camera.request();
  debugPrint('status isDenied ${status.isDenied}');
  debugPrint('status limited ${status.isLimited}');
  debugPrint('status isGranted ${status.isGranted}');
  debugPrint('status isProvisional ${status.isProvisional}');
  debugPrint('status isRestricted ${status.isRestricted}');
  debugPrint('status isPermanentlyDenied ${status.isPermanentlyDenied}');
  if (status == PermissionStatus.denied) {
    return false;
  } else if (status == PermissionStatus.limited) {
    return true;
  } else if (status.isPermanentlyDenied) {
    await openAppSettings();
    return false;
  }
  return true;
}
