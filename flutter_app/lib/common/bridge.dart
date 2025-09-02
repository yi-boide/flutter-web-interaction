/*
 * @Author: Andy
 * @Date: 2024-06-13 12:17:36
 * @LastEditors: Andy 454846659@qq.com
 * @LastEditTime: 2025-09-02 17:15:51
 * @FilePath: /flutter-web-interaction/flutter_app/lib/common/bridge.dart
 * @Description: 
 */
import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_app/common/print.dart';
import 'package:flutter_app/common/common_utils.dart';

typedef RunJsCallback = void Function(String runJSFunctionString);
Future<dynamic> handerWebMessage(message, RunJsCallback callback) {
  debugPrint('接收到H5的message消息: $message');
  String method = message['method'];
  String callbackName = message['callbackName'] ?? 'runJSFunction';
  Map<String, dynamic> params = {};
  if (message['params'] is Map) {
    params.addAll(message['params']);
  }
  // 所有的API均通过handlers进行映射，键值对应前端传入的method
  Map handlers = getHandlers();
  if (handlers.containsKey(method)) {
    try {
      return handlers[method](
        params: params,
        runJSFunction: (String fn, [e = '']) {
          callback('''
                  try {
                    window.$callbackName.$fn(${jsonEncode(e)})
                    delete window[$callbackName]
                  } catch {}
                ''');
        },
      );
    } catch (e) {
      debugPrint('$method:$e');
      return Future.error(e);
    }
  } else {
    debugPrint('无$method对应接口实现');
    return Future.error('无$method对应接口实现');
  }
}

Map getHandlers() {
  return {
    // api接口
    'apiService': ({params, runJSFunction}) async {
      try {
        // 接口请求返回数据
        final resp = {'statusCode': 200, 'data': 'success'};
        String callbackName = resp['statusCode'] == 200 ? 'success' : 'fail';
        runJSFunction(callbackName, resp['data']);
        return resp['data'];
      } catch (e) {
        runJSFunction('fail', e.toString());
        Future.error(e);
      }
    },
    // 打印
    'print': ({params, runJSFunction}) async {
      debugPrint('-----print-------$params');
      String base64Data = params['base64Data'];
      bool isOk = await PrintHelper.printBase64Image(base64Data);
      String callbackName = isOk ? 'success' : 'fail';
      runJSFunction(callbackName);
    },
    // 打印多页图片
    'printList': ({params, runJSFunction}) async {
      debugPrint('-----print-------$params');
      if (params['base64DataList'] is List<dynamic>) {
        final base64DataList =
            params['base64DataList']
                .where((element) => element is String)
                .cast<String>()
                .toList();

        if (base64DataList.length != params['base64DataList'].length) {
          Future.error({'message': 'base64DataList 中包含非字符串元素'});
        }

        bool isOk = await PrintHelper.printBase64ImageList(base64DataList);
        String callbackName = isOk ? 'success' : 'fail';
        runJSFunction(callbackName);
      } else {
        Future.error({'message': 'base64DataList 参数类型错误'});
      }
    },
    // 获取设备ID
    'getDeviceId': ({params, runJSFunction}) async {
      try {
        return await getDeviceId();
      } catch (e) {
        runJSFunction('fail', e.toString());
        Future.error(e);
      }
    },
    'chooseImage': ({params, runJSFunction}) async {
      try {
        final isCamera = params['source'] == 'camera';
        final ImagePicker picker = ImagePicker();
        final XFile? image;
        if (isCamera) {
          final isPerm = await checkAndRequestCameraPermission();
          if (!isPerm) return Future.error({'message': '用户拒绝了相机权限'});
          image = await picker.pickImage(source: ImageSource.camera);
        } else {
          image = await picker.pickImage(source: ImageSource.gallery);
        }
        if (image == null) {
          return Future.error({'message': '用户取消选择图片'});
        }
        final dataBytes = await image.readAsBytes();
        final imageMap = {'name': image.name, 'bytes': dataBytes};
        runJSFunction('success', imageMap);
        return imageMap;
      } catch (e) {
        runJSFunction('fail', e.toString());
        Future.error(e);
      }
    },
  };
}
