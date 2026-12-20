# 宝石商人 · Linux 安装

适用于 Linux x86_64、Docker Engine 和 Compose v2。服务占用 TCP 8081，使用独立容器 gemport 和命名卷 gemport_gem-data。无登录保护，请限制安全组来源并优先使用 HTTPS 反代。与飞行棋可并行运行。

## 离线安装

从项目维护者处取得可信的 gemport-linux-amd64.zip。将完整压缩包上传至服务器。在空目录执行以下命令，服务器无需登录 GitHub。

```bash
unzip gemport-linux-amd64.zip
bash install-offline.sh
curl -fsS http://127.0.0.1:8081/health
```

脚本核对包内 SHA-256，导入镜像并启动容器。包内校验不能证明来源，请使用可信渠道。后续更新在新目录重复操作。浏览器打开 http://服务器IP:8081 。不要删除数据卷。

## 签名自动更新

仅当 [Releases](https://github.com/StirfriedPork/gemport-install/releases) 已列出含 auto.sh 的正式版本时可用。与离线模式二选一。以 root 在支持 systemd 的服务器安装，需 curl、OpenSSL、flock、sha256sum。先从可信发布记录核对安装器。

```bash
curl -fsSL --retry 3 https://github.com/StirfriedPork/gemport-install/releases/latest/download/auto.sh -o /root/gemport-auto.sh
bash /root/gemport-auto.sh
```

安装在 /opt/apps/gemport，每 10 分钟检查签名和镜像哈希。升级健康检查失败时退回上一版，数据不回滚。日志用 `journalctl -u gemport-update -n 60` 查看。手动回滚使用 `bash /root/gemport-auto.sh rollback`。
