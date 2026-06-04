package com.javasprint.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.javasprint.common.BusinessException;
import com.javasprint.dto.ArticleListVO;
import com.javasprint.dto.ArticlePageRequest;
import com.javasprint.entity.Article;
import com.javasprint.entity.Category;
import com.javasprint.entity.User;
import com.javasprint.mapper.ArticleMapper;
import com.javasprint.mapper.CategoryMapper;
import com.javasprint.mapper.UserMapper;
import com.javasprint.service.ArticleService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.util.*;
import java.util.stream.Collectors;

/**
 * 文章服务实现
 */
@Service
@RequiredArgsConstructor
public class ArticleServiceImpl extends ServiceImpl<ArticleMapper, Article> implements ArticleService {

    private final CategoryMapper categoryMapper;
    private final UserMapper userMapper;

    @Override
    public Page<ArticleListVO> pageWithDetails(ArticlePageRequest request) {
        // 1. 构建查询条件
        LambdaQueryWrapper<Article> wrapper = new LambdaQueryWrapper<Article>()
                .eq(Article::getStatus, 1)  // 只查已发布
                .orderByDesc(Article::getCreatedAt);

        // 分类筛选
        if (request.getCategoryId() != null && request.getCategoryId() > 0) {
            wrapper.eq(Article::getCategoryId, request.getCategoryId());
        }
        // 关键词搜索: 模糊匹配标题和摘要
        if (StringUtils.hasText(request.getKeyword())) {
            wrapper.and(w -> w
                    .like(Article::getTitle, request.getKeyword())
                    .or()
                    .like(Article::getSummary, request.getKeyword())
            );
        }

        // 2. 分页查询
        Page<Article> page = new Page<>(request.getPage(), request.getSize());
        Page<Article> articlePage = baseMapper.selectPage(page, wrapper);

        // 3. 批量获取关联数据 (空列表直接给空 Map, 避免 IN () 语法错误)
        List<Long> categoryIds = articlePage.getRecords().stream()
                .map(Article::getCategoryId).distinct().collect(Collectors.toList());
        List<Long> authorIds = articlePage.getRecords().stream()
                .map(Article::getAuthorId).distinct().collect(Collectors.toList());

        Map<Long, String> categoryMap = categoryIds.isEmpty()
                ? Collections.emptyMap()
                : categoryMapper.selectBatchIds(categoryIds).stream()
                        .collect(Collectors.toMap(Category::getId, Category::getName));
        Map<Long, String> authorMap = authorIds.isEmpty()
                ? Collections.emptyMap()
                : userMapper.selectBatchIds(authorIds).stream()
                        .collect(Collectors.toMap(User::getId, User::getNickname));

        // 4. 转换为 VO
        Page<ArticleListVO> voPage = new Page<>(request.getPage(), request.getSize(), articlePage.getTotal());
        List<ArticleListVO> voList = articlePage.getRecords().stream().map(article -> {
            ArticleListVO vo = new ArticleListVO();
            vo.setId(article.getId());
            vo.setTitle(article.getTitle());
            vo.setSummary(article.getSummary());
            vo.setCoverUrl(article.getCoverUrl());
            vo.setCategoryId(article.getCategoryId());
            vo.setCategoryName(categoryMap.getOrDefault(article.getCategoryId(), "未分类"));
            vo.setAuthorId(article.getAuthorId());
            vo.setAuthorName(authorMap.getOrDefault(article.getAuthorId(), "未知"));
            vo.setViewCount(article.getViewCount());
            vo.setLikeCount(article.getLikeCount());
            vo.setIsRecommended(article.getIsRecommended());
            vo.setCreatedAt(article.getCreatedAt());
            return vo;
        }).collect(Collectors.toList());

        voPage.setRecords(voList);
        return voPage;
    }

    @Override
    public Article getDetailById(Long id) {
        Article article = baseMapper.selectById(id);
        if (article == null || article.getStatus() == 0) {
            throw new BusinessException(404, "文章不存在");
        }
        // 浏览量 +1, 使用 updateById 避免全量更新
        Article update = new Article();
        update.setId(id);
        update.setViewCount(article.getViewCount() + 1);
        baseMapper.updateById(update);
        // 返回更新前浏览量(前端可直接展示)
        article.setViewCount(article.getViewCount() + 1);
        return article;
    }
}
