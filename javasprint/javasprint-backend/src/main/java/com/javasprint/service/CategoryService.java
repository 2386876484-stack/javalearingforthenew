package com.javasprint.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.javasprint.dto.CategoryTreeVO;
import com.javasprint.entity.Category;

import java.util.List;

/**
 * 分类服务接口
 */
public interface CategoryService extends IService<Category> {

    /**
     * 获取分类树 (两级: 父分类 -> 子分类)
     */
    List<CategoryTreeVO> getCategoryTree();

    /**
     * 根据ID安全获取分类
     */
    Category getByIdSafe(Long id);
}
