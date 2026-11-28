# 带孔板 v1 验证

- 需求为 60 × 40 × 5 mm，中心 Ø10 mm 通孔。源码 `src/plate.py`。平面轮廓和尺寸图分别由 `src/plate_profile.py` 与 `src/plate_drawing.py` 派生。
- `cad run` 通过本地服务构建出单一有效实体。模型和重新导入的 STEP 均测得 60 × 40 × 5 mm、体积 11607.300918301 mm³。圆柱孔壁直径 10 mm，以原点为中心，贯穿 Z = −2.5 至 2.5 mm。
- STL、3MF 均重新载入为单一网格实体，外形尺寸相符。三角化体积约 11611.112 mm³。GLB 重新解析得到 130 个位置及三角索引。DXF 重新解析到 mm 单位、四条直线和一个 Ø10 mm 中心圆。PDF 通过 pdfinfo 检查为一页 A4。
- 上游 PNG 快照通过 Pillow 解码为 1600 × 1200。初次 OpenGL 错误与本地 Xvfb 修复见环境记录。
- `cad model dfm` 以示例工艺铝材三轴 CNC、3/6/10 mm 刀具运行，结果 OK，报告一个装夹、一个孔。此结果基于上游通用工艺规则。材料与工艺仅用于测试。装配干涉、参考图重建、真实设备公差和强度仿真未覆盖。
- 可重复检查位于 `scripts/smoke-test.sh` 和 `tests/check_plate.py`。
