# k-time-epoch

K0057 · 多纪元换算 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

多纪元时间戳无损换算器，支持 Unix(1970)、NTP(1900)、GPS(1980)、Windows(1601) 与 HFS+(1904) 纪元间精确互转并检查边界。

## 架构与安装

根门面 [`time_epoch.k`](time_epoch.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import time_epoch;`：

```sh
k add kense-labs/k-time-epoch --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](time_epoch.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：源/目标纪元编号 0..5 与正/零/负时间戳的组合，核对无效纪元拒绝与往返互转零误差。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
