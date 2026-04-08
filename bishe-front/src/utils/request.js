import axios from 'axios'
import { ElMessage } from 'element-plus'
import router from '@/router'
import { getToken, removeToken } from '@/utils/auth'

// Create axios instance
const service = axios.create({
  baseURL: '/dev-api', // Proxy target
  timeout: 10000
})

// Request interceptor
service.interceptors.request.use(
  config => {
    // Add token if available
    const token = getToken()
    if (token) {
      config.headers['Authorization'] = 'Bearer ' + token
    }
    return config
  },
  error => {
    return Promise.reject(error)
  }
)

// Response interceptor
service.interceptors.response.use(
  response => {
    const res = response.data
    // If custom code is not 200, it is judged as an error.
    if (res.code && res.code !== 200) {
      if (res.code === 401) {
        removeToken()
        // Prevent duplicate redirect if already going to login
        if (router.currentRoute.value.path !== '/login') {
            ElMessage({
                message: '请先登录',
                type: 'warning',
                duration: 3000
            })
            router.push('/login')
        }
        return Promise.reject(new Error('请先登录'))
      }

      ElMessage({
        message: res.msg || 'Error',
        type: 'error',
        duration: 5 * 1000
      })
      return Promise.reject(new Error(res.msg || 'Error'))
    } else {
      return res
    }
  },
  error => {
    console.log('err' + error)
    let { message } = error;
    if (error.response && error.response.status === 401) {
      removeToken()
      if (router.currentRoute.value.path !== '/login') {
        router.push('/login')
      }
    }
    if (message == "Network Error") {
      message = "后端接口连接异常";
    } else if (message.includes("timeout")) {
      message = "系统接口请求超时";
    } else if (message.includes("Request failed with status code")) {
      message = "系统接口" + message.substr(message.length - 3) + "异常";
    }
    ElMessage({
      message: message,
      type: 'error',
      duration: 5 * 1000
    })
    return Promise.reject(error)
  }
)

export default service
