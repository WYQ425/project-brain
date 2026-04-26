# project-brain 实战使用教程

> 这份教程不讲抽象理念，重点讲：**你平时到底怎么用 `project-brain`，以及在当前三层架构下怎么配合使用。**

## 你现在应该先看哪份文档

如果你现在的目标是：**马上开始用**，那我建议你按这个顺序看：

### 1. 首先看这份
- `docs/project-brain-实战使用教程.md`

因为它回答的是：
- 你今天立刻怎么用
- 不同场景下该怎么下指令
- Claude / Codex / 三层协作时怎么配合

### 2. 然后再看这个
- `README.md`

因为它适合快速总览：
- 这个仓库是什么
- 当前推荐架构是什么
- 核心最小工作流是什么

### 3. 最后按需看这个
- `docs/four-layer-architecture.md`

因为它更偏：
- 架构理解
- 为什么固定成三层
- 每层边界是什么

如果你现在只想立刻上手，**优先看这份实战教程就够了**。

---

## 先讲结论

如果你已经装好了：
- `project-brain`
- `gstack`
- `claude-mem`

那么你现在已经可以按当前推荐架构稳定使用了。

`claude-memory-compiler` 已经从这套方案里移除，不再考虑。

真正最重要的习惯依然只有两条：

1. **开始前：先让 agent 读取 AI-BRAIN**
2. **结束前：让 agent 更新 NOW.md + HANDOFF.md**

其他层是在这两个动作之上增强你，不是替代它们。

---

## 当前推荐使用顺序

### Step 1：先读 `project-brain`
先读取：
- `AI-BRAIN/NOW.md`
- `AI-BRAIN/HANDOFF.md`
- `AI-BRAIN/DECISIONS.md`
- `AI-BRAIN/RULES.md`
- `AI-BRAIN/PITFALLS.md`

### Step 2：再用 `claude-mem`
补最近几轮刚发生过什么。

### Step 3：再用 `gstack`
推动当前任务的执行节奏：
- 计划
- 实现
- 测试
- review
- 交付

### Step 4：完成后写回 `project-brain`
更新：
- `NOW.md`
- `HANDOFF.md`
- 必要时补 `DECISIONS / RULES / PITFALLS / LESSONS`

一句话记忆：

> **先读项目脑，再补近期记忆，再推进工作流，最后写回项目脑。**

---

## 你现在应该怎么理解它

`project-brain` 的核心作用不是替你“自动记住所有聊天”。

它真正做的是：
- 在 repo 内建立 `AI-BRAIN/`
- 让 Claude / Codex / 子 agent 共享同一份项目真相源
- 把当前状态、handoff、决策、规则、坑点、经验沉淀到项目里

所以它最适合解决的是：
- 新会话继续时失忆
- Claude 和 Codex 接力困难
- 同一个坑反复踩
- 重大决策过几天又重新讨论

---

# 一、按真实场景来用

## 场景 1：刚开始一个新项目

### 你应该说什么

```text
Initialize a project brain for this repo. Scan the repo and create AI-BRAIN.
```

或者中文：

```text
给这个仓库初始化 project-brain，扫描项目并创建 AI-BRAIN。
```

### 预期结果

应该生成：

```text
AI-BRAIN/
  NOW.md
  HANDOFF.md
  DECISIONS.md
  RULES.md
  PITFALLS.md
  LESSONS.md
  ADR/
  MODULES/
```

### 这一步的意义

以后这个项目的关键上下文，不再只活在聊天记录里，而是活在 repo 里。

---

## 场景 2：第二天继续昨天的项目

这是最常见、也最值钱的使用方式。

### 开始时不要直接说

```text
修一下昨天那个 bug
```

### 你应该先说

```text
Before coding, load AI-BRAIN and tell me the current focus, risks, and exact next step.
```

或者中文：

```text
开始干活前，先读取 AI-BRAIN，告诉我当前 focus、风险和最具体的下一步。
```

### 为什么要这么做

因为你现在还没装 `claude-mem` 这一层，
所以“自动回忆最近上下文”的能力还不完整。

此时最稳的做法就是：

> **显式要求 agent 先读 `AI-BRAIN/`。**

### 它应该重点读哪些文件

- `AI-BRAIN/NOW.md`
- `AI-BRAIN/HANDOFF.md`
- `AI-BRAIN/DECISIONS.md`
- `AI-BRAIN/RULES.md`
- `AI-BRAIN/PITFALLS.md`

---

## 场景 3：Claude 负责规划，Codex 负责执行

这很适合你。

### 第一步：Claude 做规划

你对 Claude 说：

