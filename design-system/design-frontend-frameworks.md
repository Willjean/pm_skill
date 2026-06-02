# TCL 运营平台 · 前端框架绑定（强制）

> 与 `design-tokens.md` 配套。解决「原型组件交互/样式粗糙」的根因：
> **不要手写 HTML+CSS 重造组件，直接调用对应平台的组件库**，按钮/输入/表格/弹窗/下拉等的
> hover / focus / active / disabled / 过渡动画 全部由组件库自带；设计 token 只用来「换肤」。

---

## 0. 平台 → 框架路由（先判断属于哪个平台，再选栈）

| 平台 | 框架 | 组件库 | 文档版本基准 | 起步模板 |
|------|------|--------|--------------|----------|
| **数字平台** | **Vue 3** | **Element Plus** | EP 2.x | `templates/digital-platform-vue3-element-plus.html` |
| **开放平台** | **Vue 2** | **Element UI** | Element UI 2.15.x | `templates/open-platform-vue2-element-ui.html` |

- 需求/页面**未指明平台**时，先确认归属，再决定用哪套；不要混用两套库。
- **移动端展业 App / H5 表单** 不在本文件范围，仍按 `design-tokens.md` §13 + `design-mobile-app.md`（手写语义类）。

---

## 1. 强制规则（输出 Web 原型前）

1. **优先用组件库标签**：`<el-button>` `<el-input>` `<el-select>` `<el-table>` `<el-dialog>` `<el-alert>`
   `<el-form>` `<el-pagination>` `<el-tabs>` `<el-menu>` `<el-dropdown>` `<el-date-picker>` 等。
   只有库里**确实没有**的结构（如整页布局壳、特定卡片）才手写，且其配色/字号必须映射 token。
2. **禁止手搓库已提供的组件**：不得用裸 `<button class="...">` + 自定义 CSS 复刻按钮/输入/表格/弹窗。
3. **主题只换肤、不改结构**：通过「主题变量 / 覆盖样式层」把 token 注入组件库，不要逐个组件写内联 style。
4. **禁止魔法值**：颜色/圆角/字号映射到 §3（EP 变量）或 §4（EU 覆盖类）里登记的值；新增需先登记。
5. **主色取值（待设计确认）**：B 端两平台统一用 **图2 体系主色 `#E60012`**（与 `design-tokens.md` §1.2 一致，
   语义色用图2 组：成功 `#52C41A` / 警告 `#FAAD14` / 错误 `#F5222D` / 链接 `#1890FF`）。
   若设计最终拍板 `#FF2E2E`，只需改 §3.1 / §4.1 的主色与其派生档，无需改结构。

---

## 2. CDN 脚手架（原型免构建）

### 2.1 数字平台 · Vue3 + Element Plus

```html
<link rel="stylesheet" href="https://unpkg.com/element-plus/dist/index.css" />
<link rel="stylesheet" href="./theme-element-plus.css" /><!-- token 换肤层，见 §3 -->
<script src="https://unpkg.com/vue@3/dist/vue.global.js"></script>
<script src="https://unpkg.com/element-plus"></script>
<script src="https://unpkg.com/@element-plus/icons-vue"></script>
```

挂载：

```js
const app = Vue.createApp({ /* ... */ });
app.use(ElementPlus);
for (const [k, c] of Object.entries(ElementPlusIconsVue)) app.component(k, c);
app.mount('#app');
```

### 2.2 开放平台 · Vue2 + Element UI

```html
<link rel="stylesheet" href="https://unpkg.com/element-ui/lib/theme-chalk/index.css" />
<link rel="stylesheet" href="./theme-element-ui.css" /><!-- token 覆盖层，见 §4 -->
<script src="https://unpkg.com/vue@2/dist/vue.js"></script>
<script src="https://unpkg.com/element-ui/lib/index.js"></script>
```

挂载：

```js
new Vue({ el: '#app' /* Element UI 通过 <script> 已全局注册 */ });
```

