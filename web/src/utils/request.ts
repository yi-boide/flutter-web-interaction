/*
 * @Author: Andy
 * @Date: 2024-06-25 17:39:54
 * @LastEditors: Andy 454846659@qq.com
 * @LastEditTime: 2025-09-02 17:03:38
 * @FilePath: /flutter-web-interaction/web/src/utils/request.ts
 * @Description:
 */
let callbackId = 1
export function callAppMethod(config: { method: any; params: any }): Promise<any> {
  // 注册全局回调函数
  const callbackName = `${config.method}_${callbackId}` as any
  const params = config.params
  for (const key in params) {
    if (typeof params[key] === 'function') {
      params[key].bind(config)
    }
  }
  params.success = params.success || (() => {})
  params.fail = params.fail || (() => {})
  window[callbackName] = params
  callbackId++
  //向Native发送消息
  return (window as any).flutter_inappwebview.callHandler('FlutterApp', { ...config, callbackName })
}

export const serverApi = (config: { method: any; params: any }): Promise<any> => {
  //向Native发送消息
  return (window as any).flutter_inappwebview.callHandler('FlutterApp', { ...config })
}

export const getMimeType = (filePath: string) => {
  if (!filePath) {
    return 'image/png'
  }
  const mimeTypes = {
    png: 'image/png',
    jpg: 'image/jpeg',
    jpeg: 'image/jpeg',
    gif: 'image/gif',
    svg: 'image/svg+xml',
    webp: 'image/webp',
    ico: 'image/x-icon',
    // 可以轻松地添加更多 MIME 类型
  }
  // 从 filePath 中提取扩展名并转为小写
  const extension = (filePath.split('.').pop()?.toLowerCase() || '') as keyof typeof mimeTypes
  // 查找对应的 MIME 类型，如果找不到则返回默认的二进制流类型
  return mimeTypes[extension] ?? 'image/png'
}
