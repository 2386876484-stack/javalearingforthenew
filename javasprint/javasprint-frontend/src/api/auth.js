import request from './request'

/**
 * 认证相关 API
 */
export const authApi = {
  /** 注册 */
  register(data) {
    return request.post('/auth/register', data)
  },
  /** 登录 */
  login(data) {
    return request.post('/auth/login', data)
  },
  /** 获取当前用户信息 */
  getMe() {
    return request.get('/user/me')
  }
}
