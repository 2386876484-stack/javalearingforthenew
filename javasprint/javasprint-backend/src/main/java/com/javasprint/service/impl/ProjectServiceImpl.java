package com.javasprint.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.javasprint.entity.Project;
import com.javasprint.mapper.ProjectMapper;
import com.javasprint.service.ProjectService;
import org.springframework.stereotype.Service;

@Service
public class ProjectServiceImpl extends ServiceImpl<ProjectMapper, Project> implements ProjectService {
}
