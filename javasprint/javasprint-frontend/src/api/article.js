import request from './request'

/**
 * 文章相关 API
 */
export const articleApi = {
  /** 分页查询文章 */
  getPage(params) {
    return request.get('/articles', { params })
  },
  /** 文章详情 */
  getById(id) {
    return request.get(`/articles/${id}`)
  },
  /** 新增文章 (管理员) */
  create(data) {
    return request.post('/articles', data)
  },
  /** 更新文章 (管理员) */
  update(id, data) {
    return request.put(`/articles/${id}`, data)
  },
  /** 删除文章 (管理员) */
  remove(id) {
    return request.delete(`/articles/${id}`)
  }
}
