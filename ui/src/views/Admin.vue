<template>
    <div class = "page-box">
        <h2>管理员控制中心</h2>
        <div class = "content">
            <!-- 顶部导航栏 -->
            <div class = "nav-bar">
                <span class = "nav-title">学生成绩管理系统 - 管理员端</span>
                <button @click = "toLogin" class = "logout_btn" > 退出登录 </button>
            </div>                            
            <!-- 页面内容区域 -->
            <div class = "content-box">
                <transition name = "fade">
                    <div v-if="showWelcome" class = "welcome-msg">✅ 欢迎登录管理员端！</div>
                </transition>
                <!-- 菜单列表 -->
                <div class = "menu-list">
                    <div class = "menu-item" @click="switchView('information')">用户信息管理</div>
                    <div class = "menu-item" @click="switchView('setting')">系统设置</div>
                    <div class = "menu-item" @click="switchView('statistics')">数据统计</div>
                </div>
            </div>
        </div>
        <!-- 功能显示区 -->
        <div class = "function-box">
            <div v-if="currentView === 'information'">
                <div class="page-header">   
                    <h2>用户信息管理功能</h2>
                    <button class = "back_btn" @click="switchView('home')">返回主页</button>
                </div>
                <p>用户信息显示区域</p>
            </div>
            <div v-if="currentView === 'setting'">
                <div class="page-header">
                    <h2>系统设置功能</h2>
                    <button class = "back_btn" @click="switchView('home')">返回主页</button>
                </div>
                <p>系统设置显示区域</p>
            </div>
            <div v-if="currentView === 'statistics'">
                <div class="page-header">
                    <h2>数据统计功能</h2>
                    <button class = "back_btn" @click="switchView('home')">返回主页</button>
                </div>
                <p>数据统计显示区域</p>
            </div>
        </div>
    </div>
</template>

<script setup>
import { ref, onMounted, onUnmounted } from 'vue'
import { useRouter } from 'vue-router'

const router = useRouter()

//退出登录 -> 返回登录页面
const toLogin = () => {
    router.push('/')
}
//定义变量：控制提示框显示/隐藏
const showWelcome = ref(true)

//定义变量：村定时器的ID，后面用来取消他
let welcomeTimer = null
//生命周期钩子：页面加载完成后执行
onMounted(() => {
    //设置一个定时器，3秒后隐藏提示框
    welcomeTimer = setTimeout(() => {
        showWelcome.value = false
    }, 1200)
})
//生命周期钩子：页面卸载前执行
onUnmounted(() => {
    if(welcomeTimer) {
        clearTimeout(welcomeTimer)
    } 
})

//功能键
const currentView = ref('home')
//点击卡片调用函数：切换显示内容
const switchView =  (viewName) => {
    currentView.value = viewName
}
   
</script>

<style scoped>
    .page-box {
        width: 100%;
        min-height: 100vh;
        background-color: #f5f7fa;
    }
    .nav-bar {
        height: 60px;
        background-color: #42b983;
        color :white;
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 0 30px;
    }
    .nav-title {
        font-size: 18px;
        font-weight: bold;
    }
    .welcome-msg {
        position: fixed;
        top: 80px;
        left: 50%;
        transform: translateX(-50%);
        background-color: #42b983;
        color: white;
        padding: 15px 24px;
        border-radius: 4px;
        font-size: 16px;
        box-shadow: 0 2px 8px rgba(0,0,0, 15);
        z-index: 999;
    }
    .fade-enter-active, .fade-leave-active {
        transition: opacity 0.5s ease;
    }
    .fade-enter-from, .fade-leave-to {
        opacity: 0;
    }
    .content-box{
        margin: 20px 0;
        line-height: 1.8;
    }
    .menu-list {
        display: flex;
        justify-content: center;
        gap: 20px;
        margin-top: 30px;
    }
    .logout_btn{
        padding: 8px 20px;
        background: #f56c6c;
        color: white;
        border:none;
        border-radius: 4px;
        cursor: pointer;
    }
    .page-header {
        padding: 0 30px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 5px;
        color: #d0e3db;
        background-color: hwb(208 76% 5%);
    }
    .back_btn {
        padding: 10px 20px;
        background: #f0f0f0;
        color: #333;
        border:none;
        border-radius: 4px;
        cursor: pointer;
        background-color: #e0e0e0;
    }
</style>
