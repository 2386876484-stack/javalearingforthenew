package com.javasprint.controller;

import com.javasprint.common.Result;
import com.javasprint.service.ArticleFavoriteService;
import com.javasprint.service.ArticleService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.stream.Collectors;

@Tag(name = "收藏接口")
@RestController
@RequestMapping("/api/favorites")
@RequiredArgsConstructor
public class FavoriteController {

    private final ArticleFavoriteService favoriteService;
    private final ArticleService articleService;

    @Operation(summary = "获取我的收藏列表")
    @GetMapping
    public Result<?> myFavorites(Authentication authentication) {
        Long userId = (Long) authentication.getPrincipal();
        List<Long> ids = favoriteService.getUserFavoriteArticleIds(userId);
        if (ids.isEmpty()) return Result.ok(List.of());
        return Result.ok(articleService.listByIds(ids));
    }

    @Operation(summary = "收藏文章")
    @PostMapping("/{articleId}")
    public Result<?> favorite(Authentication authentication, @PathVariable Long articleId) {
        Long userId = (Long) authentication.getPrincipal();
        favoriteService.favorite(userId, articleId);
        return Result.ok("收藏成功");
    }

    @Operation(summary = "取消收藏")
    @DeleteMapping("/{articleId}")
    public Result<?> unfavorite(Authentication authentication, @PathVariable Long articleId) {
        Long userId = (Long) authentication.getPrincipal();
        favoriteService.unfavorite(userId, articleId);
        return Result.ok("已取消收藏");
    }

    @Operation(summary = "检查是否已收藏")
    @GetMapping("/check/{articleId}")
    public Result<Boolean> check(Authentication authentication, @PathVariable Long articleId) {
        Long userId = (Long) authentication.getPrincipal();
        return Result.ok(favoriteService.isFavorited(userId, articleId));
    }
}
