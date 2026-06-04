package com.javasprint.controller;

import com.javasprint.common.Result;
import com.javasprint.entity.User;
import com.javasprint.service.UserService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;

/**
 * 用户控制器
 */
@Tag(name = "用户接口", description = "获取用户信息")
@RestController
@RequestMapping("/api/user")
@RequiredArgsConstructor
public class UserController {

    private final UserService userService;

    @Operation(summary = "获取当前登录用户信息")
    @GetMapping("/me")
    public Result<User> currentUser(Authentication authentication) {
        if (authentication == null) {
            return Result.unauthorized("未登录");
        }
        Long userId = (Long) authentication.getPrincipal();
        User user = userService.getByIdSafe(userId);
        // 脱敏: 不返回密码
        user.setPassword(null);
        return Result.ok(user);
    }
}
