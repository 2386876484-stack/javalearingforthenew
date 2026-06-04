package com.javasprint.controller;

import com.javasprint.common.Result;
import com.javasprint.dto.CategoryTreeVO;
import com.javasprint.entity.Category;
import com.javasprint.service.CategoryService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 分类控制器
 */
@Tag(name = "分类接口", description = "文章分类管理")
@RestController
@RequestMapping("/api/categories")
@RequiredArgsConstructor
public class CategoryController {

    private final CategoryService categoryService;

    @Operation(summary = "获取分类树")
    @GetMapping
    public Result<List<CategoryTreeVO>> getTree() {
        return Result.ok(categoryService.getCategoryTree());
    }

    @Operation(summary = "获取单个分类")
    @GetMapping("/{id}")
    public Result<Category> getById(@PathVariable Long id) {
        return Result.ok(categoryService.getByIdSafe(id));
    }

    @Operation(summary = "新增分类 (管理员)")
    @PostMapping
    @PreAuthorize("hasRole('ADMIN')")
    public Result<?> create(@RequestBody Category category) {
        categoryService.save(category);
        return Result.ok("创建成功");
    }

    @Operation(summary = "更新分类 (管理员)")
    @PutMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public Result<?> update(@PathVariable Long id, @RequestBody Category category) {
        category.setId(id);
        categoryService.updateById(category);
        return Result.ok("更新成功");
    }

    @Operation(summary = "删除分类 (管理员)")
    @DeleteMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public Result<?> delete(@PathVariable Long id) {
        categoryService.removeById(id);
        return Result.ok("删除成功");
    }
}
