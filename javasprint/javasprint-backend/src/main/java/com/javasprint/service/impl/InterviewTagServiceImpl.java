package com.javasprint.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.javasprint.entity.InterviewTag;
import com.javasprint.mapper.InterviewTagMapper;
import com.javasprint.service.InterviewTagService;
import org.springframework.stereotype.Service;

@Service
public class InterviewTagServiceImpl extends ServiceImpl<InterviewTagMapper, InterviewTag> implements InterviewTagService {
}
