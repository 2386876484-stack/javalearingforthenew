package com.javasprint.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.javasprint.entity.LearningPathNode;

import java.util.List;

public interface LearningPathNodeService extends IService<LearningPathNode> {

    /** 按阶段分组返回所有启用的节点 */
    List<LearningPathNode> listEnabled();
}
