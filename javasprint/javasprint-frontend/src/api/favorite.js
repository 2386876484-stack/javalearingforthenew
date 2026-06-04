import request from './request'

export const favoriteApi = {
  getMyList() { return request.get('/favorites') },
  add(articleId) { return request.post(`/favorites/${articleId}`) },
  remove(articleId) { return request.delete(`/favorites/${articleId}`) },
  check(articleId) { return request.get(`/favorites/check/${articleId}`) }
}
