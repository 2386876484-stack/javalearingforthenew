package com.javasprint.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.time.LocalDateTime;

/**
 * 学习进度实体
 */
@Data
@TableName("learning_progress")
public class LearningProgress {

    @TableId(type = IdType.AUTO)
    private Long id;

    /** 用户ID */
    private Long userId;

    /** 文章ID */
    private Long articleId;

    /** 项目ID */
    private Long projectId;

    /** 学习路径节点ID */
    private Long nodeId;

    /** 进度类型: ARTICLE / PROJECT / PATH_NODE */
    private String progressType;

    /** 状态: 0-未开始, 1-学习中, 2-已完成 */
    private Integer status;

    /** 完成时间 */
    private LocalDateTime completedAt;

    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createdAt;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updatedAt;
}
