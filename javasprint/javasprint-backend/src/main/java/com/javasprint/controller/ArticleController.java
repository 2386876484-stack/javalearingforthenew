package com.javasprint.controller;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.javasprint.common.Result;
import com.javasprint.dto.ArticleListVO;
import com.javasprint.dto.ArticlePageRequest;
import com.javasprint.entity.Article;
import com.javasprint.service.ArticleService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

/**
 * 文章控制器
 */
@Tag(name = "文章接口", description = "文章/课程 CRUD")
@RestController
@RequestMapping("/api/articles")
@RequiredArgsConstructor
public class ArticleController {

    private final ArticleService articleService;

    @Operation(summary = "分页查询文章列表")
    @GetMapping
    public Result<Page<ArticleListVO>> page(ArticlePageRequest request) {
        return Result.ok(articleService.pageWithDetails(request));
    }

    @Operation(summary = "文章详情 (浏览量自动+1)")
    @GetMapping("/{id}")
    public Result<Article> getDetail(@PathVariable Long id) {
        return Result.ok(articleService.getDetailById(id));
    }

    @Operation(summary = "新增文章 (管理员)")
    @PostMapping
    @PreAuthorize("hasRole('ADMIN')")
    public Result<?> create(@RequestBody Article article) {
        articleService.save(article);
        return Result.ok("创建成功");
    }

    @Operation(summary = "更新文章 (管理员)")
    @PutMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public Result<?> update(@PathVariable Long id, @RequestBody Article article) {
        article.setId(id);
        articleService.updateById(article);
        return Result.ok("更新成功");
    }

    @Operation(summary = "删除文章 (管理员)")
    @DeleteMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public Result<?> delete(@PathVariable Long id) {
        articleService.removeById(id);
        return Result.ok("删除成功");
    }
}
