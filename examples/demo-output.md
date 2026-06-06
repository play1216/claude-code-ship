# 🚀 部署就绪报告：`agenthub`

## 📊 部署就绪度：58/100

> 还差口气。2 个致命问题不修别上线，4 个严重问题上线后会后悔。好消息是：框架选得好，架构也清晰，修完就能飞。

| 维度 | 状态 | 评分 | 说明 |
|------|------|------|------|
| 🔑 环境变量 | ❌ | 25/100 | 硬编码 Supabase Key，.env.example 缺失 |
| 🔒 安全 | ⚠️ | 50/100 | 有速率限制，但缺 CSRF 和安全头 |
| 🌐 SEO | ✅ | 90/100 | OG tags、sitemap、robots.txt 完整 |
| ⚡ 性能 | ⚠️ | 65/100 | 有 ISR，但图片未完全优化 |
| 🗄️ 数据库 | ❌ | 35/100 | RLS 策略未启用，缺 seed 数据 |
| 📱 可访问性 | ⚠️ | 60/100 | 缺少部分 alt 文本和 aria 标签 |
| 🧪 测试 | ❌ | 15/100 | 无测试文件，无 CI/CD |

---

## 🚨 必须修（不修别上线）

### 1. 硬编码 Supabase Service Role Key
- **文件**：`src/lib/supabase.ts:12`
- **严重程度**：💀 致命
- **问题**：Service Role Key 直接写在代码里。推到 GitHub = 密钥泄露 = 数据库被人删库跑路。这不是"可能"泄露，是"一定"泄露。
- **当前代码**：
```typescript
const supabase = createClient(
  'https://xxx.supabase.co',
  'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...' // 💀 Service Role Key 硬编码
)
```
- **修复方案**：
```typescript
const supabase = createClient(
  process.env.NEXT_PUBLIC_SUPABASE_URL!,
  process.env.SUPABASE_SERVICE_ROLE_KEY!
)
```
- **额外操作**：
  1. 去 Supabase Dashboard 重新生成 Key（旧的已经泄露）
  2. 在 Vercel 环境变量中配置新 Key
  3. 在 `.gitignore` 中确认 `.env*` 已排除

### 2. 缺少 .env.example
- **文件**：项目根目录
- **严重程度**：💀 致命
- **问题**：没有环境变量模板，其他开发者 clone 项目后不知道要配什么。你自己 3 个月后也会忘。
- **修复方案**：创建 `.env.example`：
```bash
# Supabase
NEXT_PUBLIC_SUPABASE_URL=https://xxx.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=eyJ...
SUPABASE_SERVICE_ROLE_KEY=eyJ...

# GitHub OAuth
GITHUB_CLIENT_ID=xxx
GITHUB_CLIENT_SECRET=xxx

# App
NEXT_PUBLIC_APP_URL=http://localhost:3000
```

---

## 🔴 严重问题（上线后会后悔）

### 3. RLS（行级安全）未启用
- **文件**：`sql/schema.sql`
- **严重程度**：🔴 严重
- **问题**：Supabase 表没有启用 RLS。任何登录用户都能读写所有数据。你的 Agent 注册中心会变成垃圾场。
- **修复方案**：
```sql
-- 启用 RLS
ALTER TABLE agents ENABLE ROW LEVEL SECURITY;
ALTER TABLE agent_stars ENABLE ROW LEVEL SECURITY;

-- 策略：用户只能编辑自己的 Agent
CREATE POLICY "Users can update own agents" ON agents
  FOR UPDATE USING (auth.uid() = author_id);

-- 策略：所有人可以读取
CREATE POLICY "Anyone can read agents" ON agents
  FOR SELECT USING (true);
```

### 4. 缺少 CSRF 防护
- **文件**：API Routes
- **严重程度**：🔴 严重
- **问题**：POST 请求没有 CSRF token。攻击者可以伪造请求，替用户提交 Agent 或点赞。
- **修复方案**：Next.js 14 自带 CSRF 防护，确认 middleware 中已启用：
```typescript
// middleware.ts
export function middleware(request: NextRequest) {
  // CSRF 防护已内置，确认 origin header 检查
}
```

### 5. 缺少安全响应头
- **文件**：`next.config.js`
- **严重程度**：🔴 严重
- **问题**：没有 CSP、X-Frame-Options、X-Content-Type-Options 等安全头。
- **修复方案**：
```javascript
// next.config.js
const securityHeaders = [
  { key: 'X-Frame-Options', value: 'DENY' },
  { key: 'X-Content-Type-Options', value: 'nosniff' },
  { key: 'Referrer-Policy', value: 'origin-when-cross-origin' },
  { key: 'X-XSS-Protection', value: '1; mode=block' },
];

module.exports = {
  async headers() {
    return [{ source: '/(.*)', headers: securityHeaders }];
  },
};
```

### 6. 图片未完全优化
- **文件**：`src/components/AgentCard.tsx:45`
- **严重程度**：🔴 严重
- **问题**：部分地方还在用 `<img>` 标签，没有用 `next/image`。
- **修复方案**：
```typescript
import Image from 'next/image';

<Image
  src={agent.avatar}
  alt={agent.name}
  width={48}
  height={48}
  loading="lazy"
/>
```

---

## ⚠️ 建议改（不改也能跑）

### 7. 缺少测试文件
- **严重程度**：🟡 中等
- **问题**：整个项目没有测试文件。上线后改代码全靠手动验证。
- **建议**：
  - 安装 `vitest` + `@testing-library/react`
  - 为核心组件写单元测试
  - 为 API Routes 写集成测试
  - 配置 GitHub Actions CI

