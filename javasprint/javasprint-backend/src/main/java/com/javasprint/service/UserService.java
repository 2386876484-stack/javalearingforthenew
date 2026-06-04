package com.javasprint.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.javasprint.dto.LoginRequest;
import com.javasprint.dto.LoginResponse;
import com.javasprint.dto.RegisterRequest;
import com.javasprint.entity.User;

/**
 * 用户服务接口
 */
public interface UserService extends IService<User> {

    /**
     * 用户注册
     */
    void register(RegisterRequest request);

    /**
     * 用户登录，返回 Token
     */
    LoginResponse login(LoginRequest request);

    /**
     * 根据ID查询用户
     */
    User getByIdSafe(Long userId);
}
