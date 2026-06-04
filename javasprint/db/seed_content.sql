-- ============================================================
-- JavaSprint 种子数据
-- 使用: mysql -u chenxien -pchenxien123 < seed.sql
-- ============================================================

USE javasprint;

-- 清理旧种子数据 (保留分类和学习路径初始数据)
DELETE FROM question_tag_relation;
DELETE FROM interview_question;
DELETE FROM article;
DELETE FROM project;

-- ============================================================
-- 文章 (author_id=1, 请确保已注册用户)
-- ============================================================
INSERT INTO article (title, summary, content, category_id, author_id, status, is_recommended, created_at) VALUES

-- Java核心
('HashMap 底层原理与 JDK8 优化',
 '深入理解 HashMap 的数据结构、哈希冲突解决方案以及 JDK8 引入的红黑树优化。',
 '## HashMap 底层结构\n\nHashMap 是 Java 中最常用的 Map 实现。\n\n### 数据结构\n\nJDK7: **数组 + 链表**\nJDK8: **数组 + 链表 + 红黑树**\n\n### 哈希冲突\n\n采用**链地址法**解决: 冲突元素追加到链表尾部，链表长度 >= 8 且数组长度 >= 64 时转为红黑树，查询从 O(n) 降到 O(log n)。\n\n### 扩容机制\n\n- 默认容量 16，负载因子 0.75\n- 扩容时容量翻倍，重新分配元素\n- JDK8 优化了 rehash 算法\n\n> **面试重点**: 为什么用红黑树而不是 AVL 树？因为红黑树插入效率更高，适合频繁插入的场景。',
 1, 1, 1, 1, '2024-01-15 10:00:00'),

('Java 并发编程: synchronized 锁升级全过程',
 '详解 synchronized 从偏向锁到重量级锁的升级路径，以及锁消除、锁粗化等 JVM 优化策略。',
 '## synchronized 锁升级机制\n\nJDK6 之后，synchronized 引入了**锁升级**机制。\n\n### 四种状态\n\n| 状态 | 场景 | 开销 |\n|------|------|------|\n| 无锁 | 无竞争 | 无 |\n| 偏向锁 | 单线程反复获取 | 极低 |\n| 轻量级锁 | 交替执行 | CAS |\n| 重量级锁 | 竞争激烈 | 系统调用 |\n\n### 升级路径: 偏向锁 → 轻量级锁 → 重量级锁 (不可降级)\n\n### 对象头 Mark Word\n\n偏向锁记录 Thread ID + Epoch，轻量锁记录指向栈中锁记录的指针，重量锁记录指向互斥量指针。\n\n> **实战建议**: 尽量减少 synchronized 块的范围，避免锁嵌套。',
 1, 1, 1, 1, '2024-01-20 10:00:00'),

-- Spring全家桶
('Spring Boot 自动配置原理深度解析',
 '从 @SpringBootApplication 入手，逐层分析自动配置的工作流程和条件装配机制。',
 '## Spring Boot 自动配置\n\n`@SpringBootApplication` 是一个组合注解。\n\n### 核心组成\n\n- `@SpringBootConfiguration` = @Configuration\n- `@EnableAutoConfiguration` 自动配置入口\n- `@ComponentScan` 组件扫描\n\n### 自动配置流程\n\n1. @EnableAutoConfiguration 导入 AutoConfigurationImportSelector\n2. 读取 META-INF/spring/xxx.AutoConfiguration.imports 文件\n3. 加载所有自动配置类\n4. 通过 @ConditionalOnClass、@ConditionalOnMissingBean 筛选生效\n\n### 条件注解\n\n| 注解 | 作用 |\n|------|------|\n| @ConditionalOnClass | 类存在时生效 |\n| @ConditionalOnMissingBean | Bean 不存在时生效 |\n| @ConditionalOnProperty | 配置项匹配时生效 |\n\n> **核心思想**: 约定大于配置，按需自动装配。',
 2, 1, 1, 1, '2024-02-10 10:00:00'),

