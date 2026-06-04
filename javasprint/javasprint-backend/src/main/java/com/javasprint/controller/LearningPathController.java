package com.javasprint.controller;

import com.javasprint.common.Result;
import com.javasprint.entity.LearningPathNode;
import com.javasprint.service.LearningPathNodeService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Tag(name = "学习路径接口")
@RestController
@RequestMapping("/api/path")
@RequiredArgsConstructor
public class LearningPathController {

    private final LearningPathNodeService nodeService;

    @Operation(summary = "获取学习路径 (按阶段分组)")
    @GetMapping("/nodes")
    public Result<Map<Integer, List<LearningPathNode>>> getNodes() {
        List<LearningPathNode> nodes = nodeService.listEnabled();
        // 按阶段(phase)分组
        Map<Integer, List<LearningPathNode>> grouped = nodes.stream()
                .collect(Collectors.groupingBy(LearningPathNode::getPhase));
        return Result.ok(grouped);
    }
}
