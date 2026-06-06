# 🚀 /ship — 部署检查官

> 一行命令检查你的项目能不能上线。不修完别想跑。

**一句话介绍**：安装后输入 `/ship`，Claude 会自动扫描你的项目，检查 7 大维度（环境变量、安全、SEO、性能、数据库、可访问性、测试），输出一份可执行的部署报告。

---

## 🎬 效果演示

```
你: /ship my-nextjs-app

Claude:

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
- **问题**：Service Role Key 硬编码在代码中，推到 GitHub = 密钥泄露
- **修复**：移至 .env.local，使用 process.env.SUPABASE_SERVICE_ROLE_KEY

## 🎯 部署步骤

### Step 1: 修复致命问题
[具体修复代码]

### Step 2: 配置环境变量
cp .env.example .env.local
# 填入你的 Supabase URL 和 Key

### Step 3: 构建测试
npm run build
npm run test

### Step 4: 部署
vercel --prod
```

---

## ⚡ 一行安装

### Windows (PowerShell)
```powershell
iex (iwr -UseBasicParsing "https://raw.githubusercontent.com/play1216/claude-code-ship/main/install.ps1").Content
```

### Mac / Linux (Bash)
```bash
curl -sL https://raw.githubusercontent.com/play1216/claude-code-ship/main/install.sh | bash
```

### 手动安装
```bash
curl -o .claude/commands/ship.md https://raw.githubusercontent.com/play1216/claude-code-ship/main/.claude/commands/ship.md
```

### 全局安装（所有项目都能用）
```bash
curl -o ~/.claude/commands/ship.md https://raw.githubusercontent.com/play1216/claude-code-ship/main/.claude/commands/ship.md
```

---

## 📖 使用方法

```bash
/ship                    # 检查当前目录
/ship my-project/        # 检查指定项目
/ship src/               # 只检查源码目录
```

---

## 🎯 7 大检查维度

| 维度 | 检查内容 | 为什么重要 |
|------|---------|-----------|
| 🔑 环境变量 | .env 模板、硬编码 Key、.gitignore | 密钥泄露 = 项目完蛋 |
| 🔒 安全 | CSRF、速率限制、输入验证、SQL 注入 | 上线第一天就被打穿 |
| 🌐 SEO | meta tags、OG tags、sitemap | 没人能找到你的网站 |
| ⚡ 性能 | 图片优化、代码分割、缓存 | 用户 3 秒打不开就走了 |
| 🗄️ 数据库 | migration、RLS、索引 | 数据丢失 = 项目死亡 |
| 📱 可访问性 | alt 文本、aria、响应式 | 15% 用户有无障碍需求 |
| 🧪 测试 | 单元测试、E2E、CI/CD | 没测试 = 裸奔上线 |

---

## 📊 输出内容

审查完成后会输出：

- ✅ **部署就绪度评分**（0-100 分）
- ✅ **七维度检查表**（每项独立评分 + 状态图标）
- ✅ **问题清单**（按严重程度：致命 → 严重 → 建议）
- ✅ **每个问题的修复代码**（直接复制粘贴）
- ✅ **部署检查清单**（可勾选的 TODO 列表）
- ✅ **部署步骤**（按顺序执行的命令）
- ✅ **项目信息摘要**（框架、数据库、依赖数等）

---

## 🔧 支持的框架

| 框架 | 部署目标 | 特殊检查项 |
|------|---------|-----------|
| **Next.js** | Vercel | SSR/SSG/ISR、API Routes、Middleware、next/image |
| **React** | Vercel/Netlify | Build 配置、路由、SPA |
| **Vue/Nuxt** | Vercel/Netlify | SSR 配置、自动导入 |
| **Python** | Railway/Render | WSGI/ASGI、requirements.txt、虚拟环境 |
| **Go** | Fly.io/Docker | 编译配置、CGO |
| **Docker** | 任意平台 | Dockerfile 优化、多阶段构建 |

---

## 💡 为什么做这个？

**痛点**：

每次部署前，你是不是都要手动检查一堆东西？
- 环境变量配了吗？
- .gitignore 加了吗？
- 数据库 migration 跑了吗？
- RLS 开了吗？
- OG tags 加了吗？
- 图片优化了吗？

然后上线后发现漏了一项，半夜被叫起来修 bug。

**解决方案**：

`/ship` 帮你 30 秒内完成所有检查，输出一份可勾选的清单。

**不修完致命问题，别想上线。**

---

## 🆚 和其他 Skill 的区别

| 特性 | /ship | 手动检查 | CI/CD 检查 |
|------|-------|---------|-----------|
| 速度 | 30 秒 | 30 分钟 | 需要配置 |
| 覆盖度 | 7 个维度 | 容易漏项 | 只检查配置 |
| 修复方案 | 给代码 | 自己查 | 只报错 |
| 部署步骤 | 自动生成 | 自己写 | 需要脚本 |
| 适用场景 | 任何项目 | 任何项目 | 需要 CI |

---

## 🗣️ 使用场景

### 场景 1：新项目第一次部署
```
$ /ship my-new-project
→ 发现 5 个问题，逐一修复后成功上线
```

### 场景 2：接手别人的项目
```
$ /ship legacy-project/
→ 快速了解项目状态，发现 3 个安全隐患
```

### 场景 3：部署前最终检查
```
$ /ship .
→ 确认所有检查通过，放心点击部署按钮
```

### 场景 4：代码审查
```
$ /ship src/
→ 发现性能和安全问题，在 PR 中提出
```

---

## 📢 推荐给朋友

如果你觉得 `/ship` 有用，请帮我们：

1. ⭐ **点个 Star** — [GitHub 仓库](https://github.com/play1216/claude-code-ship)
2. 🔗 **分享给朋友** — 发到技术群 / 朋友圈 / 社交媒体
3. 📝 **提交到 awesome-claude-code** — 帮助更多人发现

---

## 📄 开源协议

MIT License — 随便用，随便改，随便分发。

---

**🚀 不修完别想跑。**

[GitHub](https://github.com/play1216/claude-code-ship) | [English README](README.md) | [示例输出](examples/demo-output.md)
