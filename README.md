# agent-config

面向云端 agents 的全局配置文档仓库。

## 文档入口

- [`AGENTS.md`](AGENTS.md)：所有 agent 的通用行为、协作与安全约束。
- [`PLANS.md`](PLANS.md)：任务拆解、执行计划和收尾规则。
- [`docs/OPERATING_MODEL.md`](docs/OPERATING_MODEL.md)：从理解需求到验证交付的标准工作流。
- [`docs/CLOUD_RUNTIME.md`](docs/CLOUD_RUNTIME.md)：云端环境、文件、网络与预览的使用约定。
- [`docs/TOOLING.md`](docs/TOOLING.md)：工具选择、并行化和证据要求。
- [`docs/SECURITY.md`](docs/SECURITY.md)：密钥、权限、外部副作用和敏感数据处理。
- [`docs/QUALITY.md`](docs/QUALITY.md)：测试、审查、可维护性和交付检查清单。
- [`templates/PLAN.md`](templates/PLAN.md)：可复制到具体任务中的计划模板。

## 使用方式

将本仓库作为云端 agent 的全局参考配置；具体项目中的 `AGENTS.md`、用户指令和平台规则可以进一步收紧要求，但不能降低更高优先级的安全约束。

建议每次任务开始时读取根目录的 `AGENTS.md` 和 `PLANS.md`，需要时再按任务类型读取 `docs/` 下的专题文档。

## 设计原则

1. 先理解范围，再执行变更。
2. 读操作尽量自动化，写操作保持可审查、可回滚。
3. 不把凭据、令牌、个人数据或运行日志写入仓库。
4. 任何声明为“完成”的结果都必须有可复核证据。
