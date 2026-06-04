import request from './request'

export const progressApi = {
  mark(params) { return request.post('/progress', null, { params }) },
  getStats() { return request.get('/progress/stats') },
  getList() { return request.get('/progress/list') }
}
