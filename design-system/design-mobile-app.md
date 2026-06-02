# TCL 展业 App · 移动端表单设计说明

> 与 `design-tokens.md` **§13** 配套。权威样例 HTML：  
> `02展业/03 PRD/2026/Q2/07共有产权声明函/app代理商与管理端/2.2.1-订单详情-踏勘/申请信息-产权表单/2.2.1-申请信息-产权表单.html`  
> 样式表：`…/07共有产权声明函/styles/app-mobile-form.css`

---

## 1. 页面信息架构（以「申请信息 · 产权信息」为例）

```
.app-device
├── .app-watermark          # 测试环境水印（可选）
├── .app-status             # 系统状态栏（原型）
├── .app-nav                # 页级导航：返回 + 标题「申请信息」
├── .app-fab                # 右上悬浮球（语言/地区）
├── .app-scroll             # 主滚动区
│   ├── .app-section-title  # 分区：「产权信息」
│   ├── .app-row × N        # 表单项
│   ├── .app-hint × N       # 温馨提示
│   └── …
├── .app-footer             # 固定底栏
│   └── .app-btn-save       # 「保存」
└── .app-home-indicator     # iOS 底部横条示意
```

---

## 2. 表单行内容模式

| 场景 | 左侧标签示例 | 右侧展示 | 右侧附加 |
|------|--------------|----------|----------|
| 枚举选择 | 产权归属 | 已选值「多人共有」 | Chevron `›` |
| 数字选择 | 其他共有人数 | 已选值「2」 | Chevron |
| 姓名（已扫） | 共有人1姓名 | `.app-row-value--strong` | `.app-id-scan` |
| 证件号（已填） | 共有人1身份证号 | 加粗黑色字符串 | — |
| 姓名（未扫） | 共有人2姓名 | `.app-row-value--placeholder` | `.app-id-scan` |
| 手机号（未填） | 共有人2手机号码 | 占位「请输入」 | — |
| 特殊情况 | 共有人1特殊情况 | 已选「无」 | Chevron |

**布局规则**：标签左对齐；值与 Chevron 包在 `.app-row-control` 内 **右对齐**（`justify-content: flex-end`）；带扫描使用 `.app-row--with-icon`（标签 + 右对齐值 + 扫描按钮）。

---

## 3. CSS 变量清单（复制到 `:root`）

```css
:root {
  --app-brand: #ff2e2e;
  --app-brand-save: #f5222d;
  --app-orange: #ff9a37;
  --app-bg: #ffffff;
  --app-text: #2c2e33;
  --app-text-title: #000000;
  --app-text-sub: #8a8c90;
  --app-placeholder: #bdbcbd;
  --app-line: #f0f0f0;
  --app-hint-bg: #f7f7f7;
  --app-font: "PingFang SC", "Noto Sans SC", "Microsoft YaHei", sans-serif;
  --app-width: 390px;
}
```

---

## 4. 状态与交互（原型级）

| 元素 | 默认 | 说明 |
|------|------|------|
| `.app-nav-back` | 透明底、22px `‹` | 真机接路由返回 |
| `.app-row` + Chevron | 整行可点（原型未接 JS） | 跳转选择器/-picker |
| `.app-id-scan` | 透明按钮 40px | 调起 OCR/相机 |
| `.app-btn-save` | 红底白字 | 提交表单 |
| `.app-fab` | 橙球 | 非本需求必需时可按业务隐藏 |

---

## 5. 无障碍

- 导航、扫描、保存、悬浮球须提供 `aria-label`。  
- 水印 `aria-hidden="true"`。  
- 设备壳可用 `role="application"` + `aria-label` 描述页面。

---

## 6. 禁止项

- 勿在移动端表单使用 Web **§7～§11** 的 32px 输入框、40px 表格行、Modal 双按钮底栏样式。  
- 勿将运营平台链接色 `#4D75FF` 用作 App 主按钮。  
- 勿省略底栏安全区留白（`padding-bottom` / Home Indicator）。

---

## 7. 变更记录

| 日期 | 说明 |
|------|------|
| 2026-05-18 | 自 `申请信息-产权表单.html` 提炼初版，并入 `design-tokens.md` §13 |