('Spring Security + JWT 认证实战',
 '从零搭建无状态认证体系，覆盖过滤器链、Token 刷新、权限注解等核心技术。',
 '## JWT 无状态认证方案\n\n### 为什么选择 JWT\n\n- **无状态**: 服务端不存储会话，易水平扩展\n- **自包含**: Token 携带用户信息和权限\n- **跨域友好**: 不依赖 Cookie\n\n### 认证流程\n\n客户端 POST /login 携带用户名密码 → 服务端验证并返回 JWT Token → 客户端每次请求在 Header 中携带 Authorization: Bearer xxx → 服务端过滤器解析 Token 注入 SecurityContext\n\n### 安全配置要点\n\n```java\n@Bean\npublic SecurityFilterChain filterChain(HttpSecurity http) {\n    http.csrf().disable()\n        .sessionManagement()\n        .sessionCreationPolicy(SessionCreationPolicy.STATELESS)\n        .and()\n        .authorizeHttpRequests(auth -> auth\n            .requestMatchers("/api/auth/**").permitAll()\n            .anyRequest().authenticated()\n        )\n        .addFilterBefore(jwtFilter, UsernamePasswordAuthenticationFilter.class);\n    return http.build();\n}\n```\n\n> **安全警示**: Token 的 Payload 是 Base64 编码可解码的，不要存敏感信息。',
 2, 1, 1, 1, '2024-02-18 10:00:00'),

-- MySQL优化
('MySQL 索引优化实战: 从 EXPLAIN 到索引设计',
 '通过 EXPLAIN 分析执行计划，掌握联合索引、覆盖索引、索引下推等核心优化技术。',
 '## 索引优化核心方法论\n\n### 1. EXPLAIN 关键字段\n\n| 字段 | 含义 | 期望值 |\n|------|------|--------|\n| type | 访问类型 | ref/const > range > index > ALL |\n| key | 使用的索引 | 不为 NULL |\n| rows | 扫描行数 | 越小越好 |\n| Extra | 额外信息 | Using index (覆盖索引) |\n\n### 2. 联合索引与最左前缀\n\n```sql\nCREATE INDEX idx_a_b_c ON orders(user_id, status, created_at);\n-- 以下查询会命中索引:\nSELECT * FROM orders WHERE user_id = 1;\nSELECT * FROM orders WHERE user_id = 1 AND status = 'paid';\n-- 以下不命中 (跳过了 a):\nSELECT * FROM orders WHERE status = 'paid';\n```\n\n### 3. 索引下推 (ICP)\n\nMySQL 5.6+ 支持索引下推，将 WHERE 条件下推到存储引擎层过滤，减少回表。\n\n> **设计原则**: 等值查询字段放前面，范围查询字段放后面。',
 3, 1, 1, 1, '2024-03-05 10:00:00'),

-- Redis
('Redis 缓存穿透、击穿、雪崩: 成因与解决方案',
 '系统梳理 Redis 三大缓存问题的本质区别，提供生产环境可落地的完整解决方案。',
 '## 三大缓存问题\n\n| 问题 | 成因 | 典型场景 |\n|------|------|----------|\n| 缓存穿透 | 查询不存在的数据 | 恶意攻击 |\n| 缓存击穿 | 热点 key 过期 | 秒杀商品 |\n| 缓存雪崩 | 大量 key 同时过期 | 批量预热 |\n\n### 1. 缓存穿透 → 布隆过滤器\n\n布隆过滤器判断 key 是否可能存在: 如果判断不存在则一定不存在，直接返回 null，不查数据库。\n\n### 2. 缓存击穿 → 互斥锁\n\n获取缓存 miss 时加分布式锁，只有拿到锁的线程去查数据库重建缓存，其他线程等待。\n\n### 3. 缓存雪崩 → 随机过期时间\n\n基础过期时间 + 随机偏移 (如 30min + random(0~5min))，避免大量 key 同时过期。\n\n> **记忆口诀**: 穿透布隆，击穿互斥，雪崩随机。',
 4, 1, 1, 1, '2024-03-15 10:00:00'),

