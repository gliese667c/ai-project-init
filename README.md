# ai-project-init

一条命令生成你自己的 **AI Agent 工程目录骨架**（MCP / Skill / Rule），
零依赖、纯 bash，Linux 和 macOS 都能直接跑。

> 灵感来自 AI Agent 工程目录架构中“MCP / Skill / Rule”三大块的组织方式。
> 目录和模板都在脚本里开放可配置，改一改就是你的专属 init。

## 特性

- 一次生成 `AGENTS.md` 入口指令 + MCP + Skill + Rule 骨架
- 零依赖：只依赖 bash 和标准工具（`mkdir` / `cat` / `find`）
- 安全：重复运行不会覆盖已有文件；`-f` 才强制重建模板
- 可定制：目录清单与全部模板内嵌在脚本顶部，改一处即可
- 自带安装脚本、测试和 CI，方便他人直接使用和参与维护

## 快速开始

```bash
git clone https://github.com/gliese667c/ai-project-init.git
cd ai-project-init
./ai-project-init my-project
cd my-project
```

也可以直接下载单个脚本使用（不需要整个仓库）：

```bash
curl -fsSL https://raw.githubusercontent.com/gliese667c/ai-project-init/main/ai-project-init -o ai-project-init
chmod +x ai-project-init
./ai-project-init
```

## 安装为全局命令

方式一：使用安装脚本（默认装到 `~/.local/bin`）

```bash
./install.sh
# 指定前缀
PREFIX=/usr/local/bin ./install.sh
# 卸载
./install.sh uninstall
```

方式二：手动复制 / 链接

```bash
mkdir -p ~/bin
ln -s "$(pwd)/ai-project-init" ~/bin/ai-project-init
```

> 不建议把脚本命名为 `init` 放进 PATH：系统里已有 `/sbin/init`（systemd），
> 会冲突。叫 `ai-project-init` 更安全。

## 用法

```text
ai-project-init [选项] [目标目录]

选项:
  -f, --force   覆盖已存在的模板文件（不会删除无关文件）
  -h, --help    显示帮助
  -v, --version 显示版本号
```

```bash
ai-project-init                # 在当前目录生成
ai-project-init my-project       # 在 ./my-project 生成
ai-project-init -f .           # 重新生成当前目录下的模板文件
```

## 生成的结构

```text
.
├── AGENTS.md                  # 入口指令：Agent 先读这里
├── README.md
├── .mcp/
│   └── mcp.json               # MCP 服务器注册表
├── rules/                     # Rule 规则库
│   ├── README.md
│   ├── 01-project-rules.md    # 项目级硬规则
│   └── 02-workflow.md         # 工作流 / 完成定义
├── skills/                    # Skill 技能库
│   ├── README.md
│   └── example-skill/
│       └── SKILL.md           # 示例技能（可删除）
├── agents/                    # 可选：子 Agent 定义
│   └── README.md
├── contexts/                  # 可选：共享上下文
│   └── README.md
└── scripts/                   # 可选：确定性脚本
    └── README.md
```

生成的 `AGENTS.md` 会告诉 AI Agent：先读 `rules/`、按需加载 `skills/`、
通过 `.mcp/mcp.json` 访问外部工具。

## 自定义成你自己的版本

打开 `ai-project-init`，所有内容都可以改：

- `DIRS=(...)`：控制创建哪些目录
- 每段 `write_file <path> <<'EOF' ... EOF`：一个模板文件的内容

常用调整：

| 想改什么 | 改哪里 |
|---|---|
| 增删目录 | `DIRS` 数组 |
| 项目规则模板 | `rules/01-project-rules.md` 段 |
| 工作流模板 | `rules/02-workflow.md` 段 |
| 技能模板 | `skills/example-skill/SKILL.md` 段 |
| MCP 注册表 | `.mcp/mcp.json` 段 |

改完记得同步更新本 README 的结构说明，并跑一遍测试。

## 开发与测试

```bash
bash -n ai-project-init   # 语法检查
bash tests/test.sh        # 功能测试
```

CI（GitHub Actions）会在 Ubuntu 和 macOS 上自动运行测试。

## 协议

MIT License，详见 [LICENSE](LICENSE)。
