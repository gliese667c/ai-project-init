#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
INIT="$ROOT/ai-project-init"

fail() { echo "FAIL: $*" >&2; exit 1; }
ok()  { echo "ok - $*"; }

D="$(mktemp -d "${TMPDIR:-/tmp}/ai-project-init-test-XXXXXX")"
trap 'rm -rf "$D"' EXIT

# 语法检查
bash -n "$INIT" || fail "语法检查"
ok "语法检查"

# -v / -h
"$INIT" -v | grep -q '^ai-project-init ' || fail "-v 输出不正确"
ok "-v"
"$INIT" -h | grep -q '用法' || fail "-h 输出不正确"
ok "-h"

# 在当前目录生成
(cd "$D" && "$INIT" >/dev/null 2>&1) || fail "默认在当前目录生成失败"
for f in \
  AGENTS.md README.md .mcp/mcp.json \
  rules/README.md rules/01-project-rules.md rules/02-workflow.md \
  skills/README.md skills/example-skill/SKILL.md \
  agents/README.md contexts/README.md scripts/README.md; do
  [[ -f "$D/$f" ]] || fail "缺少 $f"
done
ok "默认结构完整"

# 指定目录名生成
(cd "$D" && "$INIT" demo >/dev/null 2>&1) || fail "指定目录生成失败"
[[ -f "$D/demo/AGENTS.md" ]] || fail "缺少 demo/AGENTS.md"
ok "指定目录生成"

# 重复运行不覆盖
cp "$D/AGENTS.md" "$D/AGENTS.md.bak"
(cd "$D" && "$INIT" >/dev/null 2>&1) || fail "重复运行失败"
cmp -s "$D/AGENTS.md" "$D/AGENTS.md.bak" || fail "重复运行覆盖了 AGENTS.md"
ok "重复运行不覆盖已有文件"

# -f 强制重建模板
echo "sentinel" > "$D/AGENTS.md"
(cd "$D" && "$INIT" -f >/dev/null 2>&1) || fail "-f 运行失败"
grep -q '^# AGENTS.md' "$D/AGENTS.md" || fail "-f 未重建模板"
ok "-f 强制重建"

echo
echo "全部测试通过"