-- 消息队列
('RabbitMQ vs Kafka: 技术选型与落地实践',
 '从消息模型、性能、可靠性、使用场景四个维度对比两大主流消息中间件，给出明确的选型建议。',
 '## 选型对比\n\n| 维度 | RabbitMQ | Kafka |\n|------|----------|-------|\n| 消息模型 | 队列 (推模式) | 日志 (拉模式) |\n| 吞吐量 | 万级/秒 | 百万级/秒 |\n| 可靠性 | Ack + 持久化 | 副本机制 |\n| 适用场景 | 业务异步解耦 | 大数据流处理 |\n\n### 选型建议\n\n- **RabbitMQ**: 需要可靠投递、复杂路由、TTL、死信等高级特性时\n- **Kafka**: 海量日志采集、流式计算、事件溯源场景\n\n> 大多数业务场景用 RabbitMQ 足够了，不要过度设计。',
 5, 1, 1, 1, '2024-04-01 10:00:00'),

-- 分布式
('分布式事务 Seata AT 模式原理与实践',
 '深入 Seata AT 模式的两阶段提交流程，理解全局锁、undo_log 和 TC 协调机制。',
 '## Seata AT 模式\n\n### 三大组件\n\n- **TC** (Transaction Coordinator): 事务协调器，维护全局事务状态\n- **TM** (Transaction Manager): 事务管理器，定义事务边界\n- **RM** (Resource Manager): 资源管理器，管理分支事务\n\n### 两阶段提交\n\n**阶段一**: 各 RM 执行业务 SQL + 记录 undo_log，向 TC 注册分支事务\n**阶段二**: TC 根据全局结果通知各 RM 提交或回滚 (利用 undo_log 恢复)\n\n### undo_log 关键字段\n\n- branch_id: 分支事务 ID\n- xid: 全局事务 ID\n- rollback_info: 回滚所需的原始数据 (序列化存储)\n\n> **注意**: AT 模式依赖数据库本地事务，各 RM 需支持 ACID。',
 6, 1, 1, 1, '2024-04-15 10:00:00'),

-- Docker/K8s
('Docker 多阶段构建: 让 Spring Boot 镜像瘦身 90%',
 '从 600MB 的臃肿镜像到 200MB 的精简镜像，学会多阶段构建和 JRE 选型。',
 '## 镜像瘦身\n\n### 优化前 (600MB)\n\n```dockerfile\nFROM openjdk:17\nCOPY target/app.jar app.jar\nENTRYPOINT ["java", "-jar", "app.jar"]\n```\n\n### 优化后 (200MB)\n\n```dockerfile\n# 阶段1: 编译\nFROM maven:3.9-eclipse-temurin-17-alpine AS builder\nWORKDIR /app\nCOPY . .\nRUN mvn clean package -DskipTests\n\n# 阶段2: 运行\nFROM eclipse-temurin:17-jre-alpine\nCOPY --from=builder /app/target/app.jar app.jar\nUSER 1000\nENTRYPOINT ["java", "-jar", "app.jar"]\n```\n\n### 关键优化点\n\n1. **JRE 替代 JDK**: 减少 200MB\n2. **Alpine 基础镜像**: 比 Ubuntu 小 150MB\n3. **多阶段构建**: 不保留编译产物和 Maven 缓存\n4. **.dockerignore**: 排除 target/、.git/ 等无关文件',
 7, 1, 1, 1, '2024-05-01 10:00:00'),

