package com.javasprint.controller;

import com.javasprint.common.Result;
import com.javasprint.entity.Project;
import com.javasprint.service.ProjectService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Tag(name = "项目实战接口")
@RestController
@RequestMapping("/api/projects")
@RequiredArgsConstructor
public class ProjectController {

    private final ProjectService projectService;

    @Operation(summary = "获取所有已发布项目")
    @GetMapping
    public Result<List<Project>> list() {
        List<Project> projects = projectService.lambdaQuery()
                .eq(Project::getStatus, 1)
                .orderByAsc(Project::getSortOrder)
                .list();
        return Result.ok(projects);
    }

    @Operation(summary = "项目详情")
    @GetMapping("/{id}")
    public Result<Project> getById(@PathVariable Long id) {
        return Result.ok(projectService.getById(id));
    }

    @PostMapping
    @PreAuthorize("hasRole('ADMIN')")
    public Result<?> create(@RequestBody Project project) {
        projectService.save(project);
        return Result.ok("创建成功");
    }

    @PutMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public Result<?> update(@PathVariable Long id, @RequestBody Project project) {
        project.setId(id);
        projectService.updateById(project);
        return Result.ok("更新成功");
    }

    @DeleteMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public Result<?> delete(@PathVariable Long id) {
        projectService.removeById(id);
        return Result.ok("删除成功");
    }
}
