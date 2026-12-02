# 签名文件

`kacha.jks` 是这个应用唯一的发布签名。**改名、删掉或者丢了，所有已安装的用户都无法再覆盖升级**，只能卸载重装。

| 项目 | 值 |
| --- | --- |
| 文件 | `kacha.jks` |
| 别名 | `kacha` |
| 库口令 | `kacha2026` |
| 密钥口令 | `kacha2026` |
| 算法 | RSA 2048 / SHA384withRSA，有效期到 2056 年 |

放在公开仓库里是有意的：这个应用没有服务器，更新包只能由同一把私钥签名，签名一丢更新链就断了。任何人拿到它最多能签一个同包名的 APK，没法改这个仓库里发布的更新包。

构建签名：

```sh
apksigner sign --ks kacha.jks --ks-key-alias kacha \
  --ks-pass pass:kacha2026 --key-pass pass:kacha2026 \
  --v1-signing-enabled true --v2-signing-enabled true --v3-signing-enabled true \
  --out Kacha-x.y.z.apk app-aligned.apk
```
