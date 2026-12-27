-- ==============================================================================
-- 个人数字工作台 (Personal Workbench) - Supabase 数据库结构
-- ==============================================================================

-- 1. 创建分类表 (Categories)
CREATE TABLE IF NOT EXISTS categories (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    created_at TIMESTAMPTZ DEFAULT NOW(),
    name TEXT NOT NULL UNIQUE,          -- 分类名 (如 GitHub, HOME NAS, SOFT)
    icon TEXT,                          -- 图标标识 (如 tabler:server, carbon:code)
    sort_order INT DEFAULT 0,           -- 排序权重 (支持自由拖拽排序)
    is_visible BOOLEAN DEFAULT TRUE     -- 是否在看板中展示
);

-- 2. 创建书签/应用表 (Bookmarks)
CREATE TABLE IF NOT EXISTS bookmarks (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),

    -- 基础字段
    title TEXT NOT NULL,                -- 网站标题
    url TEXT NOT NULL,                  -- 访问链接
    domain TEXT,                        -- 域名 (如 github.com)
    icon TEXT,                          -- 图标 (Favicon URL / Base64)
    description TEXT,                   -- 备注或描述
    
    -- 分类关联 (纯正外键 ID 关联，动态增删改完全解耦)
    category_id UUID NOT NULL REFERENCES categories(id) ON DELETE CASCADE,
    tags TEXT[] DEFAULT ARRAY[]::TEXT[],-- 标签系统
    
    -- 排序与快捷属性
    sort_order INT DEFAULT 0,           -- 图标网格中的自定义排序
    priority INT DEFAULT 0,             -- 优先级
    is_pinned BOOLEAN DEFAULT FALSE,    -- 是否常驻顶栏 / Quick Launch
    click_count BIGINT DEFAULT 0,       -- 点击计数
    last_accessed_at TIMESTAMPTZ,       -- 最后访问时间
    
    -- 网络环境与死链防误判系统 (针对代理/内网边界Case设计)
    env_type TEXT DEFAULT 'PUBLIC',     -- 'PUBLIC'(普通公网), 'NEED_PROXY'(需科学上网), 'COMPANY_VPN'(公司内网), 'HOME_LAN'(家庭局域网/NAS)
    health_status TEXT DEFAULT 'OK',    -- 'OK'(存活), 'DEAD'(明确404/失效), 'BLOCKED'(当前网络不可达/超时), 'UNKNOWN'(未检测)
    http_code INT,                      -- 最近一次 HTTP 状态码
    last_checked_at TIMESTAMPTZ,        -- 最近一次检测时间
    error_message TEXT                  -- 检测错误日志 (如 Timeout, 404 Not Found)
);

-- 3. 索引优化 (为 Raycast 极速检索和浏览器过滤加速)
CREATE INDEX IF NOT EXISTS idx_bm_category_id ON bookmarks(category_id);
CREATE INDEX IF NOT EXISTS idx_bm_env_type ON bookmarks(env_type);
CREATE INDEX IF NOT EXISTS idx_bm_health ON bookmarks(health_status);
CREATE INDEX IF NOT EXISTS idx_bm_tags ON bookmarks USING GIN (tags);

-- 全文检索索引
CREATE INDEX IF NOT EXISTS idx_bm_search ON bookmarks USING GIN (
    to_tsvector('simple', coalesce(title, '') || ' ' || coalesce(description, '') || ' ' || coalesce(url, ''))
);

-- 4. 开启行级安全策略 (RLS)
ALTER TABLE categories ENABLE ROW LEVEL SECURITY;
ALTER TABLE bookmarks ENABLE ROW LEVEL SECURITY;

-- 5. 个人全权访问策略
CREATE POLICY "Allow full access for personal token" ON categories FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Allow full access for personal token" ON bookmarks FOR ALL USING (true) WITH CHECK (true);
