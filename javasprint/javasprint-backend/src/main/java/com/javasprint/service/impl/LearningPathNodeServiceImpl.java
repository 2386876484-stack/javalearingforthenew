package com.javasprint.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.javasprint.entity.LearningPathNode;
import com.javasprint.mapper.LearningPathNodeMapper;
import com.javasprint.service.LearningPathNodeService;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class LearningPathNodeServiceImpl extends ServiceImpl<LearningPathNodeMapper, LearningPathNode>
        implements LearningPathNodeService {

    @Override
    public List<LearningPathNode> listEnabled() {
        return baseMapper.selectList(
                new LambdaQueryWrapper<LearningPathNode>()
                        .eq(LearningPathNode::getStatus, 1)
                        .orderByAsc(LearningPathNode::getPhase, LearningPathNode::getSortOrder)
        );
    }
}