-- 面试突击
('2024 Java 高频面试题: 基础知识篇',
 '汇集大厂高频 Java 基础面试题，涵盖面向对象、异常处理、泛型等核心考点。',
 '## 高频考点速览\n\n### 1. == 和 equals 区别\n\n- `==`: 比较引用地址（基本类型比较值）\n- `equals`: 比较内容，Object 默认实现是 ==，需子类重写\n\n### 2. final 关键字\n\n- final 类: 不可继承 (如 String)\n- final 方法: 不可重写\n- final 变量: 不可修改引用，但引用对象内容可变\n\n### 3. 异常体系\n\nThrowable 下分 Error (不可恢复, 如 OOM) 和 Exception。Exception 又分 RuntimeException (非受检, 如 NPE) 和受检异常 (如 IOException)。\n\n### 4. 泛型类型擦除\n\nJava 泛型是编译时特性，运行时类型被擦除为原始类型。List<String> 和 List<Integer> 运行时 class 相同。\n\n> 追问: 如何获取泛型的实际类型？通过反射获取父类的 ParameterizedType。',
 8, 1, 1, 1, '2024-06-01 10:00:00');

-- ============================================================
-- 项目实战 (3个)
-- ============================================================
INSERT INTO project (name, summary, description, tech_solution, core_code, resume_tips, difficulty, tech_tags, sort_order, status) VALUES

('电商平台核心系统',
 '从零搭建可支撑百万级用户的电商平台，涵盖商品管理、购物车、订单系统、优惠券四大核心模块。',
 '## 业务背景\n\n某中型电商公司日活 50 万，日均订单 10 万+。原有单体架构无法支撑快速增长，需进行服务化拆分。\n\n### 核心流程\n\n用户浏览 → 加入购物车 → 下单 → 支付 → 履约 → 售后\n\n### 技术挑战\n\n1. 商品详情页 QPS 超 5000，需多级缓存方案\n2. 订单状态流转复杂，需状态机设计\n3. 优惠券规则 20+ 种，需策略模式实现',

 '## 技术架构\n\n### 服务拆分\n\n| 服务 | 职责 | 技术 |\n|------|------|------|\n| gateway | API 网关+限流 | Spring Cloud Gateway |\n| product | 商品管理 | Spring Boot + Redis |\n| order | 订单管理 | Spring Boot + MySQL |\n| cart | 购物车 | Spring Boot + Redis |\n| coupon | 优惠券 | Spring Boot + MySQL |\n\n### 缓存策略\n\n客户端 → CDN → Nginx 本地缓存 → Redis → MySQL，分布式锁保证单线程回源。',

 '## 订单状态机\n\n```java\npublic enum OrderStatus {\n    PENDING_PAY(1, "待支付"),\n    PAID(2, "已支付"),\n    SHIPPED(3, "已发货"),\n    RECEIVED(4, "已收货"),\n    CANCELLED(5, "已取消");\n\n    public OrderStatus next() {\n        return switch (this) {\n            case PENDING_PAY -> PAID;\n            case PAID -> SHIPPED;\n            case SHIPPED -> RECEIVED;\n            default -> throw new IllegalStateException();\n        };\n    }\n}\n```\n\n## 优惠券策略模式\n\n```java\npublic interface CouponStrategy {\n    BigDecimal calculate(BigDecimal price, Coupon coupon);\n}\n\n@Component\npublic class FullReductionStrategy implements CouponStrategy {\n    public BigDecimal calculate(BigDecimal price, Coupon coupon) {\n        return price.compareTo(coupon.getThreshold()) >= 0\n            ? price.subtract(coupon.getAmount()) : price;\n    }\n}\n```',

 '## 简历书写建议\n\n> 负责 XX 电商平台核心系统的设计与开发，涵盖商品、订单、购物车、优惠券等模块。针对高并发场景，设计 Redis 多级缓存方案，将商品详情页 QPS 从 500 提升至 5000+。\n\n**关键词**: Spring Boot, Redis, Spring Cloud Gateway, 分布式锁, 状态机, 策略模式, MySQL 索引优化',

 2, 'Spring Boot,Redis,Spring Cloud,MySQL,分布式锁', 1, 1),

