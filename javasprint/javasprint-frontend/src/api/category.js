import request from './request'

/**
 * 分类相关 API
 */
export const categoryApi = {
  /** 获取分类树 */
  getTree() {
    return request.get('/categories')
  }
}
