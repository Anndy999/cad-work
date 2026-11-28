# 上游来源与环境

- text-to-cad v0.11.19，Git commit `351110a27ac65f5ce833bd8d8a120ae0077626eb`，为检查时最高公开正式 Git 标签，PyPI cad 版本一致。 [上游标签](https://github.com/earthtojake/text-to-cad/tree/v0.11.19)
- `.agents/skills/cad/` 和 `.agents/skills/engineering-drawing/` 来自该提交，包含原始 Skill、references、代理元数据和 MIT 许可证。完整性由 `references/upstream-skills.sha256` 校验。Codex 插件配置同时暴露全部上游 skills 及 MCP。本项目使用固定版本项目级 Skills 和 CLI，避免多份同名 Skill。
- 审查了上游 README、安装指南、建模与导出要求、许可证、Python 包声明和 Codex 插件入口。按官方手动安装所用的 PyPI 分发，通过 uv 项目锁定安装；`cad[build123d]` 提供几何内核。启用 `CAD_TELEMETRY=0` 与 `CAD_UPDATE_CHECK=0`。PyPI/TLS 和锁文件校验保持开启。
- 验证机器为 Debian 13 x86_64，Python 3.12.14、uv 0.13.9、cad 0.11.19、build123d 0.13.0、cadquery-ocp-novtk 8.0.1.1.0。内存上限 32 GiB，安装 66 个锁定包前可用磁盘约 60 GiB。带孔板的 CAD 写入与 PyPI 下载已实测。
- 初次默认渲染和 hidden-line 渲染均返回 `no X display for OpenGL`。从经过 APT 签名验证的 Debian trixie 索引下载 xvfb / xserver-common，解包到忽略的本地缓存，以 `-nolisten tcp` 启动虚拟显示，随后带 DISPLAY 重启 CAD 服务，渲染通过。新的机器需要已可用的 X11/GLX 或 Xvfb 与 Mesa 才能复测 PNG。
