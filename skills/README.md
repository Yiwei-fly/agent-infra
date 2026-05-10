# Skill 清单

> 安装于 `~/.agents/skills/`，自动分发至 Claude Code、Codex、Cursor、OpenClaw 等 Agent。

## dbskill 系列（17）
- dbs / dbs-action / dbs-benchmark / dbs-content / dbs-deconstruct / dbs-diagnosis / dbs-hook
- dbs-agent-migration / dbs-ai-check / dbs-chatroom / dbs-chatroom-austrian / dbs-goal / dbs-report
- dbs-restore / dbs-save / dbs-slowisfast / dbs-xhs-title

## 营销/增长（24）
ab-test-setup, ad-creative, ai-seo, analytics-tracking, cold-email, content-strategy, copy-editing, copywriting, email-sequence, form-cro, free-tool-strategy, launch-strategy, lead-magnets, marketing-ideas, marketing-psychology, onboarding-cro, page-cro, paid-ads, paywall-upgrade-cro, popup-cro, pricing-strategy, product-marketing-context, programmatic-seo, referral-program

## 销售/运营（6）
revops, sales-enablement, churn-prevention, competitor-alternatives, schema-markup, seo-audit

## 用户体验（5）
signup-flow-cro, site-architecture, social-content, chatroom-austrian, find-skills

## 开发/工程（10）
trigger-agents, deploy-to-vercel, vercel-cli-with-tokens, vercel-composition-patterns, vercel-react-best-practices, vercel-react-native-skills, vercel-react-view-transitions, web-design-guidelines

### 安装方式

```bash
# dbskill
npx skills add dontbesilent2025/dbskill --yes

# trigger-agents
npx skills add triggerdotdev/skills --skill trigger-agents --yes --global

# Vercel skills
npx skills add vercel-labs/agent-skills --yes --global

# 其他 skills 从 ~/.agents/skills/ 恢复
```
