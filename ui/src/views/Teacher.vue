<template>
    <div class = "page-box">
        <h2>教师控制中心</h2>
        <div class = "content">
            <!-- 顶部导航栏 -->
            <div class = "nav-bar">
                <span class = "nav-title">学生成绩管理系统 - 教师端</span>
                <button @click = "toLogin" class = "logout_btn" > 退出登录 </button>
            </div>
            <!-- 页面内容区域 -->
            <div class = "content-box">
                <transition name = "fade">
                    <div v-if="showWelcome" class = "welcome-msg">✅ 欢迎登录教师端！</div>
                </transition>
                <!-- 菜单列表 -->
                <div class = "menu-list">
                    <div class = "menu-item">学生信息管理</div>
                    <div class = "menu-item">查看授课课程表</div>
                    <div class = "menu-item">课程发布</div>
                    <div class = "menu-item">作业批改</div>
                </div>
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

</style>
            