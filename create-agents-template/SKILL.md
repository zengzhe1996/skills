---
name: create-agents-template
description: 将项目根目录的 AGENTS.md 生成为统一模板文件。When user asks to create, restore, regenerate, or initialize AGENTS.md/agents.md in the repo root, use this skill and run scripts/create_agents_md.sh.
---

# Create Root AGENTS.md Template

执行下面的脚本，把 skill 内置模板写入当前项目根目录：

```bash
bash .agents/skills/create-agents-template/scripts/create_agents_md.sh
```

## 执行规则

1. 先在仓库根目录执行脚本（默认输出到当前目录的 `AGENTS.md`）。
2. 只覆盖根目录 `AGENTS.md`，不改项目结构。
3. 完成后提示已创建路径与来源模板。

## 可选用法

指定目标目录（用于非当前目录场景）：

```bash
bash .agents/skills/create-agents-template/scripts/create_agents_md.sh /path/to/project
```
