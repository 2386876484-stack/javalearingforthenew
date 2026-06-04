package com.javasprint.dto;

import lombok.Data;

/**
 * 文章分页查询请求
 */
@Data
public class ArticlePageRequest {

    /** 当前页, 默认1 */
    private Integer page = 1;

    /** 每页条数, 默认10 */
    private Integer size = 10;

    /** 分类ID筛选 (可选) */
    private Long categoryId;

    /** 搜索关键词 (可选, 匹配标题和摘要) */
    private String keyword;
}
