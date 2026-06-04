package com.javasprint.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.javasprint.entity.LearningProgress;
import com.javasprint.mapper.LearningProgressMapper;
import com.javasprint.service.LearningProgressService;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Service
public class LearningProgressServiceImpl extends ServiceImpl<LearningProgressMapper, LearningProgress>
        implements LearningProgressService {

    @Override
    public void markProgress(Long userId, String progressType, Long targetId, Integer status) {
        // 查询是否已有记录
        LambdaQueryWrapper<LearningProgress> wrapper = new LambdaQueryWrapper<LearningProgress>()
                .eq(LearningProgress::getUserId, userId)
                .eq(LearningProgress::getProgressType, progressType);

        switch (progressType) {
            case "ARTICLE" -> wrapper.eq(LearningProgress::getArticleId, targetId);
            case "PROJECT" -> wrapper.eq(LearningProgress::getProjectId, targetId);
            case "PATH_NODE" -> wrapper.eq(LearningProgress::getNodeId, targetId);
        }

        LearningProgress existing = baseMapper.selectOne(wrapper);

        if (existing != null) {
            existing.setStatus(status);
            if (status == 2) {
                existing.setCompletedAt(LocalDateTime.now());
            }
            baseMapper.updateById(existing);
        } else {
            LearningProgress progress = new LearningProgress();
            progress.setUserId(userId);
            progress.setProgressType(progressType);
            progress.setStatus(status);
            if (status == 2) {
                progress.setCompletedAt(LocalDateTime.now());
            }
            switch (progressType) {
                case "ARTICLE" -> progress.setArticleId(targetId);
                case "PROJECT" -> progress.setProjectId(targetId);
                case "PATH_NODE" -> progress.setNodeId(targetId);
            }
            baseMapper.insert(progress);
        }
    }

    @Override
    public List<LearningProgress> getUserProgress(Long userId) {
        return baseMapper.selectList(
                new LambdaQueryWrapper<LearningProgress>().eq(LearningProgress::getUserId, userId)
        );
    }

    @Override
    public Map<String, Map<String, Long>> getProgressStats(Long userId) {
        List<LearningProgress> list = getUserProgress(userId);
        Map<String, Map<String, Long>> stats = new HashMap<>();

        for (String type : new String[]{"ARTICLE", "PROJECT", "PATH_NODE"}) {
            Map<String, Long> typeStats = new HashMap<>();
            typeStats.put("total", 0L);
            typeStats.put("completed", 0L);
            stats.put(type, typeStats);
        }

        for (LearningProgress p : list) {
            Map<String, Long> typeStats = stats.get(p.getProgressType());
            if (typeStats != null) {
                typeStats.put("total", typeStats.get("total") + 1);
                if (p.getStatus() == 2) {
                    typeStats.put("completed", typeStats.get("completed") + 1);
                }
            }
        }

        return stats;
    }
}
