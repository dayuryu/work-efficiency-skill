# work-efficiency · Claude Code Skill

一个 **Claude Code Agent Skill**,封装了一套「高效工作与输出质量规范」:统一语气、排版(列表 vs 散文)、何时联网搜索、按复杂度分配工作量、搜索技巧、文件/产物的创建与交付约定。

> 只覆盖**效率与质量**,不含安全/合规限制(那些由底层模型与平台自带,无需重复)。
> 提炼自一份公开系统提示词存档,已改写为与具体模型无关的通用规范。

## 安装

### 方式一:直接 clone 到 skills 目录(推荐,最快)

skill 本体就在仓库根目录,clone 进去即装好:

```bash
# macOS / Linux / Windows(Git Bash)
git clone https://github.com/<your-name>/work-efficiency-skill.git ~/.claude/skills/work-efficiency
```

```powershell
# Windows PowerShell
git clone https://github.com/<your-name>/work-efficiency-skill.git "$env:USERPROFILE\.claude\skills\work-efficiency"
```

以后更新:进入该目录 `git pull` 即可,Claude Code 会实时热加载,无需重开窗口。

### 方式二:clone 到任意位置,再用脚本安装

```bash
git clone https://github.com/<your-name>/work-efficiency-skill.git
cd work-efficiency-skill

# macOS / Linux / Git Bash
bash install.sh

# Windows PowerShell
./install.ps1
```

脚本会把 `SKILL.md` 复制到 `~/.claude/skills/work-efficiency/`。

## 使用

- 在 Claude Code 里输入 `/work-efficiency` 调用,或对话中说「按效率规范来 / 用工作规范」触发。
- 这是**风格规范**而非任务型 skill,**不会自动触发**,需要主动调用。
- 若希望它在某个项目里**一直生效**,把 `SKILL.md` 的正文内容放进该项目的 `CLAUDE.md` 更合适。

## 热加载说明

Claude Code 会监视 `~/.claude/skills/` 目录,新增/修改/删除 skill **在当前会话内即时生效,无需重启**。唯一例外:如果某台机器上 `~/.claude/skills/` 这个**顶层目录在会话启动时还不存在**,首次创建后需重启一次 Claude Code 才会开始监视。

## 目录结构

```
work-efficiency-skill/
├── SKILL.md       # skill 本体(YAML frontmatter + 规范正文)
├── README.md      # 本文件
├── install.sh     # macOS / Linux / Git Bash 安装脚本
├── install.ps1    # Windows PowerShell 安装脚本
└── .gitignore
```

## License

个人使用,可自由修改。