```text
Load AI-BRAIN, review the current state, make a plan, and update HANDOFF for Codex.
```

### 第二步：Codex 接手执行

你对 Codex 说：

```text
Read AI-BRAIN/NOW.md and HANDOFF.md, then execute the exact next step.
```

### 第三步：Codex 完成后写回

```text
After finishing, update NOW.md and HANDOFF.md. If you found a reusable pitfall or rule, write it back too.
```

### 这个场景的本质

不是“Claude 替 Codex 记住”，而是：

> **让 Claude 和 Codex 都读同一个 repo-local truth source。**

也就是 `AI-BRAIN/`。

---

## 场景 4：修一个 bug，但希望以后别再踩同样的坑

### 你可以这样下指令

```text
Load the project brain, fix this bug, and if the root cause is reusable, update PITFALLS or RULES.
```

### 怎么区分写到哪里

#### 写 `PITFALLS.md`
适合：
- 这是一次踩坑
- 还没上升成长期硬约束
- 但以后很容易再踩

#### 写 `RULES.md`
适合：
- 这个问题不是偶然
- 已经明确形成“以后必须遵守”的约束

### 举例

比如这次发现：
- 某个目录是生成产物，不能手改
- 某个脚本必须先跑 migration 再 build
- 某个配置字段在线上不能随意改

这类内容不该只停留在聊天里，应该落回 `AI-BRAIN/`。

---

## 场景 5：做了一个重要技术决策

### 你应该说

```text
Record this decision in DECISIONS and create an ADR if needed.
```

### 什么情况适合升 ADR

- 架构边界
- 数据模型
- 技术选型
- 运行时 / 部署方案
- 难以回滚的取舍

### 这样做的价值

以后不会反复问：
- 当时为什么这么选？
- 有没有考虑替代方案？
- 为什么后来不改？

---

## 场景 6：今天先停工，明天继续

这是 `project-brain` 最该发光的地方。

### 下班前你应该说

```text
Before we stop, update NOW.md and HANDOFF.md for tomorrow.
```

### 至少应该写进去什么

#### `NOW.md`
- current phase
- current focus
- done in this round
- exact next step

#### `HANDOFF.md`
- what changed
- verified
- not verified
- open risks
- exact next action
- read these first

### 这是最值得养成的习惯

如果你只记一个习惯，就记这个：

> **每次开始前 load AI-BRAIN，每次结束前 update NOW + HANDOFF。**

---

# 二、你平时最常用的指令模板

## 开始工作前

```text
Load AI-BRAIN and orient yourself before coding.
```

## 继续昨天工作

```text
Read AI-BRAIN and summarize current focus, risks, and exact next step.
```

## Claude -> Codex handoff

```text
Write a handoff for Codex in AI-BRAIN.
```

## Codex -> Claude handoff

```text
Write a handoff for Claude in AI-BRAIN.
```

## 修 bug 并写回坑点

```text
Fix the bug and update PITFALLS or RULES if the root cause is reusable.
```

## 记录长期决策

```text
Update DECISIONS and create an ADR if this is a major long-lived decision.
```

## 收工前

```text
Update NOW.md and HANDOFF.md before we stop.
```

---

# 三、你现在最该怎么用（最小工作流）

如果你不想一次记太多，就按下面这个最小流程用：

## Step 1：开始前

```text
Load AI-BRAIN before coding.
```

## Step 2：做事
正常让 Claude / Codex 干活。

## Step 3：结束前

```text
Update the project brain after this task.
```

## Step 4：如果有交接

```text
Write a handoff in AI-BRAIN.
```

这已经足够让你比“完全靠聊天记录”强很多。

---

# 四、你现在缺的是什么

如果想把这套系统从“能用”升级到“顺手”，接下来最值得补的是：

## 1. workflow continuity layer
你原本设想中的 `gstack` 一类能力。

因为你现在最缺的，不是知识有没有落盘，
而是：

> **任务怎么在多轮中顺滑接着干。**

## 2. recent memory layer
也就是 `claude-mem`。

这样 Claude 才更容易自动想起最近几轮做过什么。

## 3. knowledge distillation layer
也就是 `claude-memory-compiler`。

这个优先级最低，因为它是长期增强，不是眼下最卡你的部分。

---

# 五、最后的建议

你现在不要把目标设成“一次装完整四层”。
更现实、更稳的顺序是：

1. **先把 `project-brain` 用顺**
2. **先养成开始前读、结束前写的习惯**
3. **再补 workflow continuity**
4. **再补 recent memory / compiler**

一句话总结：

> **你现在已经可以用了，而且最实用的用法就是：开始前读 AI-BRAIN，结束前写 NOW + HANDOFF。**
