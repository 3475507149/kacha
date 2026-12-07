#!/usr/bin/env python3
"""不依赖 aapt2 的构建：smali 汇编 dex + 基线 APK 拼装 + 改清单版本号 + 签名。

本机是 aarch64，SDK 里的 aapt2 / zipalign 是 x86_64（proot 没有 binfmt，跑不了），
所以不再用 apktool 重编译资源。基线 APK（Kacha-5.2.5.apk）里的 res / resources.arsc /
assets 原样保留，只替换 classes.dex / classes2.dex 并在二进制清单里就地改写版本号。

依赖：java、smali jar、zipalign（qemu 包装）、apksigner。
用法：
    python3 build/build2.py --version-name 5.4.0 --version-code 78 \
        --keystore /path/kacha-v5.jks --ks-pass pass:xxx --key-pass pass:xxx \
        --out Kacha-5.4.0.apk
"""
import argparse
import os
import shutil
import subprocess
import sys
import tempfile
import zipfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, "build"))
import axml  # noqa: E402
import axmlperm  # noqa: E402

# 内置文件管理器要用到存储权限；基线清单里一条都没有，只能往二进制清单里插。
PERMS = [
    "android.permission.READ_EXTERNAL_STORAGE",
    "android.permission.WRITE_EXTERNAL_STORAGE",
    "android.permission.MANAGE_EXTERNAL_STORAGE",
]

BASE_APK = os.path.join(ROOT, "Kacha-5.2.5.apk")
SMALI_JAR = os.environ.get("SMALI_JAR", "/root/smali.jar")
JAVA = "java"


def run(cmd, **kw):
    print("+ " + " ".join(cmd))
    subprocess.run(cmd, check=True, **kw)


def assemble(src, out):
    run([JAVA, "-jar", SMALI_JAR, "assemble", "-a", "29", "-o", out, src])


def build_apk(dex1, dex2, manifest, out):
    src = zipfile.ZipFile(BASE_APK)
    if os.path.exists(out):
        os.remove(out)
    zo = zipfile.ZipFile(out, "w")
    for i in src.infolist():
        n = i.filename
        if n.startswith("META-INF/"):
            continue
        if n == "AndroidManifest.xml":
            data = manifest
        elif n == "classes.dex":
            data = dex1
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


def set_version_in_source(name, code):
    p = os.path.join(ROOT, "source", "apktool.yml")
    import re
    with open(p, encoding="utf-8") as f:
        s = f.read()
    s = re.sub(r"versionCode: '[0-9]+'", "versionCode: '%d'" % code, s)
    s = re.sub(r"versionName: [^\n]+", "versionName: %s" % name, s)
    with open(p, "w", encoding="utf-8") as f:
        f.write(s)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--version-name", required=True)
    ap.add_argument("--version-code", type=int, required=True)
    ap.add_argument("--out", default=os.path.join(ROOT, "Kacha-build.apk"))
    ap.add_argument("--keystore", required=True)
    ap.add_argument("--ks-pass", required=True)
    ap.add_argument("--key-pass", required=True)
    ap.add_argument("--alias", default="kacha")
    ap.add_argument("--no-source-bump", action="store_true")
    a = ap.parse_args()

    if len(a.version_name) != 5:
        raise SystemExit("versionName 必须 5 个字符（清单里是等长就地替换）")

    tmp = tempfile.mkdtemp(prefix="kacha-build2-")
    dex1 = os.path.join(tmp, "classes.dex")
    dex2 = os.path.join(tmp, "classes2.dex")
    assemble(os.path.join(ROOT, "source", "smali"), dex1)
    assemble(os.path.join(ROOT, "source", "smali_classes2"), dex2)
    print("dex: %d / %d bytes" % (os.path.getsize(dex1), os.path.getsize(dex2)))

    base = zipfile.ZipFile(BASE_APK)
    manifest = axml.patch_manifest_bytes(base.read("AndroidManifest.xml"),
                                         a.version_code, a.version_name)
    manifest = axmlperm.add_permissions(manifest, PERMS)
    base.close()

    unsigned = os.path.join(tmp, "unsigned.apk")
    aligned = os.path.join(tmp, "aligned.apk")
    build_apk(open(dex1, "rb").read(), open(dex2, "rb").read(), manifest, unsigned)
    # 基线 APK 里所有条目都是 deflate 的（没有 stored 的 .so / resources.arsc），
    # 对齐本来就不影响安装和运行；zipalign 是 x86_64 的，本机 qemu 下会静默失败，
    # 所以只在它能跑通时才用。
    sign_src = unsigned
    try:
        subprocess.run(["zipalign", "-p", "-f", "4", unsigned, aligned],
                       check=True, stdout=subprocess.DEVNULL,
                       stderr=subprocess.DEVNULL)
        sign_src = aligned
    except Exception:
        print("zipalign 不可用，跳过（全部条目都是压缩存储，不影响安装）")
    run(["apksigner", "sign", "--ks", os.path.expanduser(a.keystore),
         "--ks-pass", a.ks_pass, "--key-pass", a.key_pass,
         "--ks-key-alias", a.alias,
         "--v1-signing-enabled", "true", "--v2-signing-enabled", "true",
         "--v3-signing-enabled", "true", "--out", a.out, sign_src])
    shutil.rmtree(tmp, ignore_errors=True)
    if not a.no_source_bump:
        set_version_in_source(a.version_name, a.version_code)
    print("built %s (%d bytes)" % (a.out, os.path.getsize(a.out)))


if __name__ == "__main__":
    main()
