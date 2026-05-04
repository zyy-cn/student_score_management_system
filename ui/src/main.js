import { createApp } from 'vue'
import App from './App.vue'

//引入路由
import router from './router/index'
import './style.css'

//创建项目
const app = createApp(App)
//启动路由（核心！让跳转表生效）
app.use(router)
app.mount('#app')
// createApp(App).mount('#app')
