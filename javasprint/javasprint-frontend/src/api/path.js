import request from './request'

export const pathApi = {
  getNodes() { return request.get('/path/nodes') }
}
