package com.javasprint.controller;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.javasprint.common.Result;
import com.javasprint.entity.InterviewQuestion;
import com.javasprint.entity.InterviewTag;
import com.javasprint.service.InterviewQuestionService;
import com.javasprint.service.InterviewTagService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Tag(name = "面试宝典接口")
@RestController
@RequestMapping("/api/interview")
@RequiredArgsConstructor
public class InterviewController {

    private final InterviewQuestionService questionService;
    private final InterviewTagService tagService;

    @Operation(summary = "获取所有标签")
    @GetMapping("/tags")
    public Result<List<InterviewTag>> getTags() {
        return Result.ok(tagService.list());
    }

    @Operation(summary = "分页查询面试题")
    @GetMapping("/questions")
    public Result<Page<InterviewQuestion>> pageQuestions(
            @RequestParam(defaultValue = "1") Integer page,
            @RequestParam(defaultValue = "10") Integer size,
            @RequestParam(required = false) Long tagId,
            @RequestParam(required = false) String keyword) {
        return Result.ok(questionService.pageWithTag(page, size, tagId, keyword));
    }

    @Operation(summary = "面试题详情 (浏览量+1)")
    @GetMapping("/questions/{id}")
    public Result<Map<String, Object>> getQuestionDetail(@PathVariable Long id) {
        InterviewQuestion question = questionService.getDetailById(id);
        List<Long> tagIds = questionService.getTagIds(id);
        // 避免空列表导致 IN () 语法错误
        List<InterviewTag> tags = tagIds.isEmpty()
                ? java.util.Collections.emptyList()
                : tagService.listByIds(tagIds);

        Map<String, Object> result = new HashMap<>();
        result.put("question", question);
        result.put("tags", tags);
        return Result.ok(result);
    }

    @PostMapping("/questions")
    @PreAuthorize("hasRole('ADMIN')")
    public Result<?> create(@RequestBody InterviewQuestion question) {
        questionService.save(question);
        return Result.ok("创建成功");
    }

    @PutMapping("/questions/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public Result<?> update(@PathVariable Long id, @RequestBody InterviewQuestion question) {
        question.setId(id);
        questionService.updateById(question);
        return Result.ok("更新成功");
    }

    @DeleteMapping("/questions/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public Result<?> delete(@PathVariable Long id) {
        questionService.removeById(id);
        return Result.ok("删除成功");
    }
}
