<template>
    <!-- 页面容器 -->
    <div class = "login-box">
        <!-- 页面标题 -->
        <h1>系统登录</h1>

        <!-- 角色选择（学生/教师/管理员） -->
        <select v-model = "role">
            <option value = "">请选择角色</option>
            <option value = "student">学生</option>
            <option value = "teacher">教师</option>
            <option value = "admin">管理员</option>
        </select>
        <!-- 账号输入框 -->
        <input v-model = 'username' type = "text" placeholder = "请输入账号" />

        <!-- 密码输入 -->
        <input v-model = 'password' type = "password" placeholder = "请输入密码"/>
        

        <!-- 登录按钮 -->
        <!-- 给按钮添加点击事件@click -->
        <!-- <button @click = "handleLogin">登录</button> -->

        <div @keyup.enter="handleLogin">
            <button @click="handleLogin">登录</button>
            <!-- 监听回车键，触发登录函数 -->
        </div>
    </div>
</template>

<script setup>
//引入路由跳转工具
import { useRouter } from 'vue-router'
import { ref } from 'vue'

const router = useRouter()
const username = ref('')
const password = ref('')
const role = ref('')

//登录函数
const handleLogin = () => {
    //判断账号密码是否为空
    if(!username.value || !password.value){
        alert('账号和密码不能为空！')
        return
    }
    //模拟账号密码校验
    if(role.value === 'student'){
        if(username.value === 'student' && password.value === '111')
        //校验成功，跳转到学生页
        router.push('/student')
        /*alert('登录成功！')*/
        else{alert('学生账户或密码错误！')}
    }else if(role.value === 'teacher'){
        if(username.value === 'student' && password.value === '111')
        //校验成功，跳转到学生页
        router.push('/teacher')
        /*alert('登录成功！')*/
        else{alert('学生账户或密码错误！')}
    }else if(role.value === 'admin'){
       if(username.value === 'student' && password.value === '111')
        //校验成功，跳转到学生页
        router.push('/admin')
        /*alert('登录成功！')*/
        else{alert('学生账户或密码错误！')}
    }
}
//定义跳转函数
const toStudent = () => {
    //点击之后跳转到/student页面上
    router.push('/student')
}
</script>

<!-- 样式代码：让页面剧中、好看 -->
<style scoped>
    .login-box{
        /*页面居中*/
        width: 300px;
        margin: 100px auto;
        text-align: center;
    }
    select,input{
        width: 100%;
        padding:10px;
        margin:10px 0;
    }
    button{
        width: 100%;
        padding:10px;
        background: #42b983;
        color:white;
        border:none;
        border-radius:4px;
        cursor: pointer;
    }
</style>