> 正式工程化时把 CDN 换成 npm 依赖与按需引入；token 映射方式不变。
> 生产环境请把版本**锁定**（如 `element-plus@2.8.x`、`element-ui@2.15.14`），勿长期裸跑 `latest`。

---

## 3. 数字平台换肤层 `theme-element-plus.css`（token → `--el-*`）

Element Plus 用 CSS 变量主题，运行时覆盖 `:root` 即可。主色派生档（light-3/5/7/8/9、dark-2）
按 EP 的 `mix(white/black, primary)` 算法对 `#E60012` 预计算，**与 `design-tokens.md` 的 Red 色阶一致**。

```css
:root {
  /* —— 主色（#E60012 体系；派生档=与白/黑按 EP 算法混合）—— */
  --el-color-primary:          #e60012;
  --el-color-primary-light-3:  #ee4d59;  /* hover 量级，≈ design Red-4/5 */
  --el-color-primary-light-5:  #f38089;
  --el-color-primary-light-7:  #f8b3b9;
  --el-color-primary-light-8:  #faccd0;
  --el-color-primary-light-9:  #fde6e7;  /* 浅底/选中底，≈ design Red-1 */
  --el-color-primary-dark-2:   #b8000e;  /* active 按下，= design Red-7 */

  /* —— 语义色（图2 组）—— */
  --el-color-success:          #52c41a;
  --el-color-warning:          #faad14;
  --el-color-danger:           #f5222d;
  --el-color-error:            #f5222d;
  --el-color-info:             #8c8c8c;

  /* —— 文本色（图2 中性）—— */
  --el-text-color-primary:     #262626;  /* 主文案 */
  --el-text-color-regular:     #595959;  /* 常规正文 */
  --el-text-color-secondary:   #8c8c8c;  /* 次要/说明 */
  --el-text-color-placeholder: #bdbcbd;  /* 占位 */
  --el-text-color-disabled:    #c0c4cc;

  /* —— 边框 / 填充 / 背景 —— */
  --el-border-color:           #d9d9d9;
  --el-border-color-light:     #e6e6e6;
  --el-border-color-lighter:   #f0f0f0;
  --el-border-color-extra-light:#f5f5f5;
  --el-fill-color:             #f5f5f5;
  --el-fill-color-light:       #fafafa;  /* 表头底 */
  --el-fill-color-lighter:     #fafafa;
  --el-bg-color:               #ffffff;  /* 卡片/内容区 */
  --el-bg-color-page:          #f5f5f5;  /* 页面底 */

  /* —— 圆角 / 字体 / 字号 —— */
  --el-border-radius-base:     4px;      /* 按钮/输入/卡片 = Medium */
  --el-border-radius-small:    2px;
  --el-font-family: "PingFang SC","Noto Sans SC","Microsoft YaHei",sans-serif;
  --el-font-size-base:         14px;
}

/* 弹窗大圆角（design §5 Large 8px）+ 表头加粗（design §9） */
.el-dialog { border-radius: 8px; }
.el-table th.el-table__cell { background: var(--el-fill-color-light); font-weight: 600; }
/* 链接/操作列用图2 链接蓝（与红色主色区分） */
.el-link.is-link, .el-table .cell .el-button.is-link { color: #1890ff; }
```

**尺寸已天然对齐**：EP `size="large/default/small"` = **40 / 32 / 24px**，与 `design-tokens.md` §7 按钮高度一致，
直接用 `size` 属性，不要手改高度。

---

## 4. 开放平台覆盖层 `theme-element-ui.css`（token → `.el-*`）

Element UI 2.x **不使用 CSS 变量**（SCSS 编译期生成），原型免构建时用「覆盖类」换肤。
下表为**主色 `#E60012` 起步覆盖**，按需扩展（switch、tag、pagination、tabs、radio/checkbox 等）。

