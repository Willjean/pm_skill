# cursor-config-sync

跨电脑同步 Cursor 个人配置：**全局 Skill** + **TCL 设计规范文档**。
通过「仓库为唯一真源 + 符号链接到固定位置」实现，编辑任意一端都同步，无副本漂移。

## 目录结构

```
cursor-config-sync/
├── skills/tcl-design-system/SKILL.md   # 全局 Skill（做 UI/前端/原型自动加载）
├── design-system/                      # TCL 设计规范（被 skill/规则按绝对路径引用）
│   ├── design-tokens.md
│   ├── design-frontend-frameworks.md
│   ├── design-mobile-app.md
│   ├── templates/                      # 两个已套主题的起步模板
│   └── .cursor/rules/tcl-design-system.mdc
├── setup.sh                            # 新电脑一键建软链
└── README.md
```

## 软链映射（本机已生效）

| 仓库内真源 | 软链到（固定位置） | 作用 |
|------------|--------------------|------|
| `skills/tcl-design-system` | `~/.cursor/skills/tcl-design-system` | 全局 Skill 生效 |
| `design-system` | `~/Documents/02TCL光伏/05运营平台/06AItool/01design-system` | 规则/skill 的绝对路径引用 |

## 日常用法：改了规范 / Skill 后同步上去

在本机编辑 `skills/` 或 `design-system/`（含 `.mdc`、模板）后，把变更推到云端：

```bash
cd ~/cursor-config-sync
git add -A && git commit -m "更新设计规范" && git push
```

> 软链已让真源指向本仓库，所以无论你是在 `~/.cursor/skills/...`、`06AItool/01design-system`
> 还是直接在 `~/cursor-config-sync` 里改，改动都落在本仓库，`git add -A` 即可一并提交。

其它电脑拉取最新：

```bash
cd ~/cursor-config-sync && git pull
```

## 新电脑使用步骤

```bash
git clone <你的私有仓库地址> ~/cursor-config-sync
cd ~/cursor-config-sync
bash setup.sh          # 建立两处符号链接（已存在真实文件会自动备份）
```

> 各机器保持**相同用户名**（`~/Documents/02TCL光伏/...` 路径一致），绝对路径引用才不会断。
> 用户名/路径不同也无妨：核心约束已内联进 `SKILL.md`，仍可兜底生效。

## 关联私有远端并推送

```bash
cd ~/cursor-config-sync
git remote add origin <你的私有仓库地址>   # 例：git@github.com:<你>/cursor-config-sync.git
git add -A && git commit -m "init: cursor skill + TCL design system"
git push -u origin main
```

## 撤销（恢复成普通文件夹）

```bash
rm ~/.cursor/skills/tcl-design-system
cp -R ~/cursor-config-sync/skills/tcl-design-system ~/.cursor/skills/tcl-design-system
# design-system 同理：删软链后从仓库 cp -R 回原位
```

## 注意

- 本仓库**独立于** `~` 那个家目录 git 仓库，互不影响；不要把本配置 push 到家目录的远端。
- `mcp.json` 含密钥，不纳入同步，新机需重配。
