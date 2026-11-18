# 验收记录

日期：2026-11-19。环境：macOS AArch64，Scoop `0.0.0-dev.20261115`，匹配的预编译系统库，全部使用 release，GC stress 关闭。

## 结果

| 验证 | 结果 |
| --- | --- |
| Scoop 格式与三个 Cone 的语义检查 | 通过 |
| 原生 Cone 测试 | **47 / 47** 通过，4 个测试容器 |
| Handlebars.js 4.7.10 差异语料 | **829 / 829** 通过 |
| 成功模板的预编译往返 | 774 个成功用例全部通过；另有 55 个语法/渲染错误用例 |
| CLI 进程测试 | **12 / 12** 通过 |
| 库 `.slib`、CLI、独立示例 | 实际构建、链接与运行通过 |
| Python 格式与 lint | Ruff 0.16.10 通过 |
| 参考生成器语法与数据复核 | Node 语法检查、固定依赖版本生成结果复核通过 |

库测试覆盖转义、值/函数、路径、hash、子表达式、内置和自定义 helpers、hooks、上下文与数据帧、块参数、partials/layout/inline、raw、空白、编译选项、decorators、logger、异常身份、容器快照与预编译格式错误。普通 release 测试同时验证 5,000 项集合渲染及随后重复使用同一模板。

CLI 覆盖帮助/用法错误、文件与 stdin、JSON、partial 文件名、输出文件、失败不覆盖已有输出、预编译保存/加载、无效模板/JSON/产物、缺失文件、stderr 日志及退出码。

验收发现的数字表示、NaN 真值、partial 深度、partial block 数据帧、raw 嵌套、引号与空白差异均已闭合并保留回归；没有遗留测试失败。

## 复现

```sh
bash scripts/verify.sh
node tools/reference/generate.mjs --check
uv tool run --from ruff==0.16.10 ruff format --check scripts/test_cli.py
uv tool run --from ruff==0.16.10 ruff check scripts/test_cli.py
scoop doc . --no-deps --deny-doc-warnings --output-dir target/api-docs
```

参考复核命令需先在 `tools/reference` 运行 `npm ci --ignore-scripts`。普通 Scoop 测试使用已提交语料，不需要 Node。`verify.sh` 复用现有工具链与系统库，不准备或重建 sysroot。

## 范围

未将本次结果外推到其他操作系统或架构。JSON AST 为本库格式；JavaScript 对象原型、宿主函数源码和私有 VM 产物不属于兼容接口。Unicode 字符串单位及并行注册约定见 [README](../README.md) 和 [语义合同](SEMANTICS.md)。原始构建日志与生成的文档/二进制不提交。
