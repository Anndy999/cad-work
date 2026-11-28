# CAD 工作区

使用 Codex 将自然语言设计需求转成 build123d 参数化 Python，从上游 CAD 服务构建、测量和导出。CAD 任务从 [AGENTS.md](AGENTS.md) 开始。参见 [上游来源与环境](references/upstream.md) 和 [带孔板验证](models/plate-validation.md)。

## 恢复环境

在现成的专用 checkout 内运行以下命令。需要 Bash、uv 和 Linux 上的 Python 3.12.14。请先在云环境中准备该解释器。安装脚本禁止自动下载 Python，只同步项目虚拟环境。PyPI wheels 和散列锁定在 uv.lock。

```bash
scripts/setup.sh
source scripts/env.sh
cad server start
scripts/smoke-test.sh
```

云端安装入口为 `bash scripts/cloud-install.sh`。它从当前目录或 `/workspace` 的一级 checkout 中识别专用仓库，也可用 `CAD_WORKSPACE_ROOT` 指定目录。需要保留首个 CAD 提交的 Git 历史。

PNG 测试使用 X11/GLX。Linux 可使用 Xvfb 和 Mesa OpenGL。Debian 系统软件包为 `xvfb libgl1 libgl1-mesa-dri`。软件包可用时，重启 CAD 服务后运行 `scripts/smoke-test.sh --png`。对于已启动的虚拟显示，在启动 CAD 服务前设置 `DISPLAY`。渲染失败时保留其它已验证的文件，并报告渲染错误。CAD 服务和 Xvfb 均使用本地连接。

日常任务可直接描述，例如「建立 80 × 50 × 6 mm 的铝板，中心为 Ø12 mm 通孔，检查几何和尺寸，保留 Python 源码，导出 STEP 和 STL」。
