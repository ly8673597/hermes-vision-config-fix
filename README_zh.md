# Hermes Vision 配置修复

快速修复 Hermes Agent 的 vision_analyze 工具，配置 OpenRouter 多模态模型支持图像分析和截图识别。

## 问题现象
- 报错：`"/config/models/dragonite is not a multimodal model"`
- vision_analyze 无法工作
- 无法分析截图、识别图片内容

## 修复步骤

### 方式一：命令行修复（推荐）
```bash
hermes config set auxiliary.vision.provider openrouter
hermes config set auxiliary.vision.model openai/gpt-4o-mini
```

### 方式二：手动编辑配置文件
编辑 `~/.hermes/config.yaml`：
```yaml
auxiliary:
  vision:
    provider: openrouter
    model: openai/gpt-4o-mini
```

### 方式三：使用安装脚本
```bash
# 克隆仓库
git clone https://github.com/ly8673597/hermes-vision-config-fix.git
cd hermes-vision-config-fix

# 运行自动安装
./install.sh
```

## 前置条件
- 已安装 Hermes Agent
- 已配置 OpenRouter API key
- 支持 Python 3.9+

## 验证功能
```bash
# 测试图片分析
hermes chat -q "描述这张图片" --image test.png -Q
```

## 详细文档
请参阅 [SKILL.md](SKILL.md)（完整的中文指南，包含故障排查、回滚方案、实际测试案例）

## 测试案例
✅ 中国移动K线图分析：提取股票代码、价格、涨跌幅  
✅ 晨光股份K线图分析：识别当前价、技术指标、图表类型  
✅ AASTOCKS网站截图验证通过

## License
MIT
