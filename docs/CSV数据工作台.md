# CSV数据工作台

> 源文件：[../CSV数据工作台.html](../CSV数据工作台.html)
> 页面标题：`CSV 数据工作台 · CSV Desk`
> 一句话定位：内置 RFC4180 解析器的本地 CSV 查看器，支持自动识别分隔符、表头、筛选、列排序与 JSON / CSV 双向导出
> 本文所有键位、取值范围、格式清单与存储键均基于当前仓库源码核对。

---

## 1. 工具简介

粘贴文本或打开文件即解析，全部本地完成。三视图：表格（表头 / 列排序 / 筛选）、源文本（可直接编辑，200 ms 防抖重解析）、JSON 预览（按表头转对象数组，`JSON.stringify(...,2)`）。

适合快速查看 / 清洗中小 CSV、导出 JSON；不适合单元格编辑 / 公式（那是电子表格）、超大文件（DOM 整表渲染吃内存）、非 UTF-8 编码（`FileReader` 固定 UTF-8）。

## 2. 快速开始

1. 双击 `CSV数据工作台.html`，单文件无依赖。
2. 点 `载入示例`，得 5 行示例（`姓名/部门/入职日期/薪资`），默认勾选 `首行为表头`，标题栏 `行 5 / 列 4`。
3. 点列头排序：首次升序、再点降序，列头出现 `▲`/`▼`。
4. 筛选框输入 `技术`，只剩匹配行，状态栏 `显示 N 行 / 共 5 行`。
5. 点 `复制 JSON` / `复制 CSV`，或 `下载 CSV` 导出 `csvdesk_YYYY-MM-DD.csv`。
6. 也可把 CSV 粘进 `源文本`，或点 `打开 .csv` 选本地文件（`.csv`/`.txt`）。

## 3. 界面与功能分区

- **标题栏**：`▦` + 标题 + `CSV Desk`，`⌂`，`行 N`/`列 N` 徽标，`◐`（窄屏隐藏副标题与徽标）。
- **工具栏**：`载入示例`；`打开 .csv`（隐藏 file input，`accept=".csv,.txt"`）；分隔符下拉（自动识别 / 逗号 / 分号 / 制表符 Tab / 竖线 `|`）；`首行为表头` checkbox 默认勾选；筛选输入框 + `筛选` + `清除`；`复制 JSON`/`复制 CSV`/`下载 CSV`。
- **视图标签**：`表格`/`源文本`/`JSON 预览`，当前项蓝色下划线；切换靠 id 规则 `v` + 首字母大写（`table→vTable`）。
- **表格区**：表头 sticky 可排序；第一列为原始行号（索引+1，灰色右对齐）；偶数行斑马纹、悬停变蓝；无数据提示 `请先粘贴 CSV 或载入示例` / `没有匹配的行`。
- **状态栏**：`显示 N 行`/`共 N 行`/`分隔符：X` + 消息（如 `已载入 示例`、`已复制 JSON`）。

## 4. 功能操作详解

1. **自动识别**：`detect()` 取第一行非空内容，在 `, ; \t |` 中数出现次数取最多者，状态栏显示 `分隔符：,`（Tab 显示为 `Tab`）。手动选项的 `\t` 会 `.replace('\\t','\t')` 还原。
2. **解析**：`parseCSV()` 是 RFC4180 状态机——引号包裹、`""` 转义为字面引号、CRLF/LF、开头 BOM（`0xFEFF`）剥离；末尾空行过滤。
3. **筛选 / 排序**：筛选在所有列做大小写不敏感子串匹配，输入 150 ms 防抖，`筛选`按钮立即生效；点列头同列再点翻转方向、换列从升序开始。比较器：两值都能 `Number()` 且非空则按数值，否则 `localeCompare('zh-CN',{numeric:true})`。
4. **JSON**：每行映射成对象，键为表头（无表头用 `列 N`），空值 `''`，输出 `JSON.stringify(objs,null,2)` 到只读 textarea。
5. **导出**：`currentCSV()` 补齐行到最大列数，`escapeCSV()` 给含 `"`/`,`/CR/LF 的字段加双引号并转义内部引号，`\r\n` 连接、当前分隔符分列；`下载 CSV` 用 `Blob(['\ufeff'+csv])` 写 BOM，Excel 中文不乱码。

## 5. 快捷键一览

**源码中没有 `keydown` 监听器**，没有自定义快捷键。

