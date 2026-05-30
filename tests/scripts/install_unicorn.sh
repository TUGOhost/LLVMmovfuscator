#!/usr/bin/env bash
# 安装 Unicorn Engine（idempotent，可供 CI 或 AI 在无预装、可联网环境下使用）
set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TESTS_DIR="$(dirname "$SCRIPT_DIR")"
REPO_ROOT="$(dirname "$TESTS_DIR")"
cd "$REPO_ROOT"

if python3 -c "import unicorn" 2>/dev/null; then
  echo "unicorn 已安装，跳过。"
  exit 0
fi

echo "正在安装 unicorn（需网络）..."
pip install -r "$TESTS_DIR/requirements.txt"
python3 -c "import unicorn; from unicorn import Uc; print('unicorn 安装成功')"
