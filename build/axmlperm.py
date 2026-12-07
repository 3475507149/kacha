#!/usr/bin/env python3
"""往二进制 AndroidManifest.xml 里插 <uses-permission>。

基线 APK 的清单里字符串池没有余量，加权限必须重建字符串池（追加字符串，
原有索引不变），再把已有的 uses-permission 元素整块复制、改掉名字索引插入。

只做这一件事：字符串池重建 + 元素克隆插入 + 顶层 chunk 长度修正。
用法（自检）：
    python3 build/axmlperm.py 清单文件 权限1 权限2 ...
"""
import struct
import sys

RES_XML_TYPE = 0x0003
RES_STRING_POOL_TYPE = 0x0001
RES_XML_RESOURCE_MAP_TYPE = 0x0180
RES_XML_START_ELEMENT_TYPE = 0x0102
RES_XML_END_ELEMENT_TYPE = 0x0103
RES_XML_CDATA_TYPE = 0x0104
RES_XML_START_NS_TYPE = 0x0100
RES_XML_END_NS_TYPE = 0x0101

ATTR_SIZE = 0x14


def _u16(b, o):
    return struct.unpack_from("<H", b, o)[0]


def _u32(b, o):
    return struct.unpack_from("<I", b, o)[0]


def parse_pool(data):
    """返回 (chunk_start, chunk_size, strings, raw_bytes_of_each, flags)。"""
    start = 8
    if _u16(data, start) != RES_STRING_POOL_TYPE:
        raise SystemExit("不是从字符串池开始")
    hsize = _u16(data, start + 2)
    size = _u32(data, start + 4)
    count = _u32(data, start + 8)
    styles = _u32(data, start + 12)
    flags = _u32(data, start + 16)
    sstart = _u32(data, start + 20)
    if styles:
        raise SystemExit("清单带 style 字符串池，不支持")
    if hsize != 28:
        raise SystemExit("字符串池头长 %d，预期 28" % hsize)
    offs = [_u32(data, start + hsize + i * 4) for i in range(count)]
    base = start + sstart
    raws, strs = [], []
    for i, off in enumerate(offs):
        p = base + off
        if flags & 0x100:  # UTF-8
            n1 = data[p]
            if n1 & 0x80:
                n1 = ((n1 & 0x7F) << 8) | data[p + 1]
                hp = 2
            else:
                hp = 1
            raw_len = _utf_len(data, p + hp)
            body = data[p + hp + raw_len:p + hp + raw_len + n1]
            raws.append(data[p:p + hp + raw_len + n1 + 1])
            strs.append(body.decode("utf-8", "replace"))
        else:  # UTF-16
            n = _u16(data, p)
            raws.append(data[p:p + 2 + n * 2 + 2])
            strs.append(data[p + 2:p + 2 + n * 2].decode("utf-16-le", "replace"))
    return start, size, strs, raws, flags


def _utf_len(data, p):
    n = data[p]
    if n & 0x80:
        return 2
    return 1


def encode_pool(strs, raws, flags, new_strings):
    """重建字符串池：原有字符串字节原样保留，新字符串按同样的编码追加。"""
    raw = list(raws)
    out = list(strs)
    for s in new_strings:
        if s in out:
            continue
        if flags & 0x100:
            body = s.encode("utf-8")
            if len(body) > 0x7F:
                raise SystemExit("新字符串太长")
            r = bytes([len(body)]) + bytes([len(s)]) + body + b"\x00"
        else:
            if len(s) >= 0x8000:
                raise SystemExit("新字符串太长")
            r = struct.pack("<H", len(s)) + s.encode("utf-16-le") + b"\x00\x00"
        raw.append(r)
        out.append(s)
    count = len(raw)
    offsets = []
    pos = 0
    for r in raw:
        offsets.append(pos)
        pos += len(r)
    data = b"".join(raw)
    if pos % 4:
        pad = 4 - (pos % 4)
        data += b"\x00" * pad
        pos += pad
    strings_start = 28 + count * 4
    strings_start += (-strings_start) % 4
    head = struct.pack("<HHIIIIII", RES_STRING_POOL_TYPE, 28, 0,
                       count, 0, flags, strings_start, 0)
    body = head + struct.pack("<%dI" % count, *offsets)
    body += b"\x00" * (strings_start - len(body))
    body += data
    body = body[:4] + struct.pack("<I", len(body)) + body[8:]
    return body, out


def iter_chunks(data, start, end):
    p = start
    while p + 8 <= end:
        t = _u16(data, p)
        hs = _u16(data, p + 2)
        sz = _u32(data, p + 4)
        if sz < 8 or p + sz > end:
            break
        yield p, t, hs, sz
        p += sz


def find_elements(data, body_start):
    """返回 [(offset, type, name_index, ns_index)]，只覆盖 XML 节点。"""
    out = []
    for p, t, hs, sz in iter_chunks(data, body_start, len(data)):
        if t == RES_XML_START_ELEMENT_TYPE:
            out.append((p, t, _u32(data, p + 20), _u32(data, p + 16)))
        elif t == RES_XML_END_ELEMENT_TYPE:
            out.append((p, t, _u32(data, p + 20), _u32(data, p + 16)))
    return out


