# 有限域契约验证

- 实现提交 `3e4cb0929b80dbca6cc5a8a4cefe5abe0390ee60`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K 有限冲激响应(FIR)数字滤波器，执行因果抽头卷积并验证单位脉冲响应与零输入静音输出。
- [独立判据及枚举](model.k) 生成 4 个观察值，期望为真的有 2 个，为假的有 2 个。
- 输入边界为抽头长度、输入信号(脉冲/静音/阶跃)与空数组边界共 24 组 FIR 验证。
- 契约文件 SHA-256 为 `d333d528292cce326a3ffd3f2651c1018c56a9e782ff132274b92d8590080118`。

## 结果

```text
states: 7 generated, 4 distinct, 0 left on queue, depth 2
actions (times enabled): Done=3 Evaluate=3
VERDICT: PASS
states: 9 generated, 5 distinct, 0 left on queue, depth 2
actions (times enabled): Done=4 Evaluate=4
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if taps.len == 0 || taps.len > 64 {` 改为 `    if taps.len > 64 {` 后，第 0 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
