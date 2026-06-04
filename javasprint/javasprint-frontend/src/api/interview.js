import request from './request'

export const interviewApi = {
  getTags() { return request.get('/interview/tags') },
  getQuestions(params) { return request.get('/interview/questions', { params }) },
  getQuestionDetail(id) { return request.get(`/interview/questions/${id}`) }
}
