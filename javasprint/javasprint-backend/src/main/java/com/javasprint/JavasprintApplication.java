package com.javasprint;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/**
 * JavaSprint 后端启动类
 */
@SpringBootApplication
@MapperScan("com.javasprint.mapper")
public class JavasprintApplication {

    public static void main(String[] args) {
        SpringApplication.run(JavasprintApplication.class, args);
        System.out.println("========================================");
        System.out.println("  JavaSprint 后端服务启动成功！");
        System.out.println("  API 文档: http://localhost:8080/doc.html");
        System.out.println("========================================");
    }
}
