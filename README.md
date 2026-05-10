# 🤖 Agent Infrastructure

冷冰凝爱与梦翠霜 的 Agent 基础设施仓库。

## 目录结构

```
agent-infra/
├── config/               ← 配置与架构
├── docs/                 ← 文档
│   ├── architecture.md   ← 架构设计
│   ├── deployment.md     ← 部署流程
│   └── changelog.md      ← 变更记录
├── skills/               ← Skill 清单
├── scripts/              ← 工具脚本
└── README.md
```

## 快速开始

```bash
# 克隆到新机器
git clone <repo-url> ~/agent-infra

# 恢复配置（按 docs/deployment.md 步骤）
```

## 当前环境

- **Agent**: OpenClaw v?（默认 deepseek agent）
- **Agent 数**: 7（main/frontend/backend/devops/museum/diagnostician/deepseek）
- **Skills**: 60+
- **Model**: deepseek/deepseek-v4-flash（默认）
- **平台**: macOS (Darwin arm64)
