# SnapNarrate · Project First

原生 iOS 27+ 截图、语音备注与录屏工具的设计/UX 工作区，原名 QAClipbook / BugNote。**当前交付为独立 SwiftUI 设计 demo 与可点击内存原型，尚非可正式使用的录制产品。**

用户已选 V1 Project First：首页显示唯一当前项目及历史项目；四个入口 Projects / Captures / Reports / Settings；中央黄色＋弹出 Screen recording / Screenshot + voice note。Captures、Reports 默认 All projects 并可筛选，产品界面仅英文。

## 查看

- [打开本机交互原型](http://127.0.0.1:8766/docs/ux/snapnarrate.html)：四页、气泡选择、项目筛选、结束/分享保护及两步可跳过引导。Settings 可 Replay quick tour；页面外 review tools 查看本地计时/点击数。
- [原生设计工程与预览](DesignPreview/README.md)：四页及浅深、窄屏、气泡/引导图；macOS 离屏图不是 iPhone 截图。
- [UX 审批入口](docs/ux/approval.md)、[一页任务单](docs/ux/signoff.md)、[本轮执行](docs/qa/UX2-execution.md)、[独立审查](docs/reviews/UX2-review.md)。用户已批准UX2方案；见[批准记录](docs/ux/approval-20261022.md)和[开发交接](docs/DEVELOPMENT-HANDOFF.md)。
- [当前进度](docs/PROGRESS.md)、[团队](docs/TEAM.md)、[里程碑](docs/PLAN.md)。原始 scope 保留，后续明确用户决定优先。

## 重现与限制

```sh
python3 -m http.server 8766 --bind 127.0.0.1
node scripts/check-snapnarrate.mjs
python3 scripts/validate-team.py
python3 -m unittest discover -s scripts/tests -v
```

仅在本机提供静态资料。原型刷新会清空样例；只把引导完成标记和本地计时保存在浏览器，不发送数据。测试结果按模型、浏览器、静态编译、原生运行和真人任务分别记账。真实录屏/听写/权限、持久化、PDF、系统分享、辅助功能及 M0 一次＋10次真机 gate 均 **NOT RUN**。

根目录 M0 App 源码与 SETUP.md 的本机改动继续未提交，不混入 UI/UX PR。内部 Bundle/App Group/Intent 名称为兼容保留，不因品牌更名迁移数据。旧 UI v2/v3、UX0/UX1 是历史快照，不能冒充当前验证。使用原 [PR #1](https://github.com/44x98pq6cr-cyber/QAscreencapture/pull/1)，不自动合并或发布。
