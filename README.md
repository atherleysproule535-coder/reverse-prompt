# reverse-prompt

把图片或视频喂给 AI，提取可复用的生成提示词，并仿照原作风格再创作。

Feed an image or video to your AI agent; it reverse-engineers the generation prompt and recreates new content in the same style.

## 它能做什么

- **图片反推**：六维拆解（主体 / 构图 / 风格媒介 / 色彩光影 / 质感 / 文字版式）
- **视频反推**：自动抽帧 + 镜头运动、主体动态、转场、声音拆解
- **四件套输出**：风格指纹（可迁移的画风）、复刻提示词（中英双版）、负面提示词、仿照示例
- **仿照生成**：把风格指纹套到新题材，生成后与原作对齐自检

## 安装

```bash
npx skills add atherleysproule535-coder/reverse-prompt
```

或手动把本目录放进你的 skills 文件夹（如 `~/.muse/skills/reverse-prompt/`）。

## 使用

对接入了本 skill 的 AI 说：

- 「（发图片）提取这张图的提示词」
- 「（发视频）反推这个视频的提示词，照着这个风格做一段海边日落」
- 「这是什么画风？给我一套能复用的风格描述」

## 依赖

- 视频抽帧需要 `ffmpeg` / `ffprobe`（`scripts/extract_frames.sh`）
- 图片分析只需要 AI 本身的视觉能力

## 边界

提取的是风格与构图方法，生成结果是新创作；不复刻版权角色、品牌 Logo、名人肖像，不去水印、不冒充原作者。

## License

MIT
