package com.javasprint.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.javasprint.entity.ArticleFavorite;

public interface ArticleFavoriteService extends IService<ArticleFavorite> {

    void favorite(Long userId, Long articleId);
    void unfavorite(Long userId, Long articleId);
    boolean isFavorited(Long userId, Long articleId);

    /** 获取用户收藏的文章ID列表 */
    java.util.List<Long> getUserFavoriteArticleIds(Long userId);
}
