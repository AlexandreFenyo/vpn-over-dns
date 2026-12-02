#!/usr/bin/env python3
"""Draws the application icon (orange speedometer on a dark rounded square) and the menu bar template icon,
as PNG files, with no dependency (pure Python rasterizer with supersampling).

  python3 tools/make_icons.py assets      -> assets/app_icon_1024.png, assets/tray_icon.png (44 px), assets/tray_icon@1x.png (22 px)
"""
import math
import os
import struct
import sys
import zlib


def png(path, w, h, rgba):
    raw = b''.join(b'\x00' + bytes(rgba[y * w * 4:(y + 1) * w * 4]) for y in range(h))
    def chunk(t, d):
        return struct.pack('>I', len(d)) + t + d + struct.pack('>I', zlib.crc32(t + d) & 0xffffffff)
    with open(path, 'wb') as f:
        f.write(b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 6, 0, 0, 0))
                + chunk(b'IDAT', zlib.compress(raw, 9)) + chunk(b'IEND', b''))


def hexc(s, a=255):
    return (int(s[1:3], 16), int(s[3:5], 16), int(s[5:7], 16), a)


def angle_of(x, y, cx, cy):
    return math.degrees(math.atan2(x - cx, cy - y))  # from the vertical, clockwise


def in_arc(x, y, cx, cy, r, w, a0, a1):
    d = math.hypot(x - cx, y - cy)
    if abs(d - r) <= w / 2 and a0 <= angle_of(x, y, cx, cy) <= a1:
        return True
    for a in (a0, a1):  # round caps
        px, py = cx + r * math.sin(math.radians(a)), cy - r * math.cos(math.radians(a))
        if math.hypot(x - px, y - py) <= w / 2:
            return True
    return False


def in_tri(x, y, p):
    (x1, y1), (x2, y2), (x3, y3) = p
    d1 = (x - x2) * (y1 - y2) - (x1 - x2) * (y - y2)
    d2 = (x - x3) * (y2 - y3) - (x2 - x3) * (y - y3)
    d3 = (x - x1) * (y3 - y1) - (x3 - x1) * (y - y1)
    neg = d1 < 0 or d2 < 0 or d3 < 0
    pos = d1 > 0 or d2 > 0 or d3 > 0
    return not (neg and pos)


def needle(cx, cy, length, half, a):
    s, c = math.sin(math.radians(a)), math.cos(math.radians(a))
    tip = (cx + length * s, cy - length * c)
    return [(cx - half * c, cy - half * s), tip, (cx + half * c, cy + half * s)]


def in_rrect(x, y, x0, y0, x1, y1, r):
    if x < x0 or x > x1 or y < y0 or y > y1:
        return False
    qx = min(max(x, x0 + r), x1 - r)
    qy = min(max(y, y0 + r), y1 - r)
    return math.hypot(x - qx, y - qy) <= r


def render(size, sample, ss=3):
    out = bytearray(size * size * 4)
    for py in range(size):
        for px in range(size):
            acc = [0.0, 0.0, 0.0, 0.0]
            for sy in range(ss):
                for sx in range(ss):
                    c = sample((px + (sx + 0.5) / ss) / size * 1024, (py + (sy + 0.5) / ss) / size * 1024)
                    if c:
                        a = c[3] / 255
                        acc[0] += c[0] * a
                        acc[1] += c[1] * a
                        acc[2] += c[2] * a
                        acc[3] += a
            n = ss * ss
            a = acc[3] / n
            i = (py * size + px) * 4
            if a > 0:
                out[i:i + 4] = bytes([round(acc[0] / acc[3]), round(acc[1] / acc[3]), round(acc[2] / acc[3]), round(a * 255)])
    return out


CX, CY, R = 512, 560, 270
VALUE = 45  # needle angle


def app_sample(x, y):
    if not in_rrect(x, y, 100, 100, 924, 924, 185):
        return None
    if not in_rrect(x, y, 106, 106, 918, 918, 179):
        return hexc('#2A3346')
    if math.hypot(x - CX, y - CY) <= 46:
        return hexc('#FF8A3D') if math.hypot(x - CX, y - CY) <= 20 else hexc('#1B2230')
    if in_tri(x, y, needle(CX, CY, 250, 20, VALUE)):
        return hexc('#FF8A3D')
    if in_arc(x, y, CX, CY, R, 58, -125, VALUE):
        return hexc('#FF8A3D')
    if in_arc(x, y, CX, CY, R, 58, -125, 125):
        return hexc('#232B3B')
    for i in range(11):  # ticks
        a = -125 + 25 * i
        d = math.hypot(x - CX, y - CY)
        if 190 <= d <= 225 and abs(angle_of(x, y, CX, CY) - a) * math.pi / 180 * d <= 5:
            return hexc('#AEB8CC')
    # downstream bars, under the hub
    for k, h in enumerate((40, 70, 55, 95, 80)):
        bx = 392 + k * 50
        if bx <= x <= bx + 30 and 780 - h <= y <= 780:
            return hexc('#5AA9FF') if k < 4 else hexc('#FF8A3D')
    return hexc('#121722')


def tray_sample(x, y):
    # template image: black + alpha; macOS tints it for light and dark menu bars
    k = (0, 0, 0, 255)
    cx, cy = 512, 600
    if math.hypot(x - cx, y - cy) <= 95:
        return k
    if in_tri(x, y, needle(cx, cy, 380, 55, 45)):
        return k
    if in_arc(x, y, cx, cy, 420, 110, -125, 125):
        return k
    return None


if __name__ == '__main__':
    d = sys.argv[1] if len(sys.argv) > 1 else 'assets'
    os.makedirs(d, exist_ok=True)
    png(os.path.join(d, 'app_icon_1024.png'), 1024, 1024, render(1024, app_sample, ss=2))
    png(os.path.join(d, 'tray_icon.png'), 44, 44, render(44, tray_sample, ss=6))
    png(os.path.join(d, 'tray_icon@1x.png'), 22, 22, render(22, tray_sample, ss=8))
    print('icons written in', d)
