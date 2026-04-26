# 三层架构说明

这个仓库当前推荐的是：

> **三层协作架构**

不再包含 `claude-memory-compiler`，也不再把长期知识编译器视为系统的一部分。

---

## 第 1 层：`project-brain`
**repo-local 真相源层**

这是本仓库的核心。

负责：
- 初始化和维护 `AI-BRAIN/`
- 记录当前状态、handoff、决策、规则、坑点、经验、模块笔记
- 给所有 agent 提供同一份 repo-visible truth

它回答的问题是：

> **这个项目里，哪些事实应该被长期知道？**

---

## 第 2 层：workflow continuity layer
**工作流连续层**

典型代表：
- [`gstack`](https://github.com/garrytan/gstack)

负责：
- plan / build / review / test / ship
- restore / checkpoint
- 多轮会话里的执行节奏

它回答的问题是：

> **任务应该怎么持续推进，而不是每轮都重新组织一次？**

---

## 第 3 层：recent memory layer
**近期记忆层**

典型代表：
- [`claude-mem`](https://github.com/thedotmack/claude-mem)

负责：
- recall 最近几轮发生了什么
- 减少重复解释
- 帮 agent 快速恢复近期上下文

它回答的问题是：

> **刚刚最近发生过什么？**

---

## 为什么去掉 `claude-memory-compiler`

因为当前决策已经明确：

> **不要这个。**

原因不是它理论上没价值，而是它在你的环境里会引入额外脆弱性：
- 代理链路
- SDK 兼容性
- hook 失败风险

而我们现在优先的是：

> **稳定、简单、可持续使用。**

所以新的结构就是三层，不再保留第四层，也不再写“可选 compiler”。

---

## 新的推荐协作顺序

### 1. 先读 `project-brain`
优先读取：
- `NOW.md`
- `HANDOFF.md`
- `DECISIONS.md`
- `RULES.md`
- `PITFALLS.md`

因为 repo 内真相源应该先于“聊天记忆”。

### 2. 再调 `recent memory`
也就是像 `claude-mem` 这样的层，补“最近几轮刚做过什么”。

### 3. 再让 workflow layer 推动工作流
也就是像 `gstack` 这样的层，推进：
- 现在该做计划、实现、测试还是 review
- 当前工作在流程中的位置

### 4. 完成后写回 `project-brain`
把结果沉淀进：
- `NOW.md`
- `HANDOFF.md`
- 必要时更新 `DECISIONS / RULES / PITFALLS / LESSONS`

---

## 这是否意味着把 compiler 整合进 `project-brain`

不是。

新的决策不是“换一种方式保留 compiler”，而是：

> **直接不要 `claude-memory-compiler`。**

也不建议把它的 hook / SDK 依赖整合进 `project-brain`。

`project-brain` 应该继续保持：
- 简单
- 稳定
- repo-local
- 不依赖额外脆弱链路

---

## 新架构下你怎么用

### 日常开工前
```text
先读取 AI-BRAIN，再回忆最近上下文，然后告诉我当前 focus、风险和最具体的下一步。
```

### 日常推进任务
```text
先读取 AI-BRAIN 和最近上下文，然后按当前工作流推进任务。完成后把关键变化写回 project-brain。
```

### 日常收工前
```text
更新 NOW.md 和 HANDOFF.md，写清楚今天做了什么、验证了什么、还剩什么、明天先做什么。
```

---

## 最终建议

当前环境下，推荐你采用：

- **必装**：`project-brain`
- **必装**：`gstack`
- **必装**：`claude-mem`
- **不要**：`claude-memory-compiler`

一句话总结：

> **把系统固定为三层，会更稳，也更适合你当前代理环境。**
