# scoop-handlebars

输出和设计文档使用中文；代码标识符、源码注释使用英文。

这是普通 Scoop 库，不在此仓库修改编译器或 runtime。库源码在 `src/`，普通行为测试使用 `tests/` 中的 `scoop.test`；CLI 和示例是独立消费者 Cone。

更改模板语义或公开 API 前先更新 `docs/SEMANTICS.md`。实现以 Handlebars 4.7.10 的模板语义为参考，Scoop API 采用本语言的类型和异常约定。不要添加只为测试服务的生产框架。

先 `scoop fmt . cli examples/basic`，再 `scoop check . --tests --release`，最后 `scoop test . --release`。消费者也须实际 build/run。保持 `Cone.lock`，复用已安装工具链和预编译系统库。

`tools/reference/` 的 Node 依赖只用于差异测试，不能成为生产引擎的运行依赖。更新参考数据应保留参考版本和独立的手写语义测试。
