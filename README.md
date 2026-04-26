# project-brain

一个面向 Claude、Codex 等 coding agent 的 **repo-local 项目脑 skill**。

这个仓库聚焦两件事：

1. 提供 `project-brain` skill 本体
2. 说明一套适合跨会话、多阶段开发的 **三层协作架构**

---

## 这个仓库里有什么

- `project-brain/` —— skill 本体
- `docs/four-layer-architecture.md` —— 三层架构说明
- `docs/project-brain-v2-design-notes.md` —— `project-brain v2` 设计摘要
- `docs/project-brain-实战使用教程.md` —— 中文实战教程（按真实场景写）
- `scripts/install-project-brain.ps1` —— Windows 安装脚本
- `scripts/install-project-brain.sh` —— Linux 安装脚本

---

## 当前推荐架构是什么

### 第 1 层：`project-brain`
**repo 内真相源层**

负责：
- 初始化和维护 `AI-BRAIN/`
- 记录当前状态、handoff、决策、规则、坑点、经验、模块笔记
- 让 Claude / Codex / 子 agent 共享同一份 repo-visible truth

### 第 2 层：workflow continuity layer
**工作流连续层**

典型代表：
- [`gstack`](https://github.com/garrytan/gstack)

负责：
- plan / build / review / test / ship
- restore / checkpoint
- 让工作流在多轮会话里持续推进

### 第 3 层：recent memory layer
**近期会话记忆层**

典型代表：
- [`claude-mem`](https://github.com/thedotmack/claude-mem)

负责：
- 回忆最近几轮做了什么
- 减少重复解释
- 帮 Claude 更快进入上下文

> 当前决策：**彻底去掉 `claude-memory-compiler`，不再作为架构的一部分。**

更多说明见：
- `docs/four-layer-architecture.md`

---

## 这三层怎么配合使用

最重要的理解方式是：

- `project-brain`：负责 **项目里应该长期知道什么**
- `gstack`：负责 **工作怎么持续推进**
- `claude-mem`：负责 **最近刚发生了什么**

### 一个典型工作流

#### 1. 开始前先读 `project-brain`
先读取：
- `AI-BRAIN/NOW.md`
- `AI-BRAIN/HANDOFF.md`
- `AI-BRAIN/DECISIONS.md`
- `AI-BRAIN/RULES.md`
- `AI-BRAIN/PITFALLS.md`

#### 2. 再用 `claude-mem` 回忆最近上下文
它补的是“最近几轮刚做过什么”。

#### 3. 再用 `gstack` 推动工作流
它负责推进：
- 现在该 plan、build、review、test 还是 ship
- 当前任务在流程里的位置

#### 4. 完成后写回 `project-brain`
更新：
- `NOW.md`
- `HANDOFF.md`
- 必要时更新 `PITFALLS / RULES / DECISIONS / LESSONS`

---

## 实战场景

### 场景 1：新项目初始化

对 agent 说：

```text
Initialize a project brain for this repo. Scan the repo and create AI-BRAIN.
```

### 场景 2：第二天继续昨天的工作

```text
Before coding, load AI-BRAIN and tell me the current focus, risks, and exact next step.
```

### 场景 3：Claude 负责规划，Codex 负责执行

先对 Claude：

```text
Load AI-BRAIN, recall recent context, make a plan, and update HANDOFF for Codex.
```

再对 Codex：

```text
Read AI-BRAIN/NOW.md and HANDOFF.md, recall recent context, then execute the exact next step.
```

### 场景 4：收工前给明天留接力信息

```text
Before we stop, update NOW.md and HANDOFF.md for tomorrow.
```

完整中文教程见：
- `docs/project-brain-实战使用教程.md`

---

## skill 结构

`project-brain` skill 管理如下结构：

```text
AI-BRAIN/
  NOW.md
  HANDOFF.md
  DECISIONS.md
  RULES.md
  PITFALLS.md
  LESSONS.md
  ADR/
    _template.md
  MODULES/
    _template.md
```

---

## 参考与致敬

这个仓库受以下项目启发：

- [affaan-m/everything-claude-code](https://github.com/affaan-m/everything-claude-code)
- [ComposioHQ/awesome-claude-skills](https://github.com/ComposioHQ/awesome-claude-skills)
- [garrytan/gstack](https://github.com/garrytan/gstack)
- [thedotmack/claude-mem](https://github.com/thedotmack/claude-mem)
- [coleam00/claude-memory-compiler](https://github.com/coleam00/claude-memory-compiler)

这些项目很多都比本仓库更大、更广。

本项目刻意保持更窄的边界：

> 专注于 repo-local 项目脑 skill，以及它在四层系统里的位置。

---

## 安装

### Windows

```powershell
./scripts/install-project-brain.ps1
```

### Linux

```bash
bash ./scripts/install-project-brain.sh
```

默认安装到：

- `~/.claude/skills/project-brain`
- `~/.codex/skills/project-brain`

在 Windows 上，`~` 对应你的用户目录。

---

## 手动安装

把 `project-brain/` 目录内容复制到：

- `~/.claude/skills/project-brain`
- `~/.codex/skills/project-brain`

确保最终目录结构是：

```text
project-brain/
  SKILL.md
  references/
  templates/
```

不要错误变成：

```text
project-brain/project-brain/
```

---

## 当前状态说明

这个仓库直接提供的是 **第 1 层：`project-brain`**。

如果你还没装 `gstack / claude-mem / claude-memory-compiler`，也没关系，`project-brain` 依然有很高的独立使用价值。

最实用的方式就是：
- 工作前显式要求 agent 读取 `AI-BRAIN/`
- 工作后显式要求 agent 更新 `NOW.md` 与 `HANDOFF.md`

---

## License

MIT