('企业后台管理系统',
 '基于 RBAC 的通用后台管理平台，支持动态菜单、数据权限、操作日志等企业级功能。',
 '## 业务背景\n\n企业内部管理系统需要统一的权限管理、数据隔离和操作审计能力。本项目提供一套可复用的后台管理基座。\n\n### 核心功能\n\n- 用户管理: 增删改查、角色分配\n- 角色管理: 角色树、权限分配\n- 菜单管理: 动态菜单、按钮级权限\n- 日志管理: 操作日志记录和查询',

 '## 权限模型\n\n### RBAC 五表设计\n\nuser → user_role → role → role_menu → menu，五表实现用户-角色-菜单三级权限控制。\n\n### 数据权限\n\n- 全部数据: 可查看所有数据\n- 部门数据: 只能查看本部门数据\n- 本人数据: 只能查看自己创建的数据\n\n通过 MyBatis 拦截器在 SQL 层面注入数据权限过滤条件。',

 '## 数据权限拦截器\n\n```java\n@Component\n@Intercepts(@Signature(type = StatementHandler.class,\n    method = "prepare", args = {Connection.class, Integer.class}))\npublic class DataScopeInterceptor implements Interceptor {\n    public Object intercept(Invocation invocation) {\n        // 获取当前用户的数据权限范围\n        String dataScope = getDataScope(currentUser);\n        // 在原始 SQL 的 WHERE 后拼接过滤条件\n        modifySql(invocation, dataScope);\n        return invocation.proceed();\n    }\n}\n```\n\n## 动态菜单树构建\n\n```java\npublic List<MenuTreeVO> buildMenuTree(List<Menu> menus) {\n    Map<Long, List<Menu>> parentMap = menus.stream()\n        .collect(Collectors.groupingBy(Menu::getParentId));\n    return parentMap.get(0L).stream()\n        .map(root -> convert(root, parentMap))\n        .collect(Collectors.toList());\n}\n```',

 '## 简历书写建议\n\n> 设计并实现基于 RBAC 的通用权限管理系统，支持用户-角色-菜单三级权限控制，通过 MyBatis 拦截器实现数据权限的 SQL 级注入，支持部门级和本人级数据隔离。系统已应用于 3 个内部项目。\n\n**关键词**: Spring Boot, MyBatis, RBAC, 数据权限, 动态菜单, AOP',

 2, 'Spring Boot,MyBatis,RBAC,MySQL,权限系统', 2, 1),

('高并发秒杀系统',
 '从架构到代码，覆盖秒杀场景下的库存扣减、流量削峰、防超卖、性能压测等核心技术。',
 '## 业务背景\n\n某电商平台双11秒杀活动，秒杀商品 100 件，瞬时并发请求超过 10 万。需要在保证数据一致性的前提下实现高并发处理。\n\n### 核心难点\n\n1. 超卖问题: 库存不能扣成负数\n2. 流量冲击: 10 万 QPS 不能直接打到数据库\n3. 黄牛刷单: 需要防刷和限购',

 '## 架构设计\n\n```\n用户端 → CDN + Nginx 限流 → 秒杀服务 (Redis 预减库存 + Lua) → RocketMQ 异步下单 → 订单服务 (MySQL 最终扣减)\n```\n\n### 各层职责\n\n| 层 | 技术 | 作用 |\n|-----|------|------|\n| 接入层 | Nginx | 限制单IP访问频率 |\n| 业务层 | Redis + Lua | 原子库存扣减 |\n| 消息层 | RocketMQ | 异步削峰填谷 |\n| 持久层 | MySQL | 订单最终一致性 |',

 '## 秒杀核心逻辑\n\n```java\n@Service\npublic class SeckillService {\n    \n    private final StringRedisTemplate redis;\n    private final RocketMQTemplate rocketMQ;\n    \n    // Lua 脚本 (原子操作)\n    private static final String LUA_SCRIPT =\n        "if redis.call(''get'', KEYS[1]) <= ''0'' then\n" +\n        "    return 0\n" +\n        "end\n" +\n        "redis.call(''decr'', KEYS[1])\n" +\n        "return 1";\n\n    public Result seckill(Long userId, Long productId) {\n        // 1. Redis 预减库存 (Lua 原子)\n        Long result = redis.execute(\n            new DefaultRedisScript<>(LUA_SCRIPT, Long.class),\n            List.of("seckill:stock:" + productId)\n        );\n        if (result == 0) return Result.fail("已售罄");\n        \n        // 2. 发送 MQ 异步下单\n        rocketMQ.asyncSend("seckill-order", \n            new SeckillMessage(userId, productId));\n        \n        // 3. 返回排队中 (前端轮询结果)\n        return Result.ok("排队中");\n    }\n}\n```\n\n## 防刷方案\n\n1. **Nginx 限流**: limit_req_zone 限制单 IP 频率\n2. **验证码**: 分散请求，增加刷单成本\n3. **IP 黑名单**: 识别异常 IP 并封禁\n4. **用户限购**: Redis 记录已购买用户，防止重复下单',

 '## 简历书写建议\n\n> 主导设计高并发秒杀系统技术方案。使用 Redis + Lua 实现原子库存扣减，QPS 提升至 5 万+；引入 RocketMQ 异步下单削峰；通过 Nginx 限流 + 验证码 + IP 黑名单组成多层防刷体系。系统在双 11 期间零故障支撑 10 万+ 并发请求。\n\n**关键词**: Redis Lua, RocketMQ, 限流, 防超卖, 异步削峰, Nginx, 高并发',

 3, 'Redis,RocketMQ,Spring Boot,Nginx,Lua,高并发', 3, 1);