| 操作 | 方式 |
| --- | --- |
| 切换视图 | 点 `表格 / 源文本 / JSON 预览` |
| 排序 | 点列头 |
| 立即筛选 / 清除 | 点 `筛选` / `清除` |
| 复制 / 下载 | 点对应按钮 |

文本框里 <kbd>Ctrl</kbd>+<kbd>A</kbd> / <kbd>Ctrl</kbd>+<kbd>C</kbd> 是浏览器原生行为，不被拦截。

## 6. 支持的输入 / 输出格式

- **输入**：粘贴 CSV 或 `FileReader.readAsText(f,'UTF-8')`；文件类型 `.csv`/`.txt`；分隔符自动 / `,` / `;` / Tab / `|`；表头勾选决定首行是否作表头；筛选词任意字符串（不区分大小写、子串匹配）。
- **输出**：对象数组 JSON（2 空格缩进）；CSV（当前分隔符 + `\r\n` + 引号转义）；`csvdesk_YYYY-MM-DD.csv`（UTF-8 BOM，`text/csv;charset=utf-8`）；显示 / 总行数与识别出的分隔符。
- **不支持**：单元格编辑、Excel 公式 / `.xlsx`、非 UTF-8 自动检测、自定义引号字符（固定 `"`）。

## 7. 数据与隐私

零网络请求，CSV 只在浏览器解析，不上传。`localStorage` 前缀 `csvdesk.`，共 2 键：

| 键 | 内容 |
| --- | --- |
| `csvdesk.doc` | 源文本全文；**仅初始化时读取，编辑时不写回**（`build()` 不写） |
| `csvdesk.theme` | `dark` / `light` |

读写包 `try/catch`。**清除**：清站点 `localStorage` 或删这两键；`csvdesk.doc` 只在加载时恢复一次。分隔符、表头勾选、筛选词**都不持久化**。

## 8. 常见问题（FAQ）

**Q：字段含逗号会错吗？** 不会，用双引号包住（`"a,b"`），内嵌引号写 `""`，解析器按状态机处理。
**Q：Excel 中文乱码？** 下载文件已带 UTF-8 BOM；「复制 CSV」粘贴可能被区域设置按 ANSI 解释，建议用下载按钮。
**Q：筛选后行号不连续？** 第一列是原始 `rows` 索引+1，筛选 / 排序后保留原行号便于对照。
**Q：自动识别选错？** 下拉框手动指定即 `build()` 重解析；识别只统计第一行非空内容。
**Q：JSON 为何是数组？** 每行一个对象，整体数组，符合前端 `fetch().json()` 常见结构。
**Q：打开文件后刷新没了？** `fileIn` change 把文本写进 `#source` 并 `build()`，但**没调** `save(K+'doc',...)`，刷新不恢复。

## 9. 技术实现要点（开发者）

数据链：`source → build() → parseCSV → header/rows → visible()（筛选+排序）→ renderTable()`，`renderJSON()` 与 `updateStats()` 并行。排序比较器：

```js
const xn=Number(x),yn=Number(y);
if(!isNaN(xn)&&!isNaN(yn)&&x.trim()!==''&&y.trim()!=='') r=xn-yn;
else r=String(x).localeCompare(String(y),'zh-CN',{numeric:true});
return r*sortDir;
```

空串不按数值比较，避开 `Number('')===0` 的坑。`curDelim` 记录实际分隔符供导出复用。

已核对：示例 5 行 4 列；筛选防抖 150 ms、源文本 200 ms、toast 1400 ms；导出 `\ufeff` BOM + `\r\n`，文件名 `csvdesk_YYYY-MM-DD.csv`。

## 10. 二次修改指引（开发者）

1. **加导出格式**：按钮旁加按钮，复用 `currentCSV()` / `renderJSON()` 结果；剪贴板走 `copy(text,msg)`（自带 `execCommand` 降级）。
2. **改分隔符候选**：`detect()` 的 `cands` 与下拉选项要一致；手动选项若为转义写法，`build()` 的 `.replace('\\t','\t')` 需覆盖。
3. **改存储**：前缀 `const K='csvdesk.'`，键为 `K+'doc'`/`K+'theme'`；当前文档**未**在编辑时写回，要持久化需在 `build()` 或 source 的 input 事件加 `save(K+'doc',text)`。
4. **注意**：表格整表 `innerHTML` 重绘，行多会慢，大文件需虚拟滚动；`escapeCSV()` 只转 `" , \r \n`；新增视图要同时加 `data-view="xxx"` 按钮和 `<div id="vXxx">`。

---

[返回文档索引](./README.md)
