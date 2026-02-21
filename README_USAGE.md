# 🚀 商城项目开发助手 (manage.sh)

为了方便在不同机器上快速开始开发，本项目集成了一个一键管理脚本 `manage.sh`。

## 🛠️ 快速开始

在首次使用或更换机器后，请确保已给予脚本执行权限：
```bash
chmod +x manage.sh

1. 初始化环境
如果你是在新机器上操作，先运行此命令配置 Git 用户信息：

Bash
./manage.sh init
2. 开启开发模式
自动启动 MySQL、Redis、Etcd 等 Docker 容器：

Bash
./manage.sh start
3. 保存并同步进度
当你完成阶段性学习后，运行此命令一键提交代码并推送到 GitHub：

Bash
./manage.sh save
4. 彻底休眠
当你准备关闭 WSL 或 VS Code 前，运行此命令停止容器以节省系统资源：

Bash
./manage.sh stop
注意： 请确保你已经安装了 docker-compose 并配置了 GitHub 的 SSH Key。
---

### 💡 为什么这样配合最完美？
1. **README_USAGE.md**：这是给“未来的你”看的。半年后你可能忘了命令怎么敲，打开文档一眼就明白。
2. **manage.sh**：它是真正的执行者。
3. **解耦**：脚本里的 `MALL_DIR` 采用了动态获取路径的方式，这意味着你把 `go-mall` 文件夹移动到任何地方（比如从 `~/go_learn` 搬到 `~/work`），脚本依然能精准找到 `docker-compose.yml`。



**现在你可以先把脚本和文档复制进去。如果你已经把这个项目关联了 GitHub 仓库，试运行一下 `./manage.sh save`，看看能不能把这两个新文件直接同步上去？**