-- ============================================================
-- 面试题 (8道)
-- ============================================================
INSERT INTO interview_question (title, answer, difficulty, status) VALUES

('HashMap 的底层数据结构是什么？JDK8 做了哪些优化？',
 '## 回答\n\n**JDK7**: 数组 + 链表\n**JDK8**: 数组 + 链表 + 红黑树\n\n### 核心优化\n\n1. **红黑树**: 当链表长度 >= 8 且数组长度 >= 64 时，链表转红黑树，查询 O(n) 降为 O(log n)\n2. **尾插法**: 避免多线程 resize 时的死循环问题\n3. **哈希算法**: 高 16 位与低 16 位异或，减少哈希碰撞\n\n> 追问: 为什么阈值是 8？基于泊松分布，链表长度达到 8 的概率极低 (< 千万分之一)。', 1, 1),

('synchronized 和 ReentrantLock 的区别？',
 '## 对比\n\n| 特性 | synchronized | ReentrantLock |\n|------|-------------|---------------|\n| 实现 | JVM 层面 | JDK API |\n| 释放 | 自动释放 | 必须 finally unlock |\n| 可中断 | 不支持 | lockInterruptibly() |\n| 公平锁 | 非公平 | 可选公平 |\n| 条件 | 单一条件 | 多个 Condition |\n\n### 选型建议\n\n简单场景优先 synchronized (JDK6+ 性能已大幅优化)；需要超时、可中断、多条件时用 ReentrantLock。', 1, 1),

('MySQL 索引有哪些类型？什么情况下索引会失效？',
 '## 索引类型\n\n- **主键索引**: 唯一且不为空，InnoDB 聚簇索引\n- **唯一索引**: 值唯一，可为空\n- **普通索引**: 加速查询\n- **联合索引**: 多列组合，遵循最左前缀\n- **全文索引**: 文本搜索\n\n## 索引失效场景\n\n1. WHERE 中对索引列使用函数: `WHERE DATE(create_time) = ...`\n2. 隐式类型转换: phone 是 varchar，WHERE phone = 13800138000\n3. LIKE 前缀模糊: `WHERE name LIKE ''%张三''`\n4. OR 中某列无索引\n5. 联合索引不满足最左前缀\n\n> **记忆口诀**: 函数类型模糊 OR，最左前缀是根本', 2, 1),

('Redis 为什么这么快？单线程模型如何支撑高并发？',
 '## 高性能原因\n\n1. **内存操作**: 所有数据在内存中，读写远超磁盘\n2. **单线程模型**: 避免上下文切换和锁竞争\n3. **IO 多路复用**: epoll 模型同时监听多个连接\n4. **高效数据结构**: SDS、ziplist、skiplist 等极致优化\n\n## 单线程不等于低性能\n\n- Redis 6.0+ 引入 IO 多线程 (仅网络读写)\n- 命令执行仍是单线程，保证原子性\n- 瓶颈通常在网络和内存，不在 CPU\n\n> **加分回答**: 提及 Redis 6.0 的 IO 多线程改进，展示技术关注度', 2, 1),

