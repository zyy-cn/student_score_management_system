import { createRouter, createWebHistory } from 'vue-router'
import Login from '../views/Login.vue'
import Student from '../views/Student.vue'
import Teacher from '../views/Teacher.vue'
import Admin from '../views/Admin.vue'

const routes = [
    //访问首页 -> 自动跳登录页
    {path: '/', component: Login},
    //访问 /login->显示登录界面
    {path: '/login', component: Login},
    {path: '/student', component: Student},
    {path: '/teacher', component: Teacher},
    {path: '/admin', component: Admin}
]

const router = createRouter(
    {
        history: createWebHistory(),
        routes
    }
)

export default router