---
name: tcl-design-system
description: TCL 运营平台/展业 App 的设计规范与前端框架绑定（强制）。做任何 UI、前端样式、页面原型、HTML 组件、运营平台/数字平台/开放平台/展业 App 页面时使用；规定按平台选 Vue3+Element Plus 或 Vue2+Element UI、必须用组件库而非手搓组件，并把设计 token 映射为组件库主题，避免组件交互/样式粗糙。
---

# TCL 运营平台 · 设计规范（强制）

> 本 Skill 为自包含核心约束。**完整 token、组件对照、起步模板**见下方权威文档（绝对路径，任何工作区均按此读取）。
> 跨电脑时若该绝对路径不可用（用户名/路径不同），仍须遵守本文内联的核心约束。

## 权威文档（本机绝对路径）

```
/Users/xieweizhen/Documents/02TCL光伏/05运营平台/06AItool/01design-system/
├── design-tokens.md                 # §0–§12 Web、§13 移动端、§14 平台框架绑定
├── design-frontend-frameworks.md    # 框架路由 / CDN 脚手架 / token→主题映射 / 起步模板
├── design-mobile-app.md             # 展业 App / H5 表单组件解剖
└── templates/                       # 两个已套主题的起步模板
    ├── digital-platform-vue3-element-plus.html
    └── open-platform-vue2-element-ui.html
```

**阅读顺序**：先读 `design-tokens.md` → Web 续读 `design-frontend-frameworks.md` → 移动端续读 `design-mobile-app.md`。

## 平台 → 框架路由（先判断平台再选栈，禁止混用）

| 平台 | 框架 | 组件库 | 换肤机制 | 起步模板 |
|------|------|--------|----------|----------|
| **数字平台** | Vue 3 | Element Plus | `--el-*` CSS 变量 | `templates/digital-platform-vue3-element-plus.html` |
| **开放平台** | Vue 2 | Element UI | 覆盖 `.el-*` 类 | `templates/open-platform-vue2-element-ui.html` |
| 展业 App / H5 | 手写语义类 | — | CSS 变量 | 见 `design-mobile-app.md` |

## 强制规则（输出 Web 原型前）

1. **必须用组件库、禁止手搓组件**：用 `<el-button> <el-input> <el-select> <el-table> <el-dialog> <el-alert> <el-form> <el-pagination> <el-tabs> <el-menu>` 等；hover/focus/active/disabled/动效由库自带。不得用裸 `<button>`+自定义 CSS 复刻库已有组件。只有库没有的整页布局壳/特殊卡片才手写，且配色字号映射 token。
2. **主题只换肤**：通过下方变量/覆盖类把 token 注入组件库，不逐个组件写内联 style。
3. **禁止魔法值**：颜色/圆角/字号映射到已登记 token，新增需先登记。
4. **主色（待设计确认）**：B 端两平台统一取 **`#E60012`** 体系；语义色用图2 组。回复中说明所采用方案。
5. **移动端不适用本路由**：展业 App / H5 走 `design-tokens.md` §13 + `design-mobile-app.md`，禁用 `platform-*`/Web 组件类。

## 核心 Token（自包含，与 design-tokens.md 一致）

| 类别 | 值 |
|------|-----|
| 主色 / hover / active | `#E60012` / `#F38089`(EP light-5) / `#B8000E`(EP dark-2, =Red-7) |
| 主色浅底/选中 | `#FDE6E7`(EP light-9, ≈Red-1) |
| 语义 成功/警告/错误/链接 | `#52C41A` / `#FAAD14` / `#F5222D` / `#1890FF` |
| 文本 主/常规/次要/占位 | `#262626` / `#595959` / `#8C8C8C` / `#BDBCBD` |
| 边框 / 表头底 / 页面底 / 卡片 | `#D9D9D9` / `#FAFAFA` / `#F5F5F5` / `#FFFFFF` |
| 圆角 小/默认/大 | `2px` / `4px`(按钮输入卡片) / `8px`(弹窗) |
| 字体栈 | `"PingFang SC","Noto Sans SC","Microsoft YaHei",sans-serif` |
| 正文字号 / 按钮高度 L/M/S | `14px` / `40` / `32` / `24px`(= EP size large/default/small) |

### 数字平台换肤（Element Plus，覆盖 `:root`）

```css
:root{
  --el-color-primary:#e60012;--el-color-primary-light-3:#ee4d59;--el-color-primary-light-5:#f38089;
  --el-color-primary-light-7:#f8b3b9;--el-color-primary-light-8:#faccd0;--el-color-primary-light-9:#fde6e7;
  --el-color-primary-dark-2:#b8000e;--el-color-success:#52c41a;--el-color-warning:#faad14;
  --el-color-danger:#f5222d;--el-color-error:#f5222d;--el-color-info:#8c8c8c;
  --el-text-color-primary:#262626;--el-text-color-regular:#595959;--el-text-color-secondary:#8c8c8c;
  --el-text-color-placeholder:#bdbcbd;--el-border-color:#d9d9d9;--el-border-color-light:#e6e6e6;
  --el-border-color-lighter:#f0f0f0;--el-fill-color-light:#fafafa;--el-bg-color:#fff;--el-bg-color-page:#f5f5f5;
  --el-border-radius-base:4px;--el-border-radius-small:2px;--el-font-size-base:14px;
  --el-font-family:"PingFang SC","Noto Sans SC","Microsoft YaHei",sans-serif;
}
.el-dialog{border-radius:8px}
.el-table th.el-table__cell{background:var(--el-fill-color-light);font-weight:600}
```

### 开放平台换肤（Element UI，覆盖 `.el-*` 类，起步集）

```css
.el-button--primary{background:#e60012;border-color:#e60012}
.el-button--primary:hover,.el-button--primary:focus{background:#f38089;border-color:#f38089}
.el-button--primary:active{background:#b8000e;border-color:#b8000e}
.el-button--text,.el-link--primary{color:#1890ff}
.el-input__inner:focus,.el-textarea__inner:focus{border-color:#e60012}
.el-table th{background:#fafafa;color:#262626;font-weight:600}
.el-table--enable-row-hover .el-table__body tr:hover>td{background:#e6f4ff}
.el-radio__input.is-checked .el-radio__inner,.el-checkbox__input.is-checked .el-checkbox__inner{background:#e60012;border-color:#e60012}
.el-switch.is-checked .el-switch__core{background:#e60012;border-color:#e60012}
.el-pager li.active,.el-tabs__item.is-active{color:#e60012}.el-tabs__active-bar{background:#e60012}
.el-button,.el-input__inner,.el-card{border-radius:4px}.el-dialog{border-radius:8px}
```

## 自检（输出代码前）

- [ ] 选对栈（数字=Vue3/EP，开放=Vue2/EU）且未混用。
- [ ] 库已有组件**没有**被手写复刻。
- [ ] 颜色/圆角/字号来自换肤层，无未登记 HEX。
- [ ] 「待设计确认」主色取 `#E60012` 并已在回复说明。
- [ ] 移动端页面走 §13，未误用 Web/`platform-*` 类。

## CDN 脚手架（原型免构建，详见 design-frontend-frameworks.md §2）

- 数字平台：`vue@3/dist/vue.global.js` + `element-plus` + `@element-plus/icons-vue` + `element-plus/dist/index.css`
- 开放平台：`vue@2/dist/vue.js` + `element-ui/lib/index.js` + `element-ui/lib/theme-chalk/index.css`
- 生产环境锁版本（如 `element-plus@2.8.x`、`element-ui@2.15.14`），勿长期裸跑 `latest`。
