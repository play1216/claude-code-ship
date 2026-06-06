<div align="center">

# 🚀 /ship

## 部署检查官 · Claude Code Skill

**一行命令检查你的项目能不能上线。不修完别想跑。**

[![Stars](https://img.shields.io/github/stars/play1216/claude-code-ship?style=social)](https://github.com/play1216/claude-code-ship)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](https://opensource.org/licenses/MIT)
[![Claude Code](https://img.shields.io/badge/Claude%20Code-Skill-orange)](https://docs.anthropic.com/en/docs/claude-code)

[English](README.md) · 中文

<br/>

```
$ /ship my-nextjs-app

📊 部署就绪度：62/100

> 还差口气。2 个致命问题不修别上线，3 个严重问题上线后会后悔。

| 🔑 环境变量 | 🔒 安全   | 🌐 SEO   | ⚡ 性能   | 🗄️ 数据库 | 📱 可访问性 | 🧪 测试  |
|------------|----------|----------|----------|----------|-----------|----------|
| ❌ 30/100  | ⚠️ 55/100 | ✅ 85/100 | ⚠️ 60/100 | ❌ 40/100 | ⚠️ 65/100 | ❌ 20/100 |
```

</div>

---

## 🤔 这是什么？

`/ship` 是一个 Claude Code Skill，**自动扫描你的项目**，30 秒内告诉你：这个项目能不能上线。

每个开发者都经历过部署前的焦虑：
- 环境变量配了吗？
- .gitignore 加了吗？
- 数据库 migration 跑了吗？
- RLS 开了吗？
- 有硬编码的密钥吗？

`/ship` 帮你一次性检查完。

> "不修完别想跑。"

---

## ⚡ 一行安装

```bash
curl -o .claude/commands/ship.md https://raw.githubusercontent.com/play1216/claude-code-ship/main/.claude/commands/ship.md
```

<details>
<summary>📦 其他安装方式</summary>

**全局安装（所有项目都能用）：**
```bash
curl -o ~/.claude/commands/ship.md https://raw.githubusercontent.com/play1216/claude-code-ship/main/.claude/commands/ship.md
```

**Windows PowerShell：**
```powershell
iex (iwr -UseBasicParsing "https://raw.githubusercontent.com/play1216/claude-code-ship/main/install.ps1").Content
```

**Mac / Linux：**
```bash
curl -sL https://raw.githubusercontent.com/play1216/claude-code-ship/main/install.sh | bash
```

</details>

---

## 🎮 使用方法

```bash
/ship                    # 检查当前目录
/ship my-project/        # 检查指定项目
/ship src/               # 只检查源码目录
```

---

## 🎯 7 大检查维度

| 维度 | 检查内容 | 为什么重要 |
|------|---------|-----------|
| 🔑 **环境变量** | 硬编码 Key、.env 模板、.gitignore | 密钥泄露 = 项目完蛋 |
| 🔒 **安全** | CSRF、速率限制、输入验证、SQL 注入 | 上线第一天就被打穿 |
| 🌐 **SEO** | meta tags、OG tags、sitemap、结构化数据 | 没人能找到你的网站 |
| ⚡ **性能** | 图片优化、代码分割、缓存、懒加载 | 用户 3 秒打不开就走了 |
| 🗄️ **数据库** | migration、RLS、索引、连接池 | 数据丢失 = 项目死亡 |
| 📱 **可访问性** | alt 文本、aria 标签、响应式设计 | 15% 用户有无障碍需求 |
| 🧪 **测试** | 单元测试、E2E、CI/CD、覆盖率 | 没测试 = 裸奔上线 |

---

## 📊 输出内容

- ✅ **部署就绪度评分**（0-100 分）
- ✅ **七维度检查表**（每项独立评分 + 状态图标）
- ✅ **问题清单**（按严重程度：致命 → 严重 → 建议）
- ✅ **每个问题的修复代码**（直接复制粘贴）
- ✅ **可勾选的部署清单**（TODO 列表）
- ✅ **一步步的部署命令**（按顺序执行）

完整示例输出：[examples/demo-output.md](examples/demo-output.md)

---

## 🔧 支持的框架

| 框架 | 部署目标 | 特殊检查项 |
|------|---------|-----------|
| **Next.js** | Vercel | SSR/SSG/ISR、API Routes、Middleware、next/image |
| **React** | Vercel/Netlify | Build 配置、路由、SPA |
| **Vue/Nuxt** | Vercel/Netlify | SSR 配置、自动导入 |
| **Python** | Railway/Render | WSGI/ASGI、requirements.txt |
| **Go** | Fly.io/Docker | 编译配置、CGO |
| **Docker** | 任意平台 | Dockerfile 优化、多阶段构建 |

---

## 🆚 和其他方式的区别

| 特性 | `/ship` | 手动检查 | CI/CD |
|------|---------|---------|-------|
| 速度 | 30 秒 | 30 分钟 | 需要配置 |
| 覆盖度 | 7 个维度 | 容易漏项 | 只检查配置 |
| 修复方案 | ✅ 给代码 | ❌ 自己查 | ❌ 只报错 |
| 部署清单 | ✅ 可勾选 | ❌ | ❌ |
| 部署指南 | ✅ 一步步来 | ❌ | 需要脚本 |

---

## 💬 使用场景

### 🆕 新项目第一次部署
```
$ /ship my-new-project
→ 发现 5 个问题，逐一修复后成功上线
```

### 🤝 接手别人的项目
```
$ /ship legacy-project/
→ 快速了解项目状态，发现 3 个安全隐患
```

### ✅ 部署前最终检查
```
$ /ship .
→ 所有检查通过，放心点击部署按钮
```

### 🔍 代码审查
```
$ /ship src/
→ 发现性能和安全问题，在 PR 中提出
```

---

## 🤝 参与贡献

1. Fork 本仓库
2. 创建分支 (`git checkout -b feature/amazing-ship`)
3. 提交更改 (`git commit -m 'add amazing ship'`)
4. 推送分支 (`git push origin feature/amazing-ship`)
5. 提交 Pull Request

---

## 📄 开源协议

MIT License — 随便用，随便改，随便分发。

---

<div align="center">

**🚀 不修完别想跑。**

[⭐ 点个 Star](https://github.com/play1216/claude-code-ship) · [🐛 报告 Bug](https://github.com/play1216/claude-code-ship/issues) · [💡 提建议](https://github.com/play1216/claude-code-ship/issues)

</div>
