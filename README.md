# agent-config

跨机器同步的 Antigravity 全局规则（`GEMINI.md`）与 8 个可移植核心 Skills。

仅包含与机器无关的纯文本规则与技能，**不包含**登录凭证、会话缓存、服务器专属 `hooks.json` 或绑定 `/mnt/*` 路径的本地技能。

## 包含内容

- `GEMINI.md`：中文回复、反防御性打补丁与 3-Gate 科研盲审铁律、AFA/WFA 学术 Beamer 规范、通用工程协作/Swarm/窄终端沟通/Compaction 恢复纪律。
- `skills/`（8 个可移植 Skill）：
  - `academic-beamer-slides`
  - `adversarial-review`
  - `decision-brief`
  - `first-principles-advisor`
  - `high-rigor-delivery`
  - `init-memory`
  - `swarm`
  - `terminal-mermaid`

## 首次推送到自己的私有 Git 仓库

在 GitHub / GitLab 新建空私有库后执行：

```bash
cd /home/haojian/Code/agent-config
git remote add origin <你的私有仓库URL>
git push -u origin main
```

## 在其他电脑安装与同步

**Linux / macOS**：

```bash
git clone <你的私有仓库URL> ~/agent-config
cd ~/agent-config
./install.sh                # 默认复制安装（最安全）
# 或 ./install.sh --mode symlink  # 软链安装：git pull 后即刻生效
```

**Windows (PowerShell)**：

```powershell
git clone <你的私有仓库URL> "$env:USERPROFILE\agent-config"
powershell -ExecutionPolicy Bypass -File "$env:USERPROFILE\agent-config\install.ps1"
```

安装脚本会自动备份目标机器上已有的 `~/.gemini/GEMINI.md`，且**不会**覆盖或删除目标机器上独有的其他 Skill 与 `hooks.json`。
