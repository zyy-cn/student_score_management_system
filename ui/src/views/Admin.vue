<template>
    <div class = "page-box">
        <h2>管理员控制中心</h2>
        <div class = "content">
            <p>欢迎管理员登录！</p>
            <p>可管理用户、系统设置、数据统计</p>
        </div>
        <button @click = "toLogin" class = "logout_btn" > 退出登录 </button>
    </div>
</template>

<script setup>
import { useRouter } from 'vue-router'
const router = useRouter()
const toLogin = () => {
    router.push('/')
}

</script>

<style scoped>
    .page-box{
        width: 400px;
        margin: 100px auto;
        text-align: center;
        padding: 30px;
        border: 1px solid #eee;
        border-radius: 8px;
    }
    .content {
        margin: 20px 0;
        line-height: 1.8;
    }
    .logout_btn {
        padding: 10px 20px;
        background: #f56c6c;
        color: white;
        border: none;
        border-radius: 4px;
        cursor: pointer;
    }
</style>
