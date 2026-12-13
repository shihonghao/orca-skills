# orca-skills

Orca bot 团队自有 Skill 的维护库。只放自写规则；第三方 Skill 不进库，只在 `patches/` 存本地补充和来源记录。

## 结构
- `skills/<name>/SKILL.md` — 自写规则，一条一个目录
- `manifest.tsv` — 映射表：skill 名 → 装给哪个 bot
- `sync.sh` — 把库里的规则同步到本机 Orca bot 目录（`~/.orca/bots/<bot>/skills/`）
- `patches/` — 第三方 Skill 的本地补充，更新上游时重新贴上

## 维护规则
- 改规则先改库、提交，再跑 `./sync.sh` 同步；不要直接改 bot 目录里的副本。
- 新规则先审、先试跑，无可见改善不保留。
- 规则与 bot 的 SOUL、项目规则或明确授权冲突时，以后者为准。
- 第三方 Skill 更新：先比上游差异，保住 `patches/` 里的本地补充，不自动升级。

## 当前映射
见 manifest.tsv。第三方已装：Review 的 code-review-and-quality（addyosmani/agent-skills）、QA 的 webapp-testing（anthropics/skills），2026-12-13 安装，安装来源 commit 未确认，原文哈希见 patches/SOURCES.md。
