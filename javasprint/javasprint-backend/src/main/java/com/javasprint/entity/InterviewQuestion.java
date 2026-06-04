package com.javasprint.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.time.LocalDateTime;

/**
 * 面试题实体
 */
@Data
@TableName("interview_question")
public class InterviewQuestion {

    @TableId(type = IdType.AUTO)
    private Long id;

    /** 面试题标题 */
    private String title;

    /** 答案解析(Markdown) */
    private String answer;

    /** 难度: 1-简单, 2-中等, 3-困难 */
    private Integer difficulty;

    /** 浏览量 */
    private Integer viewCount;

    /** 状态: 0-草稿, 1-已发布 */
    private Integer status;

    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createdAt;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updatedAt;
}
