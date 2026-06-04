package com.javasprint.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.time.LocalDateTime;

/**
 * 项目实战实体
 */
@Data
@TableName("project")
public class Project {

    @TableId(type = IdType.AUTO)
    private Long id;

    /** 项目名称 */
    private String name;

    /** 项目简述 */
    private String summary;

    /** 业务背景(Markdown) */
    private String description;

    /** 技术方案(Markdown) */
    private String techSolution;

    /** 核心代码讲解(Markdown) */
    private String coreCode;

    /** 简历书写建议(Markdown) */
    private String resumeTips;

    /** 封面图URL */
    private String coverUrl;

    /** 难度: 1-初级, 2-中级, 3-高级 */
    private Integer difficulty;

    /** 技术标签(逗号分隔) */
    private String techTags;

    /** 排序序号 */
    private Integer sortOrder;

    /** 状态: 0-草稿, 1-已发布 */
    private Integer status;

    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createdAt;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updatedAt;
}