def dump_tree(data, show_values=True):
    _, pool_size, strs, _, _ = parse_pool(data)
    body_start = 8 + pool_size
    depth = 0
    lines = []
    for p, t, hs, sz in iter_chunks(data, body_start, len(data)):
        if t == RES_XML_START_ELEMENT_TYPE:
            name = strs[_u32(data, p + 20)]
            attr_start = _u16(data, p + 24)
            attr_size = _u16(data, p + 26)
            attr_count = _u16(data, p + 28)
            attrs = []
            for i in range(attr_count):
                a = p + 16 + attr_start + i * attr_size
                an = strs[_u32(data, a + 4)]
                rv = _u32(data, a + 8)
                dt = data[a + 15]
                dv = _u32(data, a + 16)
                if not show_values:
                    attrs.append(an)
                elif dt == 0x03:
                    attrs.append("%s=%r" % (an, strs[dv]))
                elif dt == 0x12:
                    attrs.append("%s=%s" % (an, "true" if dv else "false"))
                elif dt == 0x10:
                    attrs.append("%s=%d" % (an, dv))
                elif dt == 0x01:
                    attrs.append("%s=@0x%08x" % (an, dv))
                else:
                    attrs.append("%s=<t%02x:%d>" % (an, dt, dv))
                del rv
            lines.append("  " * depth + "<" + name +
                         (" " + " ".join(attrs) if attrs else "") + ">")
            depth += 1
        elif t == RES_XML_END_ELEMENT_TYPE:
            depth -= 1
    return "\n".join(lines)


def clone_permission(data, strs, pool_size, name_idx_of_perm):
    """复制第一个 uses-permission 元素（start+end），返回新的字节块。"""
    body_start = 8 + pool_size
    chunks = list(iter_chunks(data, body_start, len(data)))
    up = strs.index("uses-permission")
    start_chunk = None
    for i, (p, t, hs, sz) in enumerate(chunks):
        if t == RES_XML_START_ELEMENT_TYPE and _u32(data, p + 20) == up:
            start_chunk = chunks[i]
            end_chunk = chunks[i + 1]
            break
    if start_chunk is None:
        raise SystemExit("清单里没有 uses-permission 可参照")
    p, t, hs, sz = start_chunk
    st = bytearray(data[p:p + sz])
    count = _u16(st, 0x1C)
    attr_start = _u16(st, 0x18)
    hit = False
    for i in range(count):
        a = 0x10 + attr_start + i * ATTR_SIZE
        if _u32(st, a + 4) == strs.index("name"):
            struct.pack_into("<I", st, a + 8, name_idx_of_perm)
            struct.pack_into("<I", st, a + 16, name_idx_of_perm)
            hit = True
    if not hit:
        raise SystemExit("uses-permission 里没有 name 属性")
    p2, t2, hs2, sz2 = end_chunk
    # 结束标签保持 "uses-permission"，原样复制即可
    return bytes(st) + bytes(data[p2:p2 + sz2]), p


def add_permissions(data, names):
    """在 <application> 前插入若干 <uses-permission android:name=...>。"""
    start, pool_size, strs, raws, flags = parse_pool(data)
    have = set()
    body_start = 8 + pool_size
    up = strs.index("uses-permission")
    perm_entries = []
    for p, t, hs, sz in iter_chunks(data, body_start, len(data)):
        if t != RES_XML_START_ELEMENT_TYPE or _u32(data, p + 20) != up:
            continue
        count = _u16(data, p + 0x1C)
        attr_start = _u16(data, p + 0x18)
        for i in range(count):
            a = p + 0x10 + attr_start + i * ATTR_SIZE
            if strs[_u32(data, a + 4)] == "name" and data[a + 15] == 0x03:
                perm_entries.append(strs[_u32(data, a + 16)])
    have.update(perm_entries)

    todo = [n for n in names if n not in have]
    if not todo:
        return data

    merged = list(strs) + todo
    pool, strs2 = encode_pool(strs, raws, flags, todo)

    # <application> 的起始位置（原文件坐标）
    app_idx = strs.index("application")
    insert_at = None
    for p, t, hs, sz in iter_chunks(data, body_start, len(data)):
        if t == RES_XML_START_ELEMENT_TYPE and _u32(data, p + 20) == app_idx:
            insert_at = p
            break
    if insert_at is None:
        raise SystemExit("找不到 <application>")

    blocks = []
    for n in todo:
        blk, _ = clone_permission(data, strs, pool_size, strs2.index(n))
        blocks.append(blk)
    ins = b"".join(blocks)

    out = bytearray()
    out += data[:8]
    out += pool
    out += data[8 + pool_size:insert_at]
    out += ins
    out += data[insert_at:]
    struct.pack_into("<I", out, 4, len(out))
    return bytes(out)


def main():
    if len(sys.argv) < 2:
        print(__doc__)
        return 1
    path = sys.argv[1]
    with open(path, "rb") as f:
        data = f.read()
    if len(sys.argv) > 2:
        data = add_permissions(data, sys.argv[2:])
        with open(path, "wb") as f:
            f.write(data)
        print("已写入 %s（%d 字节）" % (path, len(data)))
    print(dump_tree(data))
    return 0


if __name__ == "__main__":
    sys.exit(main())
