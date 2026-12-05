#!/usr/bin/env python3
"""极简 AXML（二进制 AndroidManifest.xml）读写：只改 versionCode / versionName。

因为本机是 aarch64，而 SDK 里的 aapt2 只有 x86_64，跑不起来（proot 里没有 binfmt），
所以构建时不再用 apktool 重编译资源，而是直接把基线 APK 的 res / resources.arsc
原样保留，只替换 classes.dex / classes2.dex，并在二进制清单里就地改写版本号。
"""
import struct

RES_STRING_POOL = 0x0001
RES_XML_START_ELEMENT = 0x0102
TYPE_STRING = 0x03
TYPE_INT_DEC = 0x10


class Pool:
    def __init__(self, data, off):
        (typ, hsize, size, count, scount, flags,
         sstart, ststart) = struct.unpack_from("<HHIIIIII", data, off)
        self.off = off
        self.size = size
        self.count = count
        self.flags = flags
        self.utf8 = bool(flags & 0x100)
        self.data_off = off + sstart
        self.offsets = [struct.unpack_from("<I", data, off + 28 + 4 * i)[0]
                        for i in range(count)]

    def read(self, data, i):
        p = self.data_off + self.offsets[i]
        if self.utf8:
            n = data[p]
            p += 1
            if n & 0x80:
                p += 1
            n2 = data[p]
            p += 1
            if n2 & 0x80:
                n2 = ((n2 & 0x7f) << 8) | data[p]
                p += 1
            return data[p:p + n2].decode("utf-8", "replace")
        n = struct.unpack_from("<H", data, p)[0]
        p += 2
        if n & 0x8000:
            n = ((n & 0x7fff) << 16) | struct.unpack_from("<H", data, p)[0]
            p += 2
        return data[p:p + 2 * n].decode("utf-16-le", "replace")


def find_chunk(data, typ, start=8):
    p = start
    while p + 8 <= len(data):
        t, hs, sz = struct.unpack_from("<HHI", data, p)
        if t == typ:
            return p
        if sz < 8:
            break
        p += sz
    return -1


def attrs(data, pool, elem_off):
    (typ, hs, sz, line, comment, ns, name, astart, asize,
     acount, iidx, cidx, sidx) = struct.unpack_from("<HHIIIIIHHHHHH", data, elem_off)
    out = []
    base = elem_off + hs + astart
    for i in range(acount):
        a = base + i * asize
        ans, aname, raw, vsize, res0, dtype, dval = struct.unpack_from(
            "<IIIHBBI", data, a)
        out.append(dict(off=a, ns=ans, name=pool.read(data, aname),
                        raw=raw, dtype=dtype, data=dval, size=vsize))
    return out


def describe(path):
    data = bytearray(open(path, "rb").read())
    xml_off = find_chunk(data, 0x0003)
    return data, xml_off


def patch_manifest_bytes(data, version_code=None, version_name=None):
    """就地打补丁：返回新的 bytes（长度不变）。"""
    data = bytearray(data)
    pool = None
    p = 8
    while p + 8 <= len(data):
        t, hs, sz = struct.unpack_from("<HHI", data, p)
        if t == RES_STRING_POOL:
            pool = Pool(data, p)
        elif t == RES_XML_START_ELEMENT:
            for a in attrs(data, pool, p):
                if a["name"] == "versionCode" and version_code is not None:
                    struct.pack_into("<I", data, a["off"] + 16, version_code)
                elif a["name"] == "versionName" and version_name is not None:
                    old = pool.read(data, a["data"])
                    if len(old) == len(version_name):
                        idx = a["data"]
                        s_off = pool.data_off + pool.offsets[idx]
                        if pool.utf8:
                            n1 = data[s_off]
                            q = s_off + 1
                            if n1 & 0x80:
                                q += 1
                            n2 = data[q]
                            q += 1
                            if n2 & 0x80:
                                n2 = ((n2 & 0x7f) << 8) | data[q]
                                q += 1
                            raw = version_name.encode("utf-8")
                            if n2 == len(raw):
                                data[q:q + n2] = raw
                            else:
                                raise SystemExit("versionName 长度不一致：%r -> %r"
                                                 % (old, version_name))
                        else:
                            raw = version_name.encode("utf-16-le")
                            q = s_off + 2
                            if len(raw) != 2 * len(version_name):
                                raise SystemExit("bad utf16")
                            data[q:q + len(raw)] = raw
                    else:
                        raise SystemExit("versionName 必须等长（%r -> %r）"
                                         % (old, version_name))
        elif t == RES_XML_START_ELEMENT and pool is None:
            raise SystemExit("string pool 未找到")
        if sz < 8:
            break
        p += sz
    return bytes(data)


def dump(path):
    data = bytearray(open(path, "rb").read())
    p = 8
    while p + 8 <= len(data):
        t, hs, sz = struct.unpack_from("<HHI", data, p)
        if t == RES_STRING_POOL:
            pool = Pool(data, p)
        elif t == RES_XML_START_ELEMENT:
            name = pool.read(data, struct.unpack_from("<I", data, p + 20)[0])
            if name in ("manifest", "application"):
                print("[", name, "]")
                for a in attrs(data, pool, p):
                    val = (a["data"] if a["dtype"] != TYPE_STRING
                           else pool.read(data, a["data"]))
                    print("   ", a["name"], "=", repr(val),
                          "type=0x%02x" % a["dtype"])
        if sz < 8:
            break
        p += sz


if __name__ == "__main__":
    import sys
    dump(sys.argv[1])
