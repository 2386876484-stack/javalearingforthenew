package com.javasprint.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.javasprint.common.BusinessException;
import com.javasprint.entity.InterviewQuestion;
import com.javasprint.entity.QuestionTagRelation;
import com.javasprint.mapper.InterviewQuestionMapper;
import com.javasprint.mapper.QuestionTagRelationMapper;
import com.javasprint.service.InterviewQuestionService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class InterviewQuestionServiceImpl extends ServiceImpl<InterviewQuestionMapper, InterviewQuestion>
        implements InterviewQuestionService {

    private final QuestionTagRelationMapper relationMapper;

    @Override
    public Page<InterviewQuestion> pageWithTag(Integer pageNum, Integer pageSize, Long tagId, String keyword) {
        LambdaQueryWrapper<InterviewQuestion> wrapper = new LambdaQueryWrapper<InterviewQuestion>()
                .eq(InterviewQuestion::getStatus, 1)
                .orderByDesc(InterviewQuestion::getCreatedAt);

        // 标签筛选: 先查关联表获取 questionId 列表
        if (tagId != null && tagId > 0) {
            List<Long> questionIds = relationMapper.selectList(
                    new LambdaQueryWrapper<QuestionTagRelation>().eq(QuestionTagRelation::getTagId, tagId)
            ).stream().map(QuestionTagRelation::getQuestionId).collect(Collectors.toList());

            if (questionIds.isEmpty()) {
                return new Page<>(pageNum, pageSize, 0);
            }
            wrapper.in(InterviewQuestion::getId, questionIds);
        }

        // 关键词搜索
        if (StringUtils.hasText(keyword)) {
            wrapper.like(InterviewQuestion::getTitle, keyword);
        }

        return baseMapper.selectPage(new Page<>(pageNum, pageSize), wrapper);
    }

    @Override
    public InterviewQuestion getDetailById(Long id) {
        InterviewQuestion question = baseMapper.selectById(id);
        if (question == null || question.getStatus() == 0) {
            throw new BusinessException(404, "面试题不存在");
        }
        InterviewQuestion update = new InterviewQuestion();
        update.setId(id);
        update.setViewCount(question.getViewCount() + 1);
        baseMapper.updateById(update);
        question.setViewCount(question.getViewCount() + 1);
        return question;
    }

    @Override
    public List<Long> getTagIds(Long questionId) {
        return relationMapper.selectList(
                new LambdaQueryWrapper<QuestionTagRelation>().eq(QuestionTagRelation::getQuestionId, questionId)
        ).stream().map(QuestionTagRelation::getTagId).collect(Collectors.toList());
    }
}
