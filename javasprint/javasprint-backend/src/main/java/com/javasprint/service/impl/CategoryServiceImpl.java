package com.javasprint.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.javasprint.common.BusinessException;
import com.javasprint.dto.CategoryTreeVO;
import com.javasprint.entity.Category;
import com.javasprint.mapper.CategoryMapper;
import com.javasprint.service.CategoryService;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

/**
 * 分类服务实现
 */
@Service
public class CategoryServiceImpl extends ServiceImpl<CategoryMapper, Category> implements CategoryService {

    @Override
    public List<CategoryTreeVO> getCategoryTree() {
        // 1. 查询所有分类, 按排序字段升序
        List<Category> allCategories = baseMapper.selectList(
                new LambdaQueryWrapper<Category>().orderByAsc(Category::getSortOrder)
        );

        // 2. 分离父分类和子分类
        List<Category> parents = allCategories.stream()
                .filter(c -> c.getParentId() == 0)
                .collect(Collectors.toList());

        Map<Long, List<Category>> childrenMap = allCategories.stream()
                .filter(c -> c.getParentId() != 0)
                .collect(Collectors.groupingBy(Category::getParentId));

        // 3. 组装树形结构
        List<CategoryTreeVO> tree = new ArrayList<>();
        for (Category parent : parents) {
            CategoryTreeVO parentVO = toTreeVO(parent);
            List<Category> children = childrenMap.getOrDefault(parent.getId(), new ArrayList<>());
            parentVO.setChildren(children.stream().map(this::toTreeVO).collect(Collectors.toList()));
            tree.add(parentVO);
        }

        return tree;
    }

    @Override
    public Category getByIdSafe(Long id) {
        Category category = baseMapper.selectById(id);
        if (category == null) {
            throw new BusinessException(404, "分类不存在");
        }
        return category;
    }

    private CategoryTreeVO toTreeVO(Category category) {
        CategoryTreeVO vo = new CategoryTreeVO();
        vo.setId(category.getId());
        vo.setName(category.getName());
        vo.setIcon(category.getIcon());
        vo.setDescription(category.getDescription());
        vo.setSortOrder(category.getSortOrder());
        vo.setParentId(category.getParentId());
        return vo;
    }
}
