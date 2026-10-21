# SnapNarrate · 当前设计基线

2026-10-22。以用户选定的 **V1 Project First** 为准，具体来源和三项确认见 [UX2修订](ux/revision-03.md)，参考图 [SnapNarrate-ProjectFirst.png](../DesignPreview/Reference/SnapNarrate-ProjectFirst.png)。旧 QAClipbook v3 的无tab导航不再是当前基线；完整新UX待本人走查。

视觉保持白、近黑、亮黄和原生系统字阶。Projects大标题与一句短说明；当前项目使用一块轻浅底卡，显示名称/App、记录数、Continue testing与直接Finish；历史用同页列表、名称/日期与方向提示。参考图中的轻浅当前卡为用户所选，不扩展成灰底层叠卡片。

底部浮动栏是 **4个页面tab＋1个独立捕获动作**。黄色加号不是第5个tab，展开两块有文字的气泡，且明确 Saving to 当前项目，避免历史筛选误导捕获归属。关闭/点击空白/Escape不切页不开始捕获；减少动态效果时去掉位移动画。HTML为交互研究，原生demo使用SwiftUI材质，真实iOS27系统呈现仍需设备核验。

Captures、Reports首进或重新点tab默认为All projects；记录均标项目、类型、时间。筛选是视图操作，不改变当前项目。Settings只放必要说明与Replay quick tour，无账户/云服务/假AI开关。

两步引导就近高亮＋及当前项目卡，随时Skip；不先请求系统权限，不强制倒计时。设计预算8–12秒/2点击是待真人验证目标；实际计数与秒数独立记录在本机预览工具，不能拿自动化速度当用户耐受事实。

英文文案清楚区分 **Screen recording / Screenshot + voice note / Stop / Finish**。停止录制不结束项目，结束不删除素材；分享取消/失败/未知结果保持当前，旧报告不能在新增内容后继续结束。原件不可变等约束见 [UX](UX.md)。所有产品UI仅英文，用户内容不翻译。

实现、图与真实限制见 [DesignPreview](../DesignPreview/README.md)、[原生验证](qa/SnapNarrate-v1-report.md)、[流程执行](qa/UX2-execution.md)。原生详情编辑/原件分享/真实PDF未实现；首次引导AppStorage状态仅静态编译，运行时NOT RUN；HTML另演示编辑与计数。两者的样例数据和材质并不完全相同，不声称互为运行截图或完整实现。真机与无障碍运行时NOT RUN。
