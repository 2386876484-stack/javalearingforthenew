package com.javasprint.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.javasprint.entity.LearningProgress;

import java.util.List;
import java.util.Map;

public interface LearningProgressService extends IService<LearningProgress> {

    /** 标记进度: 如果已存在则更新状态, 否则新增 */
    void markProgress(Long userId, String progressType, Long targetId, Integer status);

    /** 获取用户所有进度记录 */
    List<LearningProgress> getUserProgress(Long userId);

    /** 获取用户各类进度统计: { "ARTICLE": {total, completed}, "PROJECT": {...}, "PATH_NODE": {...} } */
    Map<String, Map<String, Long>> getProgressStats(Long userId);
}
