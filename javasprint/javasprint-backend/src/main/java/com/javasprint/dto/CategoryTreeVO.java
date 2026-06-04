package com.javasprint.dto;

import lombok.Data;
import java.util.List;

/**
 * 分类树形结构 VO (含子分类)
 */
@Data
public class CategoryTreeVO {

    private Long id;
    private String name;
    private String icon;
    private String description;
    private Integer sortOrder;
    private Long parentId;

    /** 子分类列表 */
    private List<CategoryTreeVO> children;
}
