package com.javasprint.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.time.LocalDateTime;

/**
 * 学习路径节点实体
 */
@Data
@TableName("learning_path_node")
public class LearningPathNode {

    @TableId(type = IdType.AUTO)
    private Long id;

    /** 节点名称 */
    private String name;

    /** 节点描述 */
    private String description;

    /** 图标标识 */
    private String icon;

    /** 阶段: 1-Java基础, 2-SpringBoot, 3-微服务, 4-容器化, 5-性能调优 */
    private Integer phase;

    /** 排序序号 */
    private Integer sortOrder;

    /** 状态: 0-禁用, 1-启用 */
    private Integer status;

    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createdAt;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updatedAt;
}
