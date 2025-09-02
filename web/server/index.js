/*
 * @Author: Andy
 * @Date: 2024-06-27 13:38:12
 * @LastEditors: Andy 454846659@qq.com
 * @LastEditTime: 2025-09-02 16:52:33
 * @FilePath: /flutter-web-interaction/web/server/index.js
 * @Description: node服务
 */
// 导入express模块
const cors = require('cors')
const express = require('express')
const path = require('path')
// 启动服务器，监听3000端口
const PORT = process.env.PORT || 3310
// 获取当前运行的IP地址
const ip = require('ip').address()
const serverUrl = `http://${ip}:${PORT}`

// 初始化express应用
const app = express()

// 允许所有源的跨域请求，也可以自定义选项以限制来源等
app.use(cors())
// 使用express的静态文件中间件，服务于static目录
app.use(express.static(path.join(__dirname, 'static')))
// 限制JSON body大小为1MB
app.use(express.json({ limit: '10mb' }))
// 限制urlencoded body大小为1MB
app.use(express.urlencoded({ extended: true, limit: '200mb' }))

// 如果需要提供一个特定接口来返回静态资源，可以这样设置
app.get('/package.json', (req, res) => {
  // 返回一个json
  res.json({
    "version": 1, //发布版本号
    "packages": [
      {
        "code": "dist", // 模块
        "version": 1, // 版本号
        "fileUrl": `${serverUrl}/dist.zip`, // 全量包地址
        "fileMd5": "xxx", // 全量包MD5
        "patchUrl": `${serverUrl}/dist.zip`, // 增量包地址
        "patchMd5": "xxx" //增量包MD5
      },
      {
        "code": "article",
        "version": 1,
        "fileUrl": `${serverUrl}/article.zip`,
        "fileMd5": "xxx",
        "patchUrl": `${serverUrl}/article.zip`,
        "patchMd5": "xxx"
      },
    ]
  })
})

// 上报数据接口
app.post('/uploadData', (req, res) => {
  console.log('接受数据', req.body)
  res.json({
    code: 0,
    msg: 'ok'
  })
})

app.listen(PORT, () => {
  // 给log中的链接加上颜色
  console.log(`\x1b[36m%s\x1b[0m`, `服务启动成功: ${serverUrl}`)
})
