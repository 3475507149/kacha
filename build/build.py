#!/usr/bin/env python3
"""从 source/ 构建可安装的 Kacha APK。

依赖：python3、apktool 2.9+、zipalign、apksigner（Android build-tools），JDK。
签名需要一个自己的 keystore，见 docs/BUILD.md；不提供私钥，仓库里只有公钥证书。

用法：
    python3 build/build.py --keystore ~/kacha.jks --ks-pass pass:xxx --key-pass pass:xxx \
        [--version-name 5.0.0] [--version-code 68] [--out Kacha-5.0.0.apk]

为什么要「拼装」而不是直接用 apktool 的产物：
apktool 重新打包时 aapt2 会重排 resources.arsc、重写 XML，个别资源目录也会换限定符
（例如 mipmap-anydpi-v26 变成 v21）。这些差异对本应用没有功能影响，但会让产物和基线
无法逐字节比对。所以这里沿用基线 APK 的 res/、resources.arsc 和 assets，只替换
AndroidManifest.xml、classes.dex、classes2.dex 这三个真正承载代码的部分，
产物因此可以逐条核对到 source/ 里的源码。
"""
import argparse
import os
import shutil
import subprocess
import sys
import tempfile
import zipfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def run(cmd, **kw):
    print("+ " + " ".join(cmd) if isinstance(cmd, list) else "+ " + cmd)
    subprocess.run(cmd, check=True, **kw)


def splice(base_apk, built_apk, out_apk):
    """基线资源 + 本次构建的 AndroidManifest / classes.dex / classes2.dex。"""
    src = zipfile.ZipFile(base_apk)
    zb = zipfile.ZipFile(built_apk)
    manifest = zb.read("AndroidManifest.xml")
    dex = zb.read("classes.dex")
    dex2 = zb.read("classes2.dex")

    if os.path.exists(out_apk):
        os.remove(out_apk)
    zo = zipfile.ZipFile(out_apk, "w")
    for i in src.infolist():
        n = i.filename
        if n.startswith("META-INF/"):
            continue
        if n == "AndroidManifest.xml":
            data = manifest
        elif n == "classes.dex":
            data = dex
        elif n == "classes2.dex":
            data = dex2
        else:
            data = src.read(n)
        zi = zipfile.ZipInfo(n, date_time=(2026, 1, 1, 12, 0, 0))
        zi.compress_type = zipfile.ZIP_DEFLATED
        zi.external_attr = i.external_attr
        zo.writestr(zi, data)
    if "classes2.dex" not in [i.filename for i in src.infolist()]:
        zi = zipfile.ZipInfo("classes2.dex", date_time=(2026, 1, 1, 12, 0, 0))
        zi.compress_type = zipfile.ZIP_DEFLATED
        zo.writestr(zi, dex2)
    zo.close()


def set_version(name, code):
    p = os.path.join(ROOT, "source", "apktool.yml")
    with open(p, encoding="utf-8") as f:
        s = f.read()
    import re
    s = re.sub(r"versionCode: '[0-9]+'", "versionCode: '%d'" % code, s)
    s = re.sub(r"versionName: [^\n]+", "versionName: %s" % name, s)
    with open(p, "w", encoding="utf-8") as f:
        f.write(s)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--version-name")
    ap.add_argument("--version-code", type=int)
    ap.add_argument("--out", default=os.path.join(ROOT, "Kacha-build.apk"))
    ap.add_argument("--keystore", required=True)
    ap.add_argument("--ks-pass", required=True)
    ap.add_argument("--key-pass", required=True)
    ap.add_argument("--alias", default="kacha")
    a = ap.parse_args()

    if a.version_name or a.version_code:
        set_version(a.version_name or "", a.version_code or 0)

    tmp = tempfile.mkdtemp(prefix="kacha-build-")
    built = os.path.join(tmp, "built.apk")
    unsigned = os.path.join(tmp, "unsigned.apk")
    aligned = os.path.join(tmp, "aligned.apk")

    run(["apktool", "b", os.path.join(ROOT, "source"), "-o", built, "--use-aapt2"],
        stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    splice(os.path.join(ROOT, "Kacha-3.8.0.apk"), built, unsigned)
    run(["zipalign", "-p", "-f", "4", unsigned, aligned])
    run(["apksigner", "sign", "--ks", os.path.expanduser(a.keystore),
         "--ks-pass", a.ks_pass, "--key-pass", a.key_pass,
         "--ks-key-alias", a.alias,
         "--v1-signing-enabled", "true", "--v2-signing-enabled", "true",
         "--v3-signing-enabled", "true", "--out", a.out, aligned])
    shutil.rmtree(tmp, ignore_errors=True)
    print("built %s (%d bytes)" % (a.out, os.path.getsize(a.out)))


if __name__ == "__main__":
    main()
