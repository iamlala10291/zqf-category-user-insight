# 醉清风品类「看用户」全链路洞察与汇报 Skill

> 沉淀自 2026 情趣水剂「看用户」实战全流程，把**分析思路、配方质检核查法、跨部门沟通口径、白皮书级 HTML 设计逻辑**封装为开放式、可复用的 AI Agent Skill，供客服团队伙伴直接试用，并可无缝复用到任意品类（水剂、器具、内衣、安全套、延喷等）。

## 一、包含内容

```text
zqf-category-user-insight/
├── SKILL.md                               # Skill 核心总纲与 6 步工作流（AI 自动加载）
├── README_客服伙伴试用指南.md              # 3 分钟上手指南 + 5 个可直接复制试用的提示词
├── install.sh                             # macOS / Linux 一键安装脚本
├── install.ps1                            # Windows PowerShell 一键安装脚本
├── assets/
│   └── whitepaper_template.html           # 醉清风白皮书单文件 HTML 模板（含一键切换内部/群内版）
└── references/
    ├── 01_analysis-methodology.md         # 分析思路：售前/售后隔离、4A画像×购买决定四格、洞察四步公式、6步旅程
    ├── 02_qc-and-formula-audit.md         # 配方与质检审计：四级成分标尺、8项质检覆盖口径、PDF OCR 4类硬风险排查
    ├── 03_communication-and-sop.md        # 沟通与协同：大群/私发分轨、四端输入模板、纠偏话术、1v1访谈SOP
    └── 04_whitepaper-design-logic.md      # 设计逻辑：醉清风克制高级视觉规范、7-Spread版式与单文件打包规范
```

## 二、快速安装

### 方式 A：macOS / Linux 一键安装
```bash
git clone https://github.com/iamlala10291/zqf-category-user-insight.git
cd zqf-category-user-insight
bash install.sh
```

### 方式 B：Windows PowerShell 一键安装
```powershell
git clone https://github.com/iamlala10291/zqf-category-user-insight.git
cd zqf-category-user-insight
.\install.ps1
```

### 方式 C：网页版 AI 直接试用（免安装）
点击 GitHub 右上角 `Code → Download ZIP` 解压后，把 `SKILL.md` 和你当前任务对应的 1 份 `references/*.md` 拖进对话框即可使用。

## 三、开箱即用的 5 个试用场景

详见 [README_客服伙伴试用指南.md](README_客服伙伴试用指南.md)，支持：
1. 新品类「看用户」售前流失 + 售后病灶四阶递进分析；
2. 商品成分台账 × 质检报告覆盖率与错漏核查；
3. 1v1 用户电话/企微深度访谈提纲与回收表生成；
4. 给产研/商管/渠道的跨部门策略输入与纠偏回复；
5. 基于 [assets/whitepaper_template.html](assets/whitepaper_template.html) 生成醉清风风格单文件交互白皮书 HTML。

## 四、数据安全声明

本公开仓库**仅包含通用方法论、流程规范、话术模板与脱敏 HTML 结构模板**，不含任何真实客户隐私、内部经营底数、单品黑名单、原始会话或账号凭据。团队伙伴在使用时请务必将真实业务数据保留在本地环境处理。
