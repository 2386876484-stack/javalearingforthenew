package com.javasprint.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.javasprint.entity.InterviewQuestion;

import java.util.List;

/**
 * 面试题服务
 */
public interface InterviewQuestionService extends IService<InterviewQuestion> {

    /**
     * 分页查询面试题 (支持标签筛选 + 关键词搜索)
     */
    Page<InterviewQuestion> pageWithTag(Integer page, Integer size, Long tagId, String keyword);

    /**
     * 获取面试题详情 (浏览量+1)
     */
    InterviewQuestion getDetailById(Long id);

    /**
     * 获取面试题关联的标签ID列表
     */
    List<Long> getTagIds(Long questionId);
}
