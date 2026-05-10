# 架构设计

## 总览

```
Telegram ──→ deepseek (Hub Agent) ──→ sessions_send ──→ 大臣/main
                                      │                 前端组/frontend
                                      │                 后端组/backend
                                      │                 运维组/devops
                                      │                 记忆博物馆/museum
                                      │                 商业诊断师/diagnostician
                                      │
                                      └──→ workspace-shared/ (共享工作区)
```

**Hub Agent（deepseek）** 是 Telegram 用户入口，负责：
1. 接收用户消息
2. 理解意图并拆解任务
3. 调度对应专业 Agent
4. 汇总结果返回用户

**专业 Agent** 各司其职：
- 大臣：通用/默认
- 前端组：前端开发（Kimi K2.5）
- 后端组：后端开发
- 运维组：DevOps
- 记忆博物馆：知识管理
- 商业诊断师：dbskill 诊断执行

## 共享工作区协议

`~/.openclaw/workspace-shared/` 是跨 Agent 协作的中介：
- `handoff.json` → 任务交接
- `projects/<name>/` → 项目成果物
- `PROTOCOL.md` → 协作规则

## 记忆系统

双层记忆模型：
- **短期**：`memory/YYYY-MM-DD.md` 每日日志
- **长期**：`MEMORY.md` 精选提炼
- 检索：`memory_search` 工具（BM25 + 向量）
- 规则：`memory/memory-system-rules.md`

## 模型配置

OpenClaw 多模型 provider 架构：
- **gptproto**：Claude Opus/Sonnet、GLM-5、Kimi K2.5、MiniMax M2.5
- **deepseek**：DeepSeek V4 Pro、DeepSeek V4 Flash（默认）
