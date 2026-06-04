import request from './request'

export const projectApi = {
  getList() { return request.get('/projects') },
  getById(id) { return request.get(`/projects/${id}`) }
}
