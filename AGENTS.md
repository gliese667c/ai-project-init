# AGENTS.md

本仓库用于开发 `ai-project-init`：一个零依赖的 bash 脚手架命令。

## 对协作者 / AI Agent 的约定

1. 核心逻辑全部放在根目录 `ai-project-init` 单个脚本内，保持零依赖（只允许 bash + 标准工具）。
2. 模板以 `write_file <path> <<'EOF' ... EOF` 内嵌在脚本中；修改模板时**必须同步**：
   - `README.md` 中的结构说明
   - `tests/test.sh` 中对应的文件断言
3. 提交前运行：
   ```bash
   bash -n ai-project-init
   bash tests/test.sh
   ```
4. CI 会在 Ubuntu 与 macOS 上运行 `tests/test.sh`，两者都必须通过。
5. 不改动脚本行为时，不要删除 `install.sh`、`tests/`、`.github/` 等仓库配套文件。
