# 🚀 /ship — 部署检查官

> 一行命令检查你的项目能不能上线。不修完别想跑。

[English](#english) | [中文 README](README-zh.md)

---

## 效果预览

```
$ /ship my-nextjs-app

# 🚀 部署就绪报告：`my-nextjs-app`

## 📊 部署就绪度：62/100

> 还差口气。2 个致命问题不修别上线，3 个严重问题上线后会后悔。

| 维度 | 状态 | 评分 | 说明 |
|------|------|------|------|
| 🔑 环境变量 | ❌ | 30/100 | 硬编码了 Supabase Key |
| 🔒 安全 | ⚠️ | 55/100 | 缺少速率限制和 CSRF |
| 🌐 SEO | ✅ | 85/100 | OG tags 完整 |
| ⚡ 性能 | ⚠️ | 60/100 | 图片未优化 |
| 🗄️ 数据库 | ❌ | 40/100 | RLS 未启用 |
| 📱 可访问性 | ⚠️ | 65/100 | 缺少 alt 文本 |
| 🧪 测试 | ❌ | 20/100 | 无测试文件 |

## 🚨 必须修

### 1. 硬编码 Supabase Key
- **文件**：`src/lib/supabase.ts:5`
- **严重程度**：💀 致命
- **问题**：Service Role Key 硬编码在代码中
- **修复**：移至环境变量...
```

## 安装

### 一行命令

```bash
curl -o .claude/commands/ship.md https://raw.githubusercontent.com/play1216/claude-code-ship/main/.claude/commands/ship.md
```

### 全局安装

```bash
curl -o ~/.claude/commands/ship.md https://raw.githubusercontent.com/play1216/claude-code-ship/main/.claude/commands/ship.md
```

### Windows PowerShell

```powershell
iex (iwr -UseBasicParsing "https://raw.githubusercontent.com/play1216/claude-code-ship/main/install.ps1").Content
```

## 使用方法

```bash
/ship                    # 检查当前目录
/ship my-project/        # 检查指定项目
/ship src/               # 只检查源码目录
```

## 检查维度

| 维度 | 检查内容 |
|------|---------|
| 🔑 环境变量 | .env 模板、硬编码 Key、.gitignore、敏感信息泄露 |
| 🔒 安全 | CSRF、速率限制、输入验证、SQL 注入、CORS、安全头 |
| 🌐 SEO | meta tags、OG tags、sitemap、robots.txt、结构化数据 |
| ⚡ 性能 | 图片优化、代码分割、字体优化、缓存策略、懒加载 |
| 🗄️ 数据库 | migration、seed、备份、连接池、索引、RLS |
| 📱 可访问性 | alt 文本、aria 标签、键盘导航、响应式设计 |
| 🧪 测试 | 单元测试、E2E 测试、CI/CD、覆盖率 |

## 输出内容

- ✅ **部署就绪度评分**（0-100）
- ✅ **七维度检查表**（每项独立评分）
- ✅ **问题清单**（按严重程度排序）
- ✅ **每个问题的修复代码**
- ✅ **部署检查清单**（可勾选）
- ✅ **部署步骤**（按顺序执行）
- ✅ **项目信息摘要**

## 支持的框架

| 框架 | 部署目标 | 特殊检查 |
|------|---------|---------|
| Next.js | Vercel | SSR/SSG/ISR、API Routes、Middleware |
| React | Vercel/Netlify | Build 配置、路由 |
| Vue/Nuxt | Vercel/Netlify | SSR 配置 |
| Python (Flask/Django) | Railway/Render | WSGI/ASGI、依赖 |
| Go | Fly.io/Docker | 编译配置 |
| Docker | 任意 | Dockerfile 优化 |

## 为什么叫 "ship"？

Ship = 发布、上线、交付。

程序员最激动的时刻不是写完代码，而是 `git push` 之后看到绿色的部署成功。

**`/ship` 帮你确保那一刻不会变成噩梦。**

---

## English

# 🚀 /ship — Deployment Readiness Checker

> One command to check if your project is ready to deploy. Don't ship until it's green.

### Install

```bash
curl -o .claude/commands/ship.md https://raw.githubusercontent.com/play1216/claude-code-ship/main/.claude/commands/ship.md
```

### Use

```bash
/ship                 # Check current directory
/ship my-project/     # Check specific project
```

### What you get

- Deployment readiness score (0-100)
- 7-dimension checklist (Env, Security, SEO, Performance, Database, A11y, Testing)
- Every issue with fix code
- Step-by-step deployment guide

---

## License

MIT © 2026
