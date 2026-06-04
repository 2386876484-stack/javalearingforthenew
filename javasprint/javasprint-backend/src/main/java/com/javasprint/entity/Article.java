package com.javasprint.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.time.LocalDateTime;

/**
 * 文章/课程实体
 */
@Data
@TableName("article")
public class Article {

    @TableId(type = IdType.AUTO)
    private Long id;

    /** 文章标题 */
    private String title;

    /** 摘要 */
    private String summary;

    /** 正文(Markdown) */
    private String content;

    /** 封面图URL */
    private String coverUrl;

    /** 所属分类ID */
    private Long categoryId;

    /** 作者ID */
    private Long authorId;

    /** 浏览量 */
    private Integer viewCount;

    /** 点赞数 */
    private Integer likeCount;

    /** 状态: 0-草稿, 1-已发布 */
    private Integer status;

    /** 是否推荐: 0-否, 1-是 */
    private Integer isRecommended;

    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createdAt;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updatedAt;
}
