/*
 * @Author: Andy
 * @Date: 2024-07-08 17:44:19
 * @LastEditors: Andy andy.gui@gempoll.com
 * @LastEditTime: 2024-07-08 17:48:35
 * @FilePath: /gempoll-lorinser-flutter-api/src/router/index.ts
 * @Description: 
 */
import { createMemoryHistory, createRouter } from 'vue-router'

import HomeView from '@/views/index.vue'
import AboutView from '@/views/AboutView.vue'

const routes = [
  { path: '/', component: HomeView },
  { path: '/about', component: AboutView },
]

const router = createRouter({
  history: createMemoryHistory(),
  routes,
})

export default router