# Lead-DBS · MATLAB 首窗

个人学习用的非官方复现，以 [Lead-DBS 2014 快照](https://github.com/netstim/leaddbs/tree/5dd44470dd476efa30438d1e4fe6f6045ef61a66) 为功能参照。当前窗口源自早期 AI 辅助教学示例，经过整理并增加了回归测试。只演示桌面界面，不含病例、配准或临床决策功能。

窗口的客户区应为 900 × 620，白底，标题为 Welcome to LEAD-DBS，左上角灰字 Welcome to Lead-DBS。测试会将文字从 x=40 移到 80，在独立窗口中读回位置并关闭。

使用 MATLAB R2025a，在本仓库目录运行

~~~matlab
addpath('gui')
gui_demo_01
~~~

验收运行 `test_window`。界面使用 MATLAB 的左下角坐标。文字框距底部 560，高 30，距上缘 30。此示例不需要 SPM。
