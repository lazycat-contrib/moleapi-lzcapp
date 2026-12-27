# 探径 · MoleAPI

[探径官网](https://ca-x.github.io/moleapi-web/) · [下载 LPK](https://github.com/lazycat-contrib/moleapi-lzcapp/releases/latest)

## 安装与升级

- 新安装无需填写参数。请在分享应用前由管理员登录懒猫、打开探径并设置首个账号和密码。首位注册者成为管理员。初始化令牌由网关在注册时注入，无需查看日志。
- 旧版直接升级，不要卸载。先备份 `/lzcapp/var/moleapi`（含 SQLite 和授权目录），原账号可继续登录。成功注册或登录后，懒猫按用户保存登录信息并在下次自动填充。请勿在他人的懒猫账号下登录。
- 仅在需要时开启「开放注册」或「允许内网调试」。开启后者意味着工作台用户可从微服访问内网，请仅向可信用户授权。新安装两项都关闭。
- NSH 客户端通过应用地址和探径账号独立登录。登录、工作区和授权等客户端 API 由探径自身鉴权。Web 端导入、导出接入懒猫网盘选择器。

## 发布维护

使用公开的 [Linux x86_64 服务端归档](https://github.com/ca-x/moleapi-web/releases)，不从私有仓库拉取源码。更新 `package.yml`、Dockerfile 的下载地址、SHA256 与版本检查后推送对应 `vX.Y.Z` 标签。`LazyCat Publish` 在 Linux amd64 校验并内嵌服务端及 Java 运行时，发布带版本号的 LPK 到 GitHub Releases，再提交喵喵商店和懒猫官方商店。手动运行前请核对版本和审核状态。

组织 Actions Secrets：`LZC_API_TOKEN`、`APPSTORE_URL`、`APPSTORE_TOKEN`，可选 `PRIVATE_STORE_GROUP_CODES`。不要在仓库中存放实际凭据。网盘脚本来源：[LazyCat 官方文档](https://developer.lazycat.cloud/lazycat-file-picker-auto-intercept)。
