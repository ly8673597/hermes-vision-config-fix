#!/bin/bash

# Hermes Vision Config Fix - 自动安装脚本

set -e

echo "🔧 安装 Hermes Vision 配置修复..."

# 检查 hermes 是否安装
if ! command -v hermes &> /dev/null; then
    echo "❌ 错误：未找到 hermes 命令，请先安装 Hermes Agent"
    exit 1
fi

# 应用配置
echo "📝 设置配置..."
hermes config set auxiliary.vision.provider openrouter
hermes config set auxiliary.vision.model openai/gpt-4o-mini

# 检查 OpenRouter API key
if [ -z "$OPENROUTER_API_KEY" ]; then
    echo "⚠️  警告：未检测到 OPENROUTER_API_KEY 环境变量"
    echo "   请确保已通过 'hermes setup' 配置 OpenRouter API key"
fi

echo "✅ 配置完成！"
echo ""
echo "🧪 测试命令："
echo "   hermes chat -q '描述这张图片' --image test.png -Q"
echo ""
echo "📖 更多帮助：查看 SKILL.md"
