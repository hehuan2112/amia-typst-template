# VAHC Guideline Visualization Poster 构思

## 一句话定位

把持续更新的 ASCO mCRPC 临床指南表示为一个可验证、可版本控制的 typed graph，用 Typst 生成一致的矢量图，再通过交互界面和可审查的 Agent 操作，帮助临床用户看清“这个病例为什么走到这些治疗选择”。

## 建议的投稿故事

这篇 poster 最好不要只讲“我们把静态决策树做成了动态图”，因为一般的 interactive decision tree 新颖性有限。更有力的故事是：

1. **Living guideline 与静态图之间存在表达和维护上的矛盾。** 指南持续更新，但静态算法图难以局部修改、验证差异和解释某个病例对应的路径。
2. **我们建立了内容与显示分离的中间表示。** Condition、既往治疗、biomarker、recommendation 和 evidence 被建模为 typed graph，并带有稳定 ID、关系类型和来源。
3. **Typst 是可复现的 rendering layer，而不是交互引擎。** 它负责从同一图模型生成 PDF/SVG、统一视觉语法和支持版本管理；网页或应用层负责筛选、展开和高亮。
4. **Agent 的角色是“操作可见界面”，不是“自行给治疗建议”。** Agent 把病例描述映射为显式条件，调用有限的 UI action，高亮已发布指南中的路径，并把不确定或缺失信息展示出来。
5. **初步专家反馈说明基本方向可行，但复杂临床情境不能被强行压成单一路径。** 这自然引出 multi-path、uncertainty、contraindication、patient preference 和 temporal history 等后续研究。

## 建议的核心贡献

- 面向 living guideline 的 typed graph 表示与自动一致性检查。
- 基于 Typst 的可复现、多输出（PDF/SVG）视觉生成流程。
- 支持 overview、path highlighting、alternatives、missingness 和 provenance 的交互设计。
- Agent-navigable、human-auditable 的病例到路径映射方式。
- 来自 mCRPC 指南专家组的形成性设计反馈与后续评价框架。

## 最值得回答的研究问题

- **RQ1 — Comprehension：** 与静态算法图相比，交互路径图能否提高正确定位可用方案和识别缺失信息的能力？
- **RQ2 — Trust calibration：** 显示 Agent 的变量映射、路径操作和不确定性，能否帮助临床用户发现并纠正错误？
- **RQ3 — Maintainability：** 当 living guideline 更新时，typed graph + Typst pipeline 能否降低修改时间、视觉不一致和路径错误？

如果目前没有正式实验，poster 先以 design/prototype + formative feedback 为主，不要把这些 RQ 写成已经得到验证的结果。

## 系统边界与用词

- 使用 “guideline navigation” 或 “guideline-concordant pathway exploration”，不要暗示系统已经完成临床有效性验证。
- Agent “maps case descriptions to explicit variables and UI actions”；不要写成 Agent 自主推荐治疗。
- 一个病例可能对应多个有效选择，图中应保留 alternatives，而不是永远收敛到唯一 leaf。
- 路径必须显示 guideline version、recommendation source、缺失值和不确定条件。
- Typst 负责 rendering；真正的 interaction 来自前端应用层。这个技术边界要在投稿中写清楚。

## Figure 1 建议：一张复合图解决主要叙事

**上半部分：architecture/pipeline**

`ASCO guideline source → typed graph → validation/layout → Typst PDF/SVG → interactive application`

在 graph 周围标出四类对象：Patient State、Decision、Treatment、Evidence；在 validation 下标出 unreachable node、broken source link、dead-end path 和 version diff。

**下半部分：真实 UI 截图**

至少标注：

- A：病例条件与既往治疗
- B：当前高亮路径
- C：仍然适用的 alternative treatments
- D：missing/uncertain variables
- E：指南版本与 recommendation provenance
- F：Agent action history，以及可撤销/修改入口

这张图应成为稿件中心。没有真实截图之前，`main.typ` 中已放置占位框。

## 最小可行评价方案

### Phase 1：正确性与形成性可用性

- 从 mCRPC 指南中选 8–12 个覆盖不同既往治疗和 biomarker 的 representative cases。
- 两位临床专家独立确认每个病例的预期路径、可用 options、排除原因和 missing variables。
- 让 panel members 或 oncology clinicians 完成 think-aloud walkthrough。
- 报告路径一致性、错误类型，以及可用性主题；样本小的时候不要做夸张的显著性结论。

### Phase 2：与静态图的对照研究

- within-subject crossover：static guideline algorithm vs interactive graph。
- 主要指标：pathway-selection accuracy、missing-information detection、task time。
- 次要指标：NASA-TLX/SUS、confidence、对 Agent 错误的发现率与纠正率。

### Phase 3：Living update 维护实验

- 选取一次真实或模拟的指南版本更新。
- 比较手工修改静态图与修改 typed graph 后自动生成的时间、遗漏数、视觉不一致和审阅成本。

## 投稿与格式提醒

- 公开可查的 VAHC 2025 poster 要求是 **2+1 extended abstract + A0 poster**，并使用 **VGTC conference style**；当前仓库里的模板是 AMIA 风格，适合先写内容和内部审阅，但最终格式要以目标年份的 CFP 为准。
- VAHC 2026 已在 AMIA Annual Symposium 安排 workshop；是否有独立 poster track、页数和模板仍需以该届正式通知确认。
- `main.typ` 当前是一版完整英文内容草稿，不应在没有确认数据的情况下补 participant number、session number 或性能结果。

## 作者与 affiliation

已从 `drafts/vahc-chatvis/main.typ` 原样复制以下作者：

1. Srinivasan Ravichandran, MS
2. Umair Ayub, PhD
3. Chueh Hsuan Hsu, MD, PhD
4. Umar Afzal, MD
5. Irbaz Bin Riaz, MD, PhD
6. Huan He, PhD

已复制的 affiliation：

1. School or Department, Arizona State University, Tempe, AZ
2. Mayo Clinic Arizona, Phoenix, AZ

第一条仍明显是占位写法，投稿前必须确认准确 department/school。新增作者建议按实际贡献确定，优先考虑：参与指南图逻辑转译与临床核验的专家、参与 prototype 设计/实现的人、以及实际组织并分析 panel feedback 的人。ASCO guideline panel 成员身份本身不自动等于本 poster 的 authorship，应按贡献和投稿政策确认。

## 投稿前必须补齐的信息

- 最终作者顺序、degrees、affiliations 和通讯作者。
- 工具当前真实实现到了哪一步：graph schema、validation、Typst rendering、web interaction、Agent actions 各自是否已完成。
- 真实界面截图和可公开展示的 architecture diagram。
- panel feedback 的参与人数、角色、session 数、代表病例和记录/分析方式。
- 哪些 feedback 是真实观察，哪些只是未来设计目标。
- 目标届 VAHC 的正式 CFP、模板、页数、匿名要求、deadline 和 poster 尺寸。
