# AGENTS.md

## 项目说明

技术栈：

- Vue3
- JavaScript
- UnoCSS
- Element Plus （PC 端）
- Vant （移动端）

本文件用于约束 AI（如 ChatGPT、Copilot 等）在本项目中的所有代码生成与修改行为。

## 适用范围

- 适用于所有 Vue/TS/JS 前端代码改动。
- 目标：统一编码风格与样式表达，减少 review 成本。

## 全局强制规则（必须遵守）

- 所有代码必须严格遵守本文件规范
- 禁止擅自改变项目结构
- 禁止引入新的第三方依赖
- 优先复用已有组件 / 工具函数 / 样式规则
- 不允许随意修改已有接口结构或字段
- 所有样式优先使用 UnoCSS 原子类，禁止滥用 scoped CSS

## 强制规范

### 0. 组件库选型规范

- PC 端页面与组件开发，组件库优先使用 `Element Plus`。
- 移动端页面与组件开发，组件库优先使用 `Vant`。
- 如需跨端混用或不使用上述组件库，需在评审中说明原因（如设计约束、性能或兼容性）。

### 1. 函数规范

- 命名函数一律使用普通函数，不使用箭头函数承载命名逻辑。
- 推荐：

```ts
function handleSubmit() {}
function getTypeClass(item) {}
```

- 不推荐：

```ts
const handleSubmit = () => {}
const getTypeClass = item => {}
```

- 例外：
  - `Array.map/filter/reduce` 等短生命周期匿名回调可以使用箭头函数。
  - Promise 链中的一次性匿名回调可以使用箭头函数。

### 2. 组件命名规范

- 组件文件名与组件标签名统一使用大驼峰（PascalCase）。
- 推荐：`ChatInput.vue`、`CustomRepository.vue`、`<CustomRepository />`
- 禁止：`chat-input.vue`、`customRepository.vue`

### 3. UnoCSS 样式规范（严格对齐项目 `uno.config.ts`）

编写样式时优先使用原子类与项目已定义规则，不随意新增自定义 CSS。

#### 3.1 已定义快捷类（shortcuts）

- `screen`：`w-screen h-screen`
- `flex-center`：`flex justify-center`
- `flex-center-center`：`flex justify-center items-center`
- `flex-center-end`：`flex justify-center items-end`
- `flex-start-center`：`flex justify-start items-center`
- `flex-start-end`：`flex justify-start items-end`
- `flex-end`：`flex justify-end`
- `flex-end-center`：`flex justify-end items-center`
- `flex-end-end`：`flex justify-end items-end`
- `flex-between`：`flex justify-between`
- `flex-between-center`：`flex justify-between items-center`
- `flex-around`：`flex justify-around`
- `flex-around-center`：`flex justify-around items-center`
- `flex-col`：`flex flex-col`
- `flex-col-center`：`flex flex-col items-center`
- `flex-col-start-end`：`flex flex-col justify-start items-end`
- `flex-col-center-start`：`flex flex-col justify-center items-start`
- `flex-col-center-center`：`flex flex-col justify-center items-center`
- `flex-col-center-end`：`flex flex-col justify-center items-end`
- `flex-col-end-start`：`flex flex-col justify-end items-start`
- `flex-col-end-center`：`flex flex-col justify-end items-center`
- `flex-col-end-end`：`flex flex-col justify-end items-end`
- `absolute-center`：`absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2`

#### 3.2 颜色规则

- 文本色支持：
  - `text-#HEX`（3-8位十六进制）
  - `text-colorName`（英文颜色名）
- 背景色支持：
  - `bg-#HEX`（3-8位十六进制）
  - `bg-colorName`（英文颜色名）

示例：

- `text-#2A2D32`
- `bg-#F5F6FA`
- `text-white`

#### 3.3 边框规则

- 方向缩写：`t/r/b/l` 分别代表 `top/right/bottom/left`。
- 实线：
  - 全边框：`br-#HEX`、`br-{size}-#HEX`
  - 单边框：`br-{t|r|b|l}-#HEX`、`br-{t|r|b|l}-{size}-#HEX`
- 虚线（在末尾追加 `-dashed`）：
  - 全边框：`br-#HEX-dashed`、`br-{size}-#HEX-dashed`
  - 单边框：`br-{t|r|b|l}-#HEX-dashed`、`br-{t|r|b|l}-{size}-#HEX-dashed`

示例：

- `br-#DDE0EA`
- `br-b-#F0F1F5`
- `br-2-#DDE0EA-dashed`

#### 3.4 渐变规则

- 文字渐变：
  - `text-gradient-#C1-#C2`
  - `text-{t|r|b|l}-#C1-#C2`
- 背景渐变：
  - `bg-gradient-#C1-#C2`
  - `bg-{t|r|b|l}-#C1-#C2`
- 方向映射：`t/r/b/l` 对应 `top/right/bottom/left`。

示例：

- `text-b-#3478FF-#6C3CFF`
- `bg-gradient-#4E77FF-#896EFB`

#### 3.5 宽高联动规则

- `wh-{size}` 同时设置宽高。

示例：

- `wh-24px`
- `wh-2rem`
- `wh-50%`

#### 3.6 rem/px 规则认知

- 项目启用了 rem→px 处理（`BASE_FONT_SIZE = 4`），包含 `preflights.theme.process` 与 `postprocess` 两层处理，避免手写与该策略冲突的额外换算逻辑。

#### 3.7 Uno 预设与能力认知

- 已启用 `presetWind4`、`presetAttributify`、`presetIcons(scale: 1.2)`。
- 已启用 `transformerDirectives` 与 `transformerVariantGroup`。
- 开发时可正常使用 Attributify 与分组变体语法，但需保持可读性，不堆叠过长 class。

## 实施顺序（每次改动都执行）

1. 先确认函数是否为普通函数写法。
2. 新增/重命名组件时检查是否为大驼峰。
3. 写样式时优先 UnoCSS 原子类，按 `uno.config.ts` 规则拼装类名。
4. 只有原子类无法表达时，才补充最小化 scoped 样式。

## 代码评审检查清单

- [ ] PC 端是否优先使用 `Element Plus`，移动端是否优先使用 `Vant`。
- [ ] 命名函数是否全部为普通函数。
- [ ] 组件文件名与使用标签是否大驼峰。
- [ ] 颜色/边框/渐变/宽高是否优先使用项目 UnoCSS 规则。
- [ ] 是否避免了可由 UnoCSS 表达的冗余 CSS。
