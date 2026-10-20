# BugNote · Codex iOS Team

原生 Swift 6 / SwiftUI / iOS 27+ 的截图与语音 Bug 报告工具。
本仓库当前交付的是 **Codex 开发团队和工作流程**，还没有 App 源码或 Xcode 工程。

## 从这里开始
1. 在 Codex 中打开这个仓库，阅读 [团队与模型说明](docs/TEAM.md)。根目录 `AGENTS.md` 是团队入口。
2. 在 Mac 上按 [SETUP.md](SETUP.md) 检查 Xcode；云端 Linux 可做文档、代码编辑和团队检查，不能运行 iOS SDK。
3. 新会话输入：`使用 $feature，开始 BugNote M0。先检查 Xcode/iOS 27 环境，按 docs/PLAN.md 派工，保留所有未运行的真机验证项。`

该提示是下一阶段的使用示例，本次团队搭建没有执行它。

## 已安装的团队资产
- 7 个 Codex 自定义角色：需求审查、UX、UI、iOS 实现、测试、代码审查、QA。
- 6 个项目 skills：`$spec`、`$feature`、`$grilling`、`$apple-capabilities`、`$release-gate`、`$testflight`。
- [产品原始 scope](docs/SCOPE.md)、[需求索引](docs/PRD.md)、[里程碑计划](docs/PLAN.md)、[M0 真机检查表](docs/qa/M0-device-checklist.md)。
- 团队静态检查和 Mac 上的 Xcode 验证入口；没有安装第三方 Claude 插件或运行后台模型。

```sh
python3 scripts/validate-team.py
python3 -m unittest discover -s scripts/tests -v
bash scripts/verify.sh --doctor
```

Python 需要 3.11+。最后一条在 Linux 或尚无 Xcode 工程时返回 78，表示前置条件缺失。
详见 [迁移记录](docs/MIGRATION.md) 和 [实际进度](docs/PROGRESS.md)。
