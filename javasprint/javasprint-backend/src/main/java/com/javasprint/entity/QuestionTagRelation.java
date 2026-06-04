package com.javasprint.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

/**
 * 面试题-标签关联实体 (多对多中间表)
 */
@Data
@TableName("question_tag_relation")
public class QuestionTagRelation {

    @TableId(type = IdType.AUTO)
    private Long id;

    /** 面试题ID */
    private Long questionId;

    /** 标签ID */
    private Long tagId;
}
