# Hermes Vision Config Fix

快速修复 Hermes Agent 的 vision_analyze 工具，配置 OpenRouter 多模态模型进行图像分析。

## 问题
- 报错：`"/config/models/dragonite is not a multimodal model"`
- vision_analyze 无法使用
- 无法分析截图、识别图片内容

## 解决方案

### 方法 A：使用 hermes 命令（推荐）
```bash
hermes config set auxiliary.vision.provider openrouter
hermes config set auxiliary.vision.model openai/gpt-4o-mini
```

### 方法 B：手动编辑配置文件
编辑 `~/.hermes/config.yaml`：
```yaml
auxiliary:
  vision:
    provider: openrouter
    model: openai/gpt-4o-mini
```

### 方法 C：一键安装脚本
```bash
git clone https://github.com/ly8673597/hermes-vision-config-fix.git
cd hermes-vision-config-fix
./install.sh
```

## 前置要求
- 已安装 Hermes Agent
- 配置了 OpenRouter API key（`OPENROUTER_API_KEY`）
- Python 3.9+

## 验证
```bash
hermes chat -q "描述这张图片" --image your-screenshot.png -Q
```

## 支持的模型
- `openai/gpt-4o-mini`（默认，性价比高）
- `openai/gpt-4o`（功能完整）
- `anthropic/claude-3.5-sonnet`（Claude 系列）

## 详细文档
详见 [SKILL.md](SKILL.md)（中文完整指南，含故障排查、回滚方案、实际测试案例）

## 测试验证
✅ 成功分析股票K线图（提取价格、涨跌幅、技术指标）  
✅ 支持 AASTOCKS、通达信等截图  
✅ 响应时间 20-60 秒

## License
MIT
