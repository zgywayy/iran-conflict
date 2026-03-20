# 美伊以冲突可视化网站

基于公开数据的美伊以冲突时间轴与数据分析可视化网站。

## 快速预览

直接在浏览器中打开 `index.html` 文件即可预览。

## 发布到 GitHub Pages

### 方式一：使用脚本自动发布（推荐）

1. 打开终端，进入 website 目录：
   ```bash
   cd d:/1.claw/iran/website
   ```

2. 运行发布脚本：
   ```bash
   .\publish.ps1
   ```

   脚本会提示你：
   - 输入 GitHub 用户名
   - 输入仓库名称
   - 如果仓库不存在，脚本会自动创建

3. 发布完成后，访问 `https://你的用户名.github.io/仓库名`

### 方式二：手动发布

1. 在 GitHub 上创建新仓库（如 `iran-conflict`）

2. 在 website 目录下初始化 Git：
   ```bash
   cd d:/1.claw/iran/website
   git init
   git add .
   git commit -m "Initial commit"
   ```

3. 关联远程仓库：
   ```bash
   git remote add origin https://github.com/你的用户名/iran-conflict.git
   ```

4. 推送代码：
   ```bash
   git branch -M main
   git push -u origin main
   ```

5. 开启 GitHub Pages：
   - 进入仓库 Settings
   - 找到 Pages 选项
   - Source 选择 "Deploy from a branch"
   - Branch 选择 "main" 和 "/ (root)"
   - 点击 Save

6. 等待 1-2 分钟，访问 `https://你的用户名.github.io/iran-conflict`

## 功能页面

| 页面 | 内容 |
|------|------|
| 概览 | 冲突核心数据、关键事件入口 |
| 时间轴 | 18天10个核心节点的交互式时间轴 |
| 伤亡 | 各方伤亡数据、阵亡名单 |
| 波次 | 58波反击的5个阶段详情 |
| 装备 | 美以/伊朗装备损失、$210亿成本分析 |
| 战略 | 战略目标达成度、可持续性评估 |

## 技术栈

- HTML5 + CSS3 + Vanilla JavaScript
- 响应式设计，适配桌面和移动端
- 无需任何依赖，纯静态网站

## 数据来源

基于公开新闻报道 | 最后更新：2026年3月18日

---

MIT License
