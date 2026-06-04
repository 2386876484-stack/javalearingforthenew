package com.javasprint.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.javasprint.common.BusinessException;
import com.javasprint.entity.ArticleFavorite;
import com.javasprint.mapper.ArticleFavoriteMapper;
import com.javasprint.service.ArticleFavoriteService;
import org.springframework.stereotype.Service;

import java.util.stream.Collectors;
import java.util.List;

@Service
public class ArticleFavoriteServiceImpl extends ServiceImpl<ArticleFavoriteMapper, ArticleFavorite>
        implements ArticleFavoriteService {

    @Override
    public void favorite(Long userId, Long articleId) {
        Long count = baseMapper.selectCount(
                new LambdaQueryWrapper<ArticleFavorite>()
                        .eq(ArticleFavorite::getUserId, userId)
                        .eq(ArticleFavorite::getArticleId, articleId)
        );
        if (count > 0) {
            throw new BusinessException("已收藏过了");
        }
        ArticleFavorite fav = new ArticleFavorite();
        fav.setUserId(userId);
        fav.setArticleId(articleId);
        baseMapper.insert(fav);
    }

    @Override
    public void unfavorite(Long userId, Long articleId) {
        baseMapper.delete(
                new LambdaQueryWrapper<ArticleFavorite>()
                        .eq(ArticleFavorite::getUserId, userId)
                        .eq(ArticleFavorite::getArticleId, articleId)
        );
    }

    @Override
    public boolean isFavorited(Long userId, Long articleId) {
        return baseMapper.selectCount(
                new LambdaQueryWrapper<ArticleFavorite>()
                        .eq(ArticleFavorite::getUserId, userId)
                        .eq(ArticleFavorite::getArticleId, articleId)
        ) > 0;
    }

    @Override
    public List<Long> getUserFavoriteArticleIds(Long userId) {
        return baseMapper.selectList(
                new LambdaQueryWrapper<ArticleFavorite>()
                        .eq(ArticleFavorite::getUserId, userId)
                        .orderByDesc(ArticleFavorite::getCreatedAt)
        ).stream().map(ArticleFavorite::getArticleId).collect(Collectors.toList());
    }
}
