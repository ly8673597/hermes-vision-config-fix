---
name: vision-config-fix
description: 修复 Hermes Agent 的 vision_analyze 工具，配置 OpenRouter 多模态模型支持图像分析和截图识别
tags:
  - vision
  - image-analysis
  - configuration
  - troubleshooting
created: 2026-04-22
author: Hermes
version: 1.0.0
---

# Vision 功能配置修复指南

## 描述
修复 Hermes Agent 的 vision_analyze 工具无法正常工作的问题，配置 OpenRouter 多模态模型支持图像分析。

## 触发条件
- vision_analyze 工具报错："/config/models/dragonite is not a multimodal model"
- 无法分析图片截图，提示模型不支持多模态输入
- auxiliary.vision 配置为空或缺失

## 修复步骤

### 1. 检查当前配置
```bash
hermes config show auxiliary.vision
```

如果显示为空或仅有空的配置项，需要继续以下步骤。

### 2. 配置 Vision 提供商和模型
```bash
hermes config set auxiliary.vision.provider openrouter
hermes config set auxiliary.vision.model openai/gpt-4o-mini
```

**推荐的 vision 模型组合：**
- `openrouter` 提供商 + `openai/gpt-4o-mini`（性价比高）
- `openrouter` 提供商 + `openai/gpt-4o`（功能完整）
- `anthropic` 提供商 + `claude-sonnet-4`（Claude 系列）
- `openrouter` 提供商 + `anthropic/claude-3.5-sonnet`（通用）

### 3. 确保 OpenRouter API Key 已设置
检查 Hermes 配置中的 API key 是否有效。通常已通过 hermes setup 配置。

### 4. 验证配置
```bash
# 查看配置
hermes config show auxiliary.vision

# 预期输出包含：
# provider: openrouter
# model: openai/gpt-4o-mini
```

### 5. 测试 Vision 功能
```python
# 通过子进程调用测试
import subprocess

result = subprocess.run([
    'hermes', 'chat',
    '-q', '请描述这张图片的内容',
    '--image', '/path/to/image.png',
    '-Q'
], capture_output=True, text=True, timeout=120)

print(result.stdout)
```

或直接在 Hermes 会话中使用 `vision_analyze` 工具。

## 验证标准

✅ 成功配置后：
- vision_analyze 可以调用并返回分析结果
- 无 "not a multimodal model" 错误
- 能识别图片中的文字、图表、数据
- 响应时间合理（首次约30-60秒加载模型）

❌ 失败迹象：
- 仍然提示模型不支持多模态
- API key 错误或缺失
- 网络连接超时
- 配置文件格式错误

## 注意事项

1. **API Key 来源**：vision 功能会自动继承主模型配置的 OpenRouter 凭证
2. **模型选择**：`openai/gpt-4o-mini` 速度快、成本低，适合常规截图分析；需要更精确时可切换为 `openai/gpt-4o`
3. **图片格式**：支持 PNG、JPG、GIF，建议截图尺寸适中（< 2MB）
4. **超时设置**：默认 30 秒，可调整 `auxiliary.vision.timeout`
5. **首次延迟**：首次调用会下载/加载模型，可能需要30-60秒

## 回滚方案

如需恢复默认（禁用 vision）：
```bash
hermes config unset auxiliary.vision.provider
hermes config unset auxiliary.vision.model
```

或完全禁用：
```bash
hermes config set auxiliary.vision.provider disabled
```

## 实际测试案例

**测试图片**：中国移动 K线图截图
**配置**：openrouter + openai/gpt-4o-mini
**结果**：✅ 成功提取股票代码、当前价格、涨跌幅、技术指标等信息

**测试图片**：晨光股份 K线图截图
**配置**：同上
**结果**：✅ 成功识别股票名称、价格、图表类型、时间周期等

---

**创建日期**: 2026-04-22
**Hermes 版本**: 兼容最新
**测试状态**: ✅ 已验证
**适用场景**: 股票图表分析、截图内容提取、图像理解