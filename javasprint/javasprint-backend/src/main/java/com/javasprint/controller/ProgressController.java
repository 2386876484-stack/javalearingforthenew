package com.javasprint.controller;

import com.javasprint.common.Result;
import com.javasprint.service.LearningProgressService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@Tag(name = "学习进度接口")
@RestController
@RequestMapping("/api/progress")
@RequiredArgsConstructor
public class ProgressController {

    private final LearningProgressService progressService;

    @Operation(summary = "标记学习进度")
    @PostMapping
    public Result<?> mark(Authentication authentication,
                          @RequestParam String progressType,
                          @RequestParam Long targetId,
                          @RequestParam Integer status) {
        Long userId = (Long) authentication.getPrincipal();
        progressService.markProgress(userId, progressType, targetId, status);
        return Result.ok("标记成功");
    }

    @Operation(summary = "获取当前用户进度统计")
    @GetMapping("/stats")
    public Result<Map<String, Map<String, Long>>> stats(Authentication authentication) {
        Long userId = (Long) authentication.getPrincipal();
        return Result.ok(progressService.getProgressStats(userId));
    }

    @Operation(summary = "获取当前用户所有进度记录(用于页面状态回显)")
    @GetMapping("/list")
    public Result<?> list(Authentication authentication) {
        Long userId = (Long) authentication.getPrincipal();
        return Result.ok(progressService.getUserProgress(userId));
    }
}
