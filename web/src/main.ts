/*
 * @Author: Andy
 * @Date: 2024-06-27 19:16:09
 * @LastEditors: Andy andy.gui@gempoll.com
 * @LastEditTime: 2024-07-08 17:47:19
 * @FilePath: /gempoll-lorinser-flutter-api/src/main.ts
 * @Description: 
 */
import { createApp } from 'vue';
import router from './router';
import App from './App.vue'
import 'virtual:uno.css'
import('vconsole').then((vCon) => {
  new vCon.default()
})
createApp(App).use(router).mount('#app')
