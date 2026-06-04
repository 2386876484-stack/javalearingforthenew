-- ============================================================
-- JavaSprint 数据库初始化脚本
-- 适用: MySQL 8.0+
-- 字符集: utf8mb4
-- ============================================================

CREATE DATABASE IF NOT EXISTS javasprint
    DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_unicode_ci;

USE javasprint;

-- ============================================================
-- 1. 用户表
-- ============================================================
CREATE TABLE IF NOT EXISTS `user` (
    `id`            BIGINT          NOT NULL AUTO_INCREMENT  COMMENT '用户ID',
    `username`      VARCHAR(50)     NOT NULL                 COMMENT '用户名',
    `password`      VARCHAR(255)    NOT NULL                 COMMENT '密码(BCrypt加密)',
    `email`         VARCHAR(100)    DEFAULT NULL             COMMENT '邮箱',
    `nickname`      VARCHAR(50)     DEFAULT NULL             COMMENT '昵称',
    `avatar_url`    VARCHAR(255)    DEFAULT NULL             COMMENT '头像URL',
    `role`          VARCHAR(20)     NOT NULL DEFAULT 'USER'  COMMENT '角色: USER-普通用户, ADMIN-管理员',
    `status`        TINYINT         NOT NULL DEFAULT 1       COMMENT '状态: 0-禁用, 1-正常',
    `created_at`    DATETIME        NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `updated_at`    DATETIME        NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_username` (`username`),
    UNIQUE KEY `uk_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户表';

-- ============================================================
-- 2. 分类表 (支持两级分类, parent_id=0 表示一级分类)
-- ============================================================
CREATE TABLE IF NOT EXISTS `category` (
    `id`            BIGINT          NOT NULL AUTO_INCREMENT  COMMENT '分类ID',
    `name`          VARCHAR(50)     NOT NULL                 COMMENT '分类名称',
    `parent_id`     BIGINT          NOT NULL DEFAULT 0       COMMENT '父分类ID, 0表示顶级分类',
    `sort_order`    INT             NOT NULL DEFAULT 0       COMMENT '排序序号',
    `icon`          VARCHAR(50)     DEFAULT NULL             COMMENT '图标标识',
    `description`   VARCHAR(255)    DEFAULT NULL             COMMENT '分类描述',
    `created_at`    DATETIME        NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `updated_at`    DATETIME        NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    KEY `idx_parent_id` (`parent_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='分类表';

-- ============================================================
-- 3. 文章表 (课程/文章的主体内容)
-- ============================================================
CREATE TABLE IF NOT EXISTS `article` (
    `id`            BIGINT          NOT NULL AUTO_INCREMENT  COMMENT '文章ID',
    `title`         VARCHAR(200)    NOT NULL                 COMMENT '文章标题',
    `summary`       VARCHAR(500)    DEFAULT NULL             COMMENT '摘要',
    `content`       MEDIUMTEXT      DEFAULT NULL             COMMENT '正文(Markdown格式)',
    `cover_url`     VARCHAR(255)    DEFAULT NULL             COMMENT '封面图URL',
    `category_id`   BIGINT          NOT NULL                 COMMENT '所属分类ID',
    `author_id`     BIGINT          NOT NULL                 COMMENT '作者ID(关联user表)',
    `view_count`    INT             NOT NULL DEFAULT 0       COMMENT '浏览量',
    `like_count`    INT             NOT NULL DEFAULT 0       COMMENT '点赞数',
    `status`        TINYINT         NOT NULL DEFAULT 1       COMMENT '状态: 0-草稿, 1-已发布',
    `is_recommended` TINYINT        NOT NULL DEFAULT 0       COMMENT '是否推荐: 0-否, 1-是',
    `created_at`    DATETIME        NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `updated_at`    DATETIME        NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    KEY `idx_category_id` (`category_id`),
    KEY `idx_author_id` (`author_id`),
    KEY `idx_status` (`status`),
    KEY `idx_created_at` (`created_at`),
    FULLTEXT KEY `ft_title_summary` (`title`, `summary`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='文章表';

-- ============================================================
-- 4. 文章收藏表
-- ============================================================
CREATE TABLE IF NOT EXISTS `article_favorite` (
    `id`            BIGINT          NOT NULL AUTO_INCREMENT  COMMENT '收藏ID',
    `user_id`       BIGINT          NOT NULL                 COMMENT '用户ID',
    `article_id`    BIGINT          NOT NULL                 COMMENT '文章ID',
    `created_at`    DATETIME        NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '收藏时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_article` (`user_id`, `article_id`),
    KEY `idx_article_id` (`article_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='文章收藏表';

-- ============================================================
-- 5. 项目实战表
-- ============================================================
CREATE TABLE IF NOT EXISTS `project` (
    `id`                BIGINT          NOT NULL AUTO_INCREMENT  COMMENT '项目ID',
    `name`              VARCHAR(100)    NOT NULL                 COMMENT '项目名称',
    `summary`           VARCHAR(500)    DEFAULT NULL             COMMENT '项目简述',
    `description`       MEDIUMTEXT      DEFAULT NULL             COMMENT '业务背景(Markdown)',
    `tech_solution`     MEDIUMTEXT      DEFAULT NULL             COMMENT '技术方案(Markdown)',
    `core_code`         MEDIUMTEXT      DEFAULT NULL             COMMENT '核心代码讲解(Markdown)',
    `resume_tips`       MEDIUMTEXT      DEFAULT NULL             COMMENT '简历书写建议(Markdown)',
    `cover_url`         VARCHAR(255)    DEFAULT NULL             COMMENT '封面图URL',
    `difficulty`        TINYINT         NOT NULL DEFAULT 2       COMMENT '难度: 1-初级, 2-中级, 3-高级',
    `tech_tags`         VARCHAR(500)    DEFAULT NULL             COMMENT '技术标签(逗号分隔)',
    `sort_order`        INT             NOT NULL DEFAULT 0       COMMENT '排序序号',
    `status`            TINYINT         NOT NULL DEFAULT 1       COMMENT '状态: 0-草稿, 1-已发布',
    `created_at`        DATETIME        NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `updated_at`        DATETIME        NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='项目实战表';

-- ============================================================
-- 6. 面试题表
-- ============================================================
CREATE TABLE IF NOT EXISTS `interview_question` (
    `id`            BIGINT          NOT NULL AUTO_INCREMENT  COMMENT '面试题ID',
    `title`         VARCHAR(200)    NOT NULL                 COMMENT '面试题标题',
    `answer`        MEDIUMTEXT      DEFAULT NULL             COMMENT '答案解析(Markdown)',
    `difficulty`    TINYINT         NOT NULL DEFAULT 2       COMMENT '难度: 1-简单, 2-中等, 3-困难',
    `view_count`    INT             NOT NULL DEFAULT 0       COMMENT '浏览量',
    `status`        TINYINT         NOT NULL DEFAULT 1       COMMENT '状态: 0-草稿, 1-已发布',
    `created_at`    DATETIME        NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `updated_at`    DATETIME        NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    KEY `idx_difficulty` (`difficulty`),
    KEY `idx_status` (`status`),
    FULLTEXT KEY `ft_title` (`title`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='面试题表';

-- ============================================================
-- 7. 面试标签表
-- ============================================================
CREATE TABLE IF NOT EXISTS `interview_tag` (
    `id`            BIGINT          NOT NULL AUTO_INCREMENT  COMMENT '标签ID',
    `name`          VARCHAR(50)     NOT NULL                 COMMENT '标签名称',
    `created_at`    DATETIME        NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='面试标签表';

-- ============================================================
-- 8. 面试题-标签关联表 (多对多)
-- ============================================================
CREATE TABLE IF NOT EXISTS `question_tag_relation` (
    `id`            BIGINT          NOT NULL AUTO_INCREMENT  COMMENT '关联ID',
    `question_id`   BIGINT          NOT NULL                 COMMENT '面试题ID',
    `tag_id`        BIGINT          NOT NULL                 COMMENT '标签ID',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_question_tag` (`question_id`, `tag_id`),
    KEY `idx_tag_id` (`tag_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='面试题-标签关联表';

-- ============================================================
-- 9. 学习路径节点表 (时间线节点)
-- ============================================================
CREATE TABLE IF NOT EXISTS `learning_path_node` (
    `id`            BIGINT          NOT NULL AUTO_INCREMENT  COMMENT '节点ID',
    `name`          VARCHAR(100)    NOT NULL                 COMMENT '节点名称',
    `description`   VARCHAR(500)    DEFAULT NULL             COMMENT '节点描述',
    `icon`          VARCHAR(50)     DEFAULT NULL             COMMENT '图标标识',
    `phase`         INT             NOT NULL                 COMMENT '阶段: 1-Java基础, 2-SpringBoot, 3-微服务, 4-容器化, 5-性能调优',
    `sort_order`    INT             NOT NULL DEFAULT 0       COMMENT '排序序号',
    `status`        TINYINT         NOT NULL DEFAULT 1       COMMENT '状态: 0-禁用, 1-启用',
    `created_at`    DATETIME        NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `updated_at`    DATETIME        NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    KEY `idx_phase` (`phase`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='学习路径节点表';

-- ============================================================
-- 10. 学习进度表 (用户追踪)
-- ============================================================
CREATE TABLE IF NOT EXISTS `learning_progress` (
    `id`                BIGINT      NOT NULL AUTO_INCREMENT  COMMENT '进度ID',
    `user_id`           BIGINT      NOT NULL                 COMMENT '用户ID',
    `article_id`        BIGINT      DEFAULT NULL             COMMENT '文章ID',
    `project_id`        BIGINT      DEFAULT NULL             COMMENT '项目ID',
    `node_id`           BIGINT      DEFAULT NULL             COMMENT '学习路径节点ID',
    `progress_type`     VARCHAR(20) NOT NULL                 COMMENT '进度类型: ARTICLE, PROJECT, PATH_NODE',
    `status`            TINYINT     NOT NULL DEFAULT 0       COMMENT '状态: 0-未开始, 1-学习中, 2-已完成',
    `completed_at`      DATETIME    DEFAULT NULL             COMMENT '完成时间',
    `created_at`        DATETIME    NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `updated_at`        DATETIME    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_type_article` (`user_id`, `progress_type`, `article_id`),
    UNIQUE KEY `uk_user_type_project` (`user_id`, `progress_type`, `project_id`),
    UNIQUE KEY `uk_user_type_node` (`user_id`, `progress_type`, `node_id`),
    KEY `idx_user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='学习进度表';

-- ============================================================
-- 初始数据: 分类
-- ============================================================
INSERT INTO `category` (`name`, `parent_id`, `sort_order`, `icon`, `description`) VALUES
('Java核心',       0, 1, 'java',       'Java基础、集合、并发、JVM'),
('Spring全家桶',   0, 2, 'spring',     'Spring Boot、Spring Cloud、Spring Security'),
('MySQL优化',      0, 3, 'mysql',      '索引优化、SQL调优、分库分表'),
('Redis',          0, 4, 'redis',      '缓存策略、分布式锁、集群方案'),
('消息队列',       0, 5, 'mq',         'RabbitMQ、Kafka、RocketMQ'),
('分布式',         0, 6, 'distributed','分布式事务、服务治理、注册中心'),
('Docker/K8s',     0, 7, 'docker',     '容器化部署、K8s编排、CI/CD'),
('面试突击',       0, 8, 'interview',  '高频面试题、真题解析');

-- ============================================================
-- 初始数据: 学习路径节点
-- ============================================================
INSERT INTO `learning_path_node` (`name`, `description`, `icon`, `phase`, `sort_order`) VALUES
-- 阶段1: Java基础
('Java面向对象',    '深入理解封装、继承、多态，掌握设计模式',     'java',     1, 1),
('集合框架',        'HashMap、ConcurrentHashMap 源码分析',       'java',     1, 2),
('并发编程',        'synchronized、AQS、线程池核心原理',         'java',     1, 3),
('JVM调优',         '内存模型、GC算法、性能监控与调优',           'java',     1, 4),
-- 阶段2: Spring Boot
('Spring Boot核心', '自动配置原理、起步依赖、Actuator监控',      'spring',   2, 1),
('Spring Security', '认证授权流程、OAuth2、JWT实战',             'spring',   2, 2),
('MyBatis-Plus',    'ORM映射、分页插件、代码生成器',             'spring',   2, 3),
-- 阶段3: 微服务
('Spring Cloud',    '服务注册发现、配置中心、网关',               'cloud',    3, 1),
('RPC与通信',       'Feign、Dubbo、gRPC对比与实践',              'cloud',    3, 2),
('分布式事务',      'Seata、TCC、最终一致性方案',                 'cloud',    3, 3),
-- 阶段4: 容器化
('Docker入门',      'Dockerfile、镜像构建、Compose编排',         'docker',   4, 1),
('Kubernetes',      'Pod、Service、Deployment核心概念',          'docker',   4, 2),
('CI/CD流水线',     'Jenkins/GitHub Actions 自动化部署',         'docker',   4, 3),
-- 阶段5: 性能调优
('性能诊断',        'Arthas、JProfiler 问题定位',                'perf',     5, 1),
('MySQL调优',       '慢SQL分析、索引设计、读写分离',             'perf',     5, 2),
('缓存架构',        '多级缓存、缓存击穿/穿透/雪崩解决方案',       'perf',     5, 3);

-- ============================================================
-- 初始数据: 面试标签
-- ============================================================
INSERT INTO `interview_tag` (`name`) VALUES
('Java基础'), ('集合'), ('并发编程'), ('JVM'),
('Spring Boot'), ('Spring Cloud'), ('MyBatis'),
('MySQL'), ('Redis'), ('消息队列'),
('分布式'), ('Docker'), ('Kubernetes'),
('设计模式'), ('算法'), ('系统设计');
