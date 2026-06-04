package com.javasprint.service;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.javasprint.entity.Article;
import com.javasprint.entity.InterviewQuestion;
import com.javasprint.mapper.ArticleMapper;
import com.javasprint.mapper.InterviewQuestionMapper;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.*;

/**
 * 全局搜索服务: 同时搜索文章和面试题
 */
@Service
@RequiredArgsConstructor
public class SearchService {

    private final ArticleMapper articleMapper;
    private final InterviewQuestionMapper questionMapper;

    public Map<String, Object> search(String keyword, Integer size) {
        Map<String, Object> result = new HashMap<>();

        // 搜索文章
        Page<Article> articlePage = articleMapper.selectPage(
                new Page<>(1, size),
                new LambdaQueryWrapper<Article>()
                        .eq(Article::getStatus, 1)
                        .and(w -> w.like(Article::getTitle, keyword).or().like(Article::getSummary, keyword))
                        .orderByDesc(Article::getCreatedAt)
        );
        result.put("articles", articlePage.getRecords());

        // 搜索面试题
        Page<InterviewQuestion> questionPage = questionMapper.selectPage(
                new Page<>(1, size),
                new LambdaQueryWrapper<InterviewQuestion>()
                        .eq(InterviewQuestion::getStatus, 1)
                        .like(InterviewQuestion::getTitle, keyword)
                        .orderByDesc(InterviewQuestion::getCreatedAt)
        );
        result.put("questions", questionPage.getRecords());

        return result;
    }
}
