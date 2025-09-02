<!--
 * @Author: Andy
 * @Date: 2024-06-25 17:34:13
 * @LastEditors: Andy 454846659@qq.com
 * @LastEditTime: 2025-09-02 17:38:25
 * @FilePath: /flutter-web-interaction/web/src/views/index.vue
 * @Description: 
-->
<template>
  <div ref="printRef" class="min-h-full">
    <div class="flex flex-col p-2">
      <van-button type="primary" @click="onApiServer">函数回调接口</van-button>
      <van-button type="primary" class="mt-2" @click="onApiServerAsync">异步调用接口</van-button>
      <van-button type="primary" class="mt-2" @click="onPrint">打印</van-button>
      <van-button type="primary" class="mt-2" @click="onPrintList">打印多页</van-button>
      <van-button type="primary" class="mt-2" @click="getDeviceId">获取设备ID</van-button>
      <van-button type="primary" class="mt-2" @click="router.push('/about')">跳转到资源页面</van-button>
      <van-row class="mt-2 w-full" justify="space-between">
        <van-col :span="11">
          <van-button type="primary" block @click="chooseImage()">拍摄照片</van-button>
        </van-col>
        <van-col :span="11">
          <van-button type="primary" block @click="chooseImage('')">从相册选择</van-button>
        </van-col>
        <img class="mt-2 w-full" :src="imageUrl" alt="" srcset="" />
      </van-row>
    </div>
    <van-toast></van-toast>
  </div>
</template>

<script lang="ts"></script>
<script lang="ts" setup>
import htmlToCanvas from 'html2canvas'
import { ref } from 'vue'
import { showToast } from 'vant'
import { callAppMethod, serverApi, getMimeType } from '@/utils/request'
const router = useRouter()

const onApiServer = () => {
  callAppMethod({
    method: 'apiService',
    params: {
      url: 'https://node.wisdoms.xin/api/article/all/recommend',
      method: 'get',
      success: (res: any) => {
        console.log('成功回调', res)
        showToast('成功回调')
      },
      fail: (res: any) => {
        console.log('失败回调', res)
        showToast('失败回调')
      },
    },
  })
}
const onApiServerAsync = () => {
  serverApi({
    method: 'apiService',
    params: {
      url: 'https://node.wisdoms.xin/api/article/all/recommend',
      method: 'get',
    },
  })
    .then((res: any) => {
      console.log('成功回调', res)
      showToast('获取成功')
    })
    .catch((res: any) => {
      console.log('失败回调', res)
      showToast('获取失败')
    })
}
const printRef = ref<HTMLElement>()
const onPrint = () => {
  htmlToCanvas(printRef.value as HTMLElement, {
    scale: window.devicePixelRatio,
  }).then((canvas) => {
    const base64Data = canvas.toDataURL('image/jpeg', 1.0)
    console.log('base64获取成功', base64Data)
    serverApi({
      method: 'print',
      params: { base64Data },
    }).then(() => {
      console.log('已调起打印')
    })
  })
}
const onPrintList = () => {
  htmlToCanvas(printRef.value as HTMLElement, {
    scale: window.devicePixelRatio,
  }).then((canvas) => {
    const base64Data = canvas.toDataURL('image/jpeg', 1.0)
    console.log('base64获取成功', base64Data)
    serverApi({
      method: 'printList',
      params: { base64DataList: [base64Data, base64Data] },
    }).then(() => {
      console.log('已调起打印')
    })
  })
}

const getDeviceId = () => {
  serverApi({
    method: 'getDeviceId',
    params: {},
  }).then((res) => {
    if (res) {
      showToast('设备ID: ' + res)
      console.log('设备ID: ' + res)
    } else {
      showToast('获取设备ID失败')
      console.log('获取设备ID失败')
    }
  })
}

const imageUrl = ref('')
const chooseImage = (source = 'camera') => {
  serverApi({
    method: 'chooseImage',
    params: {
      source,
    },
  })
    .then((res) => {
      if (res) {
        const { name, bytes } = res
        console.log('文件名称：', name)
        const type = getMimeType(name)
        console.log('文件类型', type)
        // 将 bytes 转换为 Uint8Array
        const byteData = new Uint8Array(bytes)
        // 创建 Blob 对象
        const blob = new Blob([byteData], { type })
        // 生成 URL
        imageUrl.value = URL.createObjectURL(blob)
        // 创建 File 对象
        const file = new File([blob], name, { type })
        console.log('File对象：', file)
        showToast('获取图片成功')
      } else {
        showToast('获取图片失败null')
        console.log('获取图片失败null')
      }
    })
    .catch((err) => {
      showToast('获取图片失败err')
      console.error('获取图片失败err', err)
    })
}

// 监听屏幕锁屏解锁事件
window.addEventListener(
  'message',
  function (event) {
    if (event.data === '锁屏') {
      console.log('屏幕锁定了')
    } else if (event.data === '解锁') {
      console.log('屏幕解锁了')
    }
  },
  false
)
</script>

<style lang="less" scoped></style>