('Spring 事务传播行为有哪些？',
 '## 7 种传播行为\n\n| 传播行为 | 描述 |\n|----------|------|\n| REQUIRED | 有事务则加入，无则新建 (默认) |\n| SUPPORTS | 有事务则加入，无则非事务 |\n| MANDATORY | 必须在事务中，否则抛异常 |\n| REQUIRES_NEW | 新建事务，挂起当前事务 |\n| NOT_SUPPORTED | 非事务运行，挂起当前事务 |\n| NEVER | 非事务运行，存在事务则抛异常 |\n| NESTED | 嵌套事务，可独立回滚 |\n\n### 常见坑\n\n同类方法调用不走代理，事务传播不生效: this.methodB() → 应注入自身代理调用 self.methodB()', 2, 1),

('什么是 CAP 定理？在分布式系统中如何权衡？',
 '## CAP 定理\n\n- **C (Consistency)**: 一致性 — 所有节点同一时刻数据一致\n- **A (Availability)**: 可用性 — 服务始终可用\n- **P (Partition Tolerance)**: 分区容错 — 网络分区时系统继续运行\n\nP 是分布式系统的必然要求 (网络分区不可避免)，因此实际是 CP 或 AP 的权衡。\n\n## 技术选型\n\n- **CP**: ZooKeeper (选举时不可用)、Etcd\n- **AP**: Eureka (优先保证可用)、Cassandra\n\n> 面试官常问: Eureka vs ZooKeeper → 本质是 AP vs CP', 2, 1),

('Docker 镜像、容器、仓库的区别是什么？',
 '## 三者的关系\n\nDockerfile --build--> Image --run--> Container\nImage --push/pull--> Registry (仓库)\n\n### 核心概念\n\n- **镜像 (Image)**: 只读模板，分层存储 (Union FS)\n- **容器 (Container)**: 镜像的运行实例 = 镜像层 + 可写层\n- **仓库 (Registry)**: 镜像存储分发中心 (Docker Hub / Harbor)\n\n### 常用命令\n\n```bash\ndocker build -t app:latest .           # 构建镜像\ndocker run -d -p 8080:8080 app:latest  # 运行容器\ndocker push myrepo/app:latest          # 推送镜像\n```', 1, 1),

('微服务架构的优缺点是什么？服务拆分原则有哪些？',
 '## 优缺点\n\n| 优势 | 挑战 |\n|------|------|\n| 独立部署、快速迭代 | 分布式事务复杂 |\n| 技术栈灵活 | 网络通信开销 |\n| 故障隔离 | 运维复杂度高 |\n| 团队自治 | 数据一致性难保证 |\n\n## 拆分原则\n\n1. **单一职责**: 一个服务只做一件事\n2. **高内聚低耦合**: 服务内部紧关联，服务间松耦合\n3. **按业务域拆分**: DDD 限界上下文指导\n4. **数据独立性**: 每个服务独立数据库\n\n> **避坑**: 不要过度拆分！3 人团队 20 个微服务是灾难。单体先行，验证后再拆。', 3, 1);

-- ============================================================
-- 面试题-标签关联
-- ============================================================
INSERT INTO question_tag_relation (question_id, tag_id) VALUES
(1, 1), (1, 2),     -- HashMap → Java基础, 集合
(2, 1), (2, 3),     -- synchronized → Java基础, 并发编程
(3, 8),             -- MySQL索引 → MySQL
(4, 9),             -- Redis → Redis
(5, 5),             -- Spring事务 → Spring Boot
(6, 11),            -- CAP → 分布式
(7, 12),            -- Docker → Docker
(8, 6), (8, 11);    -- 微服务 → Spring Cloud, 分布式
