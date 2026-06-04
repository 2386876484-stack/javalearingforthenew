package com.javasprint.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.javasprint.dto.ArticleListVO;
import com.javasprint.dto.ArticlePageRequest;
import com.javasprint.entity.Article;

/**
 * 文章服务接口
 */
public interface ArticleService extends IService<Article> {

    /**
     * 分页查询文章列表 (含分类名和作者名)
     */
    Page<ArticleListVO> pageWithDetails(ArticlePageRequest request);

    /**
     * 根据ID获取文章详情 (浏览量+1)
     */
    Article getDetailById(Long id);
}