### 8. 缺少 Error Monitoring
- **严重程度**：🟡 中等
- **问题**：没有 Sentry 或类似工具。上线后出错你不知道。
- **建议**：
```bash
npx @sentry/wizard@latest -i nextjs
```

### 9. 缺少 Analytics
- **严重程度**：🟡 中等
- **问题**：不知道有多少人用你的产品。
- **建议**：添加 Vercel Analytics 或 Plausible。

### 10. 缺少 Loading 骨架屏
- **严重程度**：🟡 中等
- **问题**：页面加载时显示空白。
- **建议**：为每个页面添加 `loading.tsx` 骨架屏。

---

## ✅ 已就绪（做得好的地方）

- ✅ **框架选择**：Next.js 14 App Router + shadcn/ui，技术栈现代且成熟
- ✅ **暗色模式**：支持主题切换，UX 不错
- ✅ **SEO 基础**：OG tags、sitemap、robots.txt 都有了
- ✅ **ISR 缓存**：首页设置了 `revalidate = 60`
- ✅ **输入验证**：有 `validation.ts` 和 `sanitize.ts`
- ✅ **速率限制**：有令牌桶算法的限流
- ✅ **Error Boundary**：关键页面有错误边界
- ✅ **TypeScript**：全项目使用 TypeScript，类型安全
- ✅ **代码组织**：目录结构清晰，职责分明

---

## 📋 部署检查清单

### 上线前必须完成
- [ ] 修复硬编码的 Supabase Key
- [ ] 创建 `.env.example` 文件
- [ ] 在 Supabase 启用 RLS 策略
- [ ] 在 Vercel 配置所有环境变量
- [ ] 重新生成 Supabase Service Role Key
- [ ] 确认 `.gitignore` 包含 `.env*`
- [ ] 运行 `npm run build` 确认无报错

### 上线后 24 小时内
- [ ] 添加安全响应头
- [ ] 修复所有 `<img>` 为 `next/image`
- [ ] 测试 GitHub OAuth 登录流程
- [ ] 测试 Agent 提交和编辑功能
- [ ] 检查 Supabase Dashboard 的查询日志
- [ ] 确认 sitemap.xml 可访问
- [ ] 确认 robots.txt 可访问

### 上线后一周内
- [ ] 添加单元测试（vitest）
- [ ] 配置 GitHub Actions CI
- [ ] 添加 Sentry 错误监控
- [ ] 添加 Vercel Analytics
- [ ] 为所有页面添加 loading.tsx
- [ ] 优化 OG 图片（动态生成）
- [ ] 添加结构化数据（JSON-LD）

---

## 🎯 部署步骤

### Step 1: 修复致命问题
```bash
# 1. 创建 .env.example
cat > .env.example << 'EOF'
NEXT_PUBLIC_SUPABASE_URL=https://xxx.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=your-anon-key
SUPABASE_SERVICE_ROLE_KEY=your-service-role-key
GITHUB_CLIENT_ID=your-github-client-id
GITHUB_CLIENT_SECRET=your-github-client-secret
NEXT_PUBLIC_APP_URL=http://localhost:3000
EOF

# 2. 修复 supabase.ts 中的硬编码
# 替换为 process.env.NEXT_PUBLIC_SUPABASE_URL 等
```

### Step 2: 配置 Supabase
```bash
# 1. 在 Supabase Dashboard 执行 sql/schema-v2.sql
# 2. 启用 RLS（见上面的 SQL）
# 3. 重新生成 Service Role Key
```

### Step 3: 配置 Vercel 环境变量
```bash
# 在 Vercel Dashboard → Settings → Environment Variables
# 添加所有 .env.example 中的变量
```

### Step 4: 构建测试
```bash
npm run build
# 确认无报错
```

### Step 5: 部署
```bash
# 方式 1: Vercel CLI
npx vercel --prod

# 方式 2: Git push（已连接 Vercel）
git push origin main
```

### Step 6: 部署后验证
```bash
# 1. 访问生产域名，确认页面正常
# 2. 测试 GitHub 登录
# 3. 测试 Agent 提交
# 4. 检查 Supabase 日志
# 5. 检查 Vercel Functions 日志
```

---

## 📊 项目信息

| 项目 | 值 |
|------|-----|
| 框架 | Next.js 14 (App Router) |
| 部署目标 | Vercel |
| 数据库 | Supabase (PostgreSQL) |
| 认证 | Supabase Auth + GitHub OAuth |
| CSS | Tailwind CSS + shadcn/ui |
| 测试 | 无 |
| 文件数 | 45+ 个 |
| 代码行数 | 3000+ 行 |
| 依赖数 | 25+ 个 |
| TypeScript | ✅ 全量使用 |
| 暗色模式 | ✅ 支持 |

---

## 💡 部署小贴士

1. **Supabase 连接池**：Vercel Serverless Functions 会创建大量连接，建议在 Supabase 启用 Connection Pooling（端口 6543）

2. **ISR + Supabase**：首页 `revalidate = 60` 意味着每 60 秒才更新一次。如果用户提交了新 Agent，可能要等 1 分钟才能看到。考虑用 `revalidateTag()` 按需刷新。

3. **GitHub OAuth 回调**：确认在 GitHub OAuth App 设置中添加了生产域名的 callback URL：`https://your-domain.com/auth/callback`

4. **Vercel 冷启动**：免费版有冷启动延迟。如果用户反馈"第一次打开很慢"，考虑升级到 Pro 或添加预热请求。

---

> 💡 **总结**：项目架构扎实，代码质量不错，主要问题集中在安全配置上。
> 修完 2 个致命问题 + 4 个严重问题后，就可以上线了。
> 预计修复时间：2-3 小时。
>
> 加油，离上线只差一口气了！🚀
