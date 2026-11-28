# CAD 工作区

任何 CAD 建模、修改、图纸、尺寸验证、转换和导出任务都必须按下列顺序开始。

1. 识别 CAD 任务及请求的交付格式。
2. 完整读取 `.agents/skills/cad/SKILL.md`。
3. 根据上游任务表读取对应 references。制作尺寸标注工程图时也读取 `.agents/skills/engineering-drawing/SKILL.md` 和其适用资料。
4. 每次运行 `scripts/preflight.sh`，验证上游文件和锁定的 CLI、build123d、OCP。先运行 `scripts/setup.sh` 修复缺失或版本异常。预检后用 `source scripts/env.sh` 激活当前 shell。
5. 读取 `.agents/skills/cad-workflow/SKILL.md`。
6. 开始设计、编码、构建和验证。任一前置文件无法读取或兼容性问题无法修复时暂停 CAD 执行并报告原因。

可联网检查上游版本。升级须审查、更新锁文件和 Skill，并重新验证。以上是仓库内 Codex 执行规则。

使用现有专用仓库 checkout。源码放 `src/`，需求与版本记录放 `models/`，输入资料放 `references/`，生成物放 `exports/`，验证放 `tests/`。保护客户资料，提交前确认范围。

`cases/` 是独立案例数据区，处理案例仍须先完成上述 CAD Skill 预检。案例副本在 `working/` 修改，交付写入 `output/`，禁止覆盖 `original/`。详见 [案例工作流程](cases/xianyucad/README.md)。
