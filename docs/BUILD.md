# 从源码构建

`source/` 是完整代码（apktool 反编译树：smali、smali_classes2、res、AndroidManifest.xml、apktool.yml），
`build/build.py` 负责打包和签名。下面这套流程产出的 APK 和 Releases 里的包是同一套输入、同一条流程。

## 依赖

| 工具 | 版本 | 说明 |
| --- | --- | --- |
| python3 | 3.8+ | 只用来拼装 zip，不装第三方库 |
| apktool | 2.9+ | 必须支持 multidex（`smali_classes2`） |
| zipalign / apksigner | build-tools 30+ | Android SDK 里的命令 |
| JDK | 17+ | apksigner 和 keytool 要用 |
| 基线 | `Kacha-3.8.0.apk` | 仓库根目录，提供 res/ 与 resources.arsc |

## 构建

```sh
python3 build/build.py \
    --version-name 5.0.0 \
    --version-code 68 \
    --out Kacha-5.0.0.apk \
    --keystore ~/kacha-v5.jks \
    --ks-pass pass:****** \
    --key-pass pass:******
```

不带 `--version-name/--version-code` 时用 `source/apktool.yml` 里现有的版本号。

脚本做的事：

1. `apktool b source -o built.apk --use-aapt2`
2. 从 `built.apk` 里取 `AndroidManifest.xml`、`classes.dex`、`classes2.dex`
3. 用 `Kacha-3.8.0.apk` 的 `res/`、`resources.arsc`、`assets` 和上面的三份文件拼成新包
4. `zipalign -p -f 4`
5. `apksigner sign`（v1 + v2 + v3）

### 为什么要「拼装」

第 3 步看起来多余，但它解决两个实际问题：

- apktool 重新打包时 aapt2 会重排 `resources.arsc`、重写 XML，个别资源目录还会换限定符
  （`mipmap-anydpi-v26` 变成 `v21`）。功能上没差别，但产物就没法和基线逐字节对照了
- 只替换承载代码的三个文件，等于把「改了什么」约束在代码范围内，资源和基线完全一致

如果你不在意这些，也可以直接 `apktool b source -o out.apk` 然后签名，装上去一样能用。

## 自己生成密钥

```sh
keytool -genkeypair -v -keystore ~/my-kacha.jks -alias kacha \
    -keyalg RSA -keysize 4096 -validity 10000 \
    -storepass 你的密码 -keypass 你的密码 \
    -dname "CN=Kacha, OU=Kacha, O=Kacha, L=CN, ST=CN, C=CN"
```

用你自己的密钥签出来的包，**不能**覆盖本仓库发布的版本（签名不同），装之前要先卸载旧版。
这也意味着：私钥一旦丢失，就没法再给已经装了的人发更新了，请自己备份。

## 验证产物

```sh
apksigner verify --print-certs Kacha-5.0.0.apk     # 签名与证书指纹
aapt dump badging Kacha-5.0.0.apk | head -1        # 包名、versionCode、versionName
sha256sum Kacha-5.0.0.apk                          # 和 Release 说明里的值比对
```

## 已知限制

- 构建依赖基线 APK 作为资源来源；没有它就只能靠 aapt2 重新编译资源，产物会有细微差异
- 仓库里没有 Gradle 工程：这个项目的构建方式就是「反编译 → 改 → 重新打包」，不是常规 Android 项目
- 在不同版本的 apktool 上重建，dex 字节可能不同（同一份 smali，不同的重组顺序），功能一致

## 在 aarch64 上构建（没有 x86_64 aapt2 时）

本机（手机上的 Ubuntu proot）是 aarch64，而 Android SDK build-tools 里的 `aapt2` /
`zipalign` 都是 x86_64，proot 又没有 binfmt，所以 `apktool b` 跑不起来。
这时用 `build/build2.py`，它不编译资源，只做三件事：

1. `smali assemble` 把 `source/smali`、`source/smali_classes2` 分别汇编成
   `classes.dex`、`classes2.dex`（用的是 [smali 3.x](https://github.com/baksmali/smali) 的 fat jar）
2. 拿基线 `Kacha-5.2.5.apk` 的 res / resources.arsc / assets，替换两个 dex，
   并在二进制 `AndroidManifest.xml` 里**等长**改写 `versionCode` / `versionName`
   （`build/axml.py`；所以 versionName 必须是 5 个字符）
3. `apksigner sign`（v1 + v2 + v3）

`zipalign` 在 qemu 下会静默失败，脚本会跳过它：基线包所有条目都是 deflate 的，
没有需要 4 字节/4K 对齐的 stored 条目（`resources.arsc`、`.so`），不影响安装和运行。

```sh
python3 build/build2.py --version-name 5.4.0 --version-code 78 \
    --out Kacha-5.4.0.apk --keystore ~/kacha-v5.jks \
    --ks-pass pass:****** --key-pass pass:******
```
