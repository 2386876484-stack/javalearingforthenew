package com.javasprint.dto;

import lombok.Data;
import java.time.LocalDateTime;

/**
 * 文章列表 VO (含分类名称和作者昵称)
 */
@Data
public class ArticleListVO {

    private Long id;
    private String title;
    private String summary;
    private String coverUrl;
    private Long categoryId;
    private String categoryName;
    private Long authorId;
    private String authorName;
    private Integer viewCount;
    private Integer likeCount;
    private Integer isRecommended;
    private LocalDateTime createdAt;
}
