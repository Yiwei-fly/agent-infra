# 部署流程

## 新机器首次部署

### 1. 安装 OpenClaw

```bash
npm install -g openclaw
openclaw gateway start
```

### 2. 克隆配置

```bash
git clone <repo-url> ~/agent-infra
```

### 3. 复制配置

```bash
cp ~/agent-infra/config/openclaw.json ~/.openclaw/openclaw.json
# 注意：需手动填入 API Key
```

### 4. 恢复 Agent 工作目录

```bash
cp -r ~/agent-infra/workspace-deepseek ~/.openclaw/
# 或按实际路径调整
```

### 5. 安装 Skills

```bash
cd ~/.openclaw/workspace-deepseek
# 参考 skills/README.md 逐一安装
```

### 6. 验证

```bash
openclaw gateway status
```

## 迁移 Checklist

- [ ] OpenClaw 配置文件
- [ ] Agent 工作目录（SOUL/USER/MEMORY 等）
- [ ] Skills 清单（已安装的 ~/.agents/skills/）
- [ ] 共享工作区（如有）
- [ ] API Key 和 Provider 配置
