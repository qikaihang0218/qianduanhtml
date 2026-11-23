# HTTP 状态码与 MIME 速查

> 源文件：[../HTTP状态码与MIME速查.html](../HTTP状态码与MIME速查.html)
> 页面标题：`HTTP 状态码与 MIME 速查 · HTTP Reference`
> 一句话定位：内置状态码、MIME、请求方法、常用请求头四张速查表的纯本地查表工具，搜索筛选点击即复制
> 本文所有键位、取值范围、格式清单与存储键均基于当前仓库源码核对。

---

## 1. 工具简介

四张内置数据表：HTTP 状态码（62 条，1xx–5xx）、MIME 类型（62 种）、HTTP 请求方法（9 种）、常用请求头（23 个）。每张表支持搜索与点击复制，状态码与 MIME 另有分类筛选按钮。

适合开发时快速查状态码含义、找文件扩展名对应的 MIME、确认请求方法是否幂等；不发起任何网络请求，也不做 HTTP 调试或抓包。

## 2. 快速开始

1. 双击 `HTTP状态码与MIME速查.html`，单文件无依赖，默认打开「状态码」页。
2. 状态码页：上方搜索框输入 `404` 或 `重定向`，或点 `4xx 客户端错误` 等分类按钮筛选；点击任意行复制该状态码数字。
3. 切到「MIME 类型」页：搜索 `json` / `image/png`，或按 `image/` 等前缀筛选；点击行复制 MIME 类型字符串。
4. 「请求方法」页列出 9 种方法及其幂等 / 缓存属性，点击行复制方法名。
5. 「常用请求头」页搜索 `Cache` / `CORS` 等，点击行复制 Header 名。

## 3. 界面与功能分区

- **顶部标签**：状态码 Status / MIME 类型 / 请求方法 Method / 常用请求头 Header 四个按钮。
- **状态码卡**：`#sSearch` 搜索框 + `#sCount` 计数 badge，六个分类按钮（全部 / 1xx / 2xx / 3xx / 4xx / 5xx），三列表格（状态码 / 名称 / 描述与用途），状态码按类别着色（1xx 青、2xx 绿、3xx 蓝、4xx 黄、5xx 红）。
- **MIME 卡**：`#mSearch` 搜索框 + `#mCount` badge，九个分类按钮（全部 / text / application / image / audio / video / font / model / multipart），三列表格（MIME / 扩展名 / 说明）。
- **请求方法卡**：三列表格（方法 / 幂等·缓存 / 说明），点击复制。
- **请求头卡**：`#hSearch` 搜索框，两列表格（Header / 说明·示例）。

## 4. 功能操作详解

1. **数据常量**：`STATUS` 为 `[code, name, desc]` 三元组数组（62 条）；`MIME` 为 `[type, ext, desc]`；`METHODS` 为 `[method, idempotent, desc]`，`HEADERS` 为 `[header, desc]`。全部写死在源码中。
2. **状态码分类**：`catOf(code)=Math.floor(code/100)`，筛选按钮 `data-c` 为 1–5，`renderStatus()` 按类别与搜索词联合过滤。
3. **MIME 分类**：按 `type.startsWith(cat)` 匹配前缀（如 `image/`），`renderMime()` 联合搜索词过滤。
4. **搜索高亮**：`hl(s,q)` 先 `esc()` 转义，再用转义后的关键词正则包 `<mark>`，不区分大小写。
5. **点击复制**：`bindCopy()` 给每个表格行挂 `onclick`，复制 `data-copy` 属性——状态码复制数字、MIME 复制类型串、方法复制方法名、Header 复制头名。
6. **响应式**：窄屏（≤760px）隐藏表格第三列（描述列），保留编码与名称。

## 5. 快捷键一览

**源码中没有 `keydown` 监听器**，无自定义快捷键。所有操作靠标签、搜索框与点击表格行。

| 操作 | 方式 |
| --- | --- |
| 切换分类 | 点分类按钮 |
| 切换表 | 点顶部标签 |
| 复制条目 | 点击对应表格行 |

## 6. 支持的输入输出格式

**状态码**：100–103、200–208、226、300–308、400–418、421–426、428、431、451、500–508、510、511，共 62 条，涵盖 RFC 7231 / 4918 / 6585 等常见与扩展状态。
**MIME**：text（html/css/js/json 等 10 项）、application（json/xml/pdf/zip/wasm 等 21 项）、image（png/jpeg/webp/svg 等 9 项）、audio（7 项）、video（6 项）、font（5 项）、model（2 项）、multipart（1 项）等共 62 种。
**请求方法**：GET / HEAD / POST / PUT / PATCH / DELETE / OPTIONS / TRACE / CONNECT。
**请求头**：Content-Type、Accept、Authorization、Cookie、Cache-Control、ETag、Origin、CORS 相关、HSTS、CSP 等 23 个。
**输出**：点击行复制对应字符串（无其他导出格式）。

## 7. 数据与隐私

- **零网络请求**：源码无 `fetch`、`XMLHttpRequest`、外部资源引用；数据全部内置（源码中 `XMLHttpRequest` 仅作为请求头说明文字出现，不是真实调用）。
- **存储**：仅主题偏好写入 `localStorage` 键 `httpref.theme.v1`；搜索词与筛选状态不持久化。
- **剪贴板**：`navigator.clipboard.writeText` 失败时降级到 `document.execCommand('copy')`。

## 8. 常见问题

**Q：为什么 301 和 308 都是永久重定向？**
A：301 可能把 POST 改为 GET，308 明确保留原请求方法；302 与 307 同理（后者保留方法）。

**Q：MIME 里 `text/javascript` 和 `application/javascript` 都有？**
A：前者是现代 HTML5 标准写法，后者是旧写法，两者都能被浏览器识别，表中都列出便于对照。

**Q：状态码分类按钮点了没反应？**
A：分类与搜索是「与」关系。若搜索框有内容，先清空搜索词再点分类，否则可能无匹配。

**Q：点击表格行复制的是数字还是名称？**
A：状态码页复制数字（如 `404`），MIME 页复制类型串，方法页复制方法名，Header 页复制头名——都取该行 `data-copy` 属性。

## 9. 技术实现要点（开发者）

- **数据即全部**：四个常量数组是工具的完整数据源，更新数据只需改数组，不需改渲染逻辑。
- **渲染函数**：`renderStatus()` / `renderMime()` / `renderMethods()` / `renderHeaders()` 各自过滤 + 生成 `<tr data-copy>` + 调 `bindCopy()` 挂事件。
- **HTML 注入防护**：所有数据经 `esc()` 转义后写入 `innerHTML`；`hl()` 先转义再高亮。
- **分类按钮**：`window._sCat` / `window._mCat` 保存当前分类，点击按钮更新并重新渲染。
- **主题**：`html[data-theme="light"]` 切 CSS 变量，偏好写入 `httpref.theme.v1`。

## 10. 二次修改指引（开发者）

- **加状态码 / MIME / Header**：直接在对应常量数组追加一条记录，格式见本文第 4 章第 1 点。
- **加分类**：在 `S_CATS` / `M_CATS` 数组加按钮定义，并确保 `catOf()` / `startsWith()` 过滤逻辑覆盖新分类。
- **改请方法属性**：`METHODS` 第二列是自由文本，可直接改「幂等 · 可缓存」标注。
- **新增 localStorage 键**：请在本文第 7 章同步登记。
- **注意事项**：保持零网络请求；新增数据后确认无重复项并同步更新 README 工具描述中的条数。

[返回文档索引](./README.md)
