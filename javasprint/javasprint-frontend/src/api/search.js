import request from './request'

export const searchApi = {
  search(params) { return request.get('/search', { params }) }
}
