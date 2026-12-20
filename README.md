# k-dsp-fir

K1563 · 有限响应滤波 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 有限冲激响应(FIR)数字滤波器，执行因果抽头卷积并验证单位脉冲响应与零输入静音输出。

## 架构与安装

根门面 [`dsp_fir.k`](dsp_fir.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import dsp_fir;`：

```sh
k add kense-labs/k-dsp-fir --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](dsp_fir.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：抽头长度、输入信号(脉冲/静音/阶跃)与空数组边界共 24 组 FIR 验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