```css
/* —— 主按钮 —— */
.el-button--primary { background:#e60012; border-color:#e60012; }
.el-button--primary:hover,
.el-button--primary:focus { background:#f38089; border-color:#f38089; }
.el-button--primary:active { background:#b8000e; border-color:#b8000e; }
.el-button--primary.is-disabled,
.el-button--primary.is-disabled:hover { background:#f8b3b9; border-color:#f8b3b9; }

/* —— 文字按钮 / 链接（图2 链接蓝）—— */
.el-button--text { color:#1890ff; }
.el-link--primary { color:#1890ff; }

/* —— 输入框 focus（主色描边）—— */
.el-input__inner:focus,
.el-textarea__inner:focus,
.el-select .el-input.is-focus .el-input__inner { border-color:#e60012; }

/* —— 表格（design §9：浅灰表头、加粗、行 hover）—— */
.el-table th { background:#fafafa; color:#262626; font-weight:600; }
.el-table td, .el-table th.is-leaf { border-bottom-color:#f0f0f0; }
.el-table--enable-row-hover .el-table__body tr:hover>td { background:#e6f4ff; }

/* —— 单选/复选/开关 选中态主色 —— */
.el-radio__input.is-checked .el-radio__inner,
.el-checkbox__input.is-checked .el-checkbox__inner { background:#e60012; border-color:#e60012; }
.el-radio__input.is-checked+.el-radio__label,
.el-checkbox__input.is-checked+.el-checkbox__label { color:#e60012; }
.el-switch.is-checked .el-switch__core { background:#e60012; border-color:#e60012; }

/* —— 分页 / 标签页 当前态主色 —— */
.el-pager li.active, .el-pager li:hover { color:#e60012; }
.el-tabs__item.is-active { color:#e60012; }
.el-tabs__active-bar { background:#e60012; }

/* —— 全局字体 / 圆角 —— */
body, .el-button, .el-input__inner {
  font-family:"PingFang SC","Noto Sans SC","Microsoft YaHei",sans-serif;
}
.el-button, .el-input__inner, .el-card { border-radius:4px; }
.el-dialog { border-radius:8px; }
```

**尺寸**：Element UI `size="medium/small/mini"` 默认高 **36 / 32 / 28px**，与 design 的 40/32/24 略有出入；
原型以默认尺寸为主，若需严格 40/32/24 再在覆盖层加 `height/padding`，并登记到本节。

---

## 5. 组件对照表（design 规范 ↔ 组件库标签）

| design-tokens 章节 | 数字平台（EP） | 开放平台（EU） |
|--------------------|----------------|----------------|
| §7 按钮 | `<el-button type="primary/default">` | `<el-button type="primary/default">` |
| §8 输入框 | `<el-input>` / `<el-select>` | `<el-input>` / `<el-select>` |
| §9 表格 | `<el-table>` + `<el-table-column>` | `<el-table>` + `<el-table-column>` |
| §10 Alert | `<el-alert>` | `<el-alert>` |
| §11 Modal | `<el-dialog>` + `<template #footer>` | `<el-dialog>` + `slot="footer"` |
| 表单 | `<el-form>` + `<el-form-item>` | `<el-form>` + `<el-form-item>` |
| 分页 | `<el-pagination>` | `<el-pagination>` |
| 导航/菜单 | `<el-menu>` / `<el-tabs>` | `<el-menu>` / `<el-tabs>` |

> 弹窗底栏按 §11：右对齐「取消（default）+ 确认（primary）」。Alert 用 `:closable` 控制右侧关闭 X。

---

## 6. 自检（输出代码前）

- [ ] 已判断平台并选对栈（数字=Vue3/EP，开放=Vue2/EU），未混用。
- [ ] 库已有的组件**没有**被手写复刻。
- [ ] 颜色/圆角/字号来自换肤层变量或覆盖类，无散落未登记 HEX。
- [ ] 「待设计确认」主色按本文件取 `#E60012`，并在回复中说明。
- [ ] 移动端页面没误用本文件（应走 §13）。

---

## 7. 变更记录

| 日期 | 说明 |
|------|------|
| 2026-06-02 | 初版：建立数字/开放平台 → Vue3+EP / Vue2+EU 框架绑定与 token 换肤映射 |
