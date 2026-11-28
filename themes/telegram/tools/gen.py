#!/usr/bin/env python3
"""Generates the Sehfan theme for Telegram Desktop.

Telegram themes have several hundred color keys, so rather than hand-picking
each one this starts from Telegram's built-in night theme and remaps every
color onto the Sehfan palette: greys by lightness, accent blue to rose, other
hues to their Sehfan counterpart. A short list of overrides fixes the places
where that mapping reads badly (text on rose fills, chat bubbles, selection).

    tools/gen.py NIGHT_COLORS COLORS_PALETTE

NIGHT_COLORS is colors.tdesktop-theme from inside
Telegram/Resources/night.tdesktop-theme in the tdesktop repo; COLORS_PALETTE is
ui/colors.palette from desktop-app/lib_ui. Writes sehfan.tdesktop-theme next to
this directory.
"""
import colorsys, re, struct, sys, zipfile, zlib
from pathlib import Path

BG, BG_ALT, HIGHLIGHT, DIM, COMMENT, FG = "#0f0f0f", "#191919", "#262626", "#4c4c4c", "#767676", "#d9d2ce"
ROSE, ORANGE, YELLOW, GREEN, CYAN, BLUE, MAGENTA = "#ac8a8c", "#c6a679", "#aca98a", "#8aac8b", "#8aabac", "#8f8aac", "#ac8aac"

# night-theme lightness -> Sehfan grey level
RAMP = [(0, 0x00), (12, 0x0a), (21, 0x0f), (34, 0x0f), (46, 0x19), (62, 0x26), (100, 0x4c),
        (130, 0x76), (150, 0x80), (190, 0xb0), (215, 0xc5), (240, 0xd9), (255, 0xd9)]

OVERRIDES = {
    # selected chat in the list: a grey row, not a rose fill
    "dialogsBgActive": HIGHLIGHT, "dialogsRippleBgActive": "#303030",
    # chat bubbles
    "msgInBg": BG_ALT, "msgOutBg": HIGHLIGHT,
    "msgInBgSelected": "#3a3a3a", "msgOutBgSelected": "#444444",
    "msgInShadow": "#00000000", "msgOutShadow": "#00000000",
    "msgInShadowSelected": "#00000000", "msgOutShadowSelected": "#00000000",
    "msgSelectOverlay": "#ac8a8c33",
    # rose fills carry dark text
    "windowBgActive": ROSE, "windowFgActive": BG,
    "activeButtonBg": ROSE, "activeButtonBgOver": "#b79799", "activeButtonBgRipple": "#c2a5a7",
    "activeButtonFg": BG, "activeButtonFgOver": BG,
    "activeButtonSecondaryFg": HIGHLIGHT, "activeButtonSecondaryFgOver": HIGHLIGHT,
    "dialogsUnreadBg": ROSE, "dialogsUnreadBgOver": ROSE,
    "dialogsUnreadBgMuted": COMMENT, "dialogsUnreadBgMutedOver": COMMENT,
    "dialogsUnreadFg": BG, "dialogsUnreadFgOver": BG,
    "dialogsUnreadBgActive": ROSE, "dialogsUnreadBgMutedActive": COMMENT, "dialogsUnreadFgActive": BG,
    "menuBgOver": BG_ALT, "menuBgRipple": HIGHLIGHT,
    "msgFile1BgSelected": BLUE,
    "sideBarBadgeBg": ROSE, "sideBarBadgeBgMuted": COMMENT, "sideBarBadgeFg": BG,
    "trayCounterFg": BG,
    "profileVerifiedCheckFg": BG, "overviewCheckFgActive": BG,
    "historyPeerUserpicFg": BG,
    "historyFileInIconFg": BG, "historyFileInIconFgSelected": BG,
    "historyFileOutIconFg": BG, "historyFileOutIconFgSelected": BG,
    "titleButtonCloseFgOver": BG, "titleButtonCloseFgActiveOver": BG,
    # text selection and links
    "msgInBgSelected2": "#3a3a3a",
    "historyLinkInFg": CYAN, "historyLinkOutFg": CYAN,
    "historyLinkInFgSelected": CYAN, "historyLinkOutFgSelected": CYAN,
    "windowActiveTextFg": ROSE,
}
# keys that keep their real hue instead of treating blue as the accent
TRUE_HUE = re.compile(r"historyPeer\d|statistics|settingsIconBg|msgFile\d|premium|credits|groupCall|botKb|stickerPanPremium|mapPoint")


def parse(h):
    h = h.lstrip("#")
    if len(h) in (3, 4):
        h = "".join(c * 2 for c in h)
    r, g, b = (int(h[i:i + 2], 16) for i in (0, 2, 4))
    return r, g, b, h[6:8]


def luma(r, g, b):
    return 0.299 * r + 0.587 * g + 0.114 * b


def grey(y):
    for (y0, g0), (y1, g1) in zip(RAMP, RAMP[1:]):
        if y <= y1:
            v = g0 + (g1 - g0) * (y - y0) / (y1 - y0)
            break
    if v >= 0x90:  # light greys take the warm tint of the foreground
        return v, v * 0.968, v * 0.949
    return v, v, v


def hue_color(deg, accent):
    if deg >= 345 or deg < 20: return ROSE
    if deg < 45: return ORANGE
    if deg < 70: return YELLOW
    if deg < 165: return GREEN
    if deg < 195: return CYAN
    if deg < 255: return ROSE if accent else BLUE
    return MAGENTA


def remap(value, key):
    r, g, b, a = parse(value)
    if max(r, g, b) - min(r, g, b) < 45:
        out = grey(luma(r, g, b))
    else:
        deg = colorsys.rgb_to_hls(r / 255, g / 255, b / 255)[0] * 360
        br, bg_, bb, _ = parse(hue_color(deg, not TRUE_HUE.search(key)))
        f = min(max(luma(r, g, b) / 135, 0.45), 1.0)
        out = (br * f, bg_ * f, bb * f)
    return "#%02x%02x%02x" % tuple(min(255, round(c)) for c in out) + a


def png_1x1(hexcolor):
    r, g, b, _ = parse(hexcolor)
    def chunk(tag, data):
        return struct.pack(">I", len(data)) + tag + data + struct.pack(">I", zlib.crc32(tag + data))
    return (b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", struct.pack(">IIBBBBB", 1, 1, 8, 2, 0, 0, 0))
            + chunk(b"IDAT", zlib.compress(bytes([0, r, g, b]))) + chunk(b"IEND", b""))


def main(night_path, palette_path):
    night = dict(re.findall(r"^(\w+):\s*([^;]+?)\s*;", Path(night_path).read_text(), flags=re.M))
    palette = re.findall(r"^(\w+):\s*([^;|]+?)\s*(?:\|\s*(\w+))?;", Path(palette_path).read_text(), flags=re.M)
    known = {k for k, _, _ in palette}
    lines = []
    for key, default, fallback in palette:
        if key in OVERRIDES:
            value = OVERRIDES[key]
        elif key in night:
            value = night[key]
            if value == "windowFgActive":
                value = FG  # windowFgActive is dark here (it sits on rose); these sit on grey
            elif value.startswith("#"):
                value = remap(value, key)
        elif fallback or not default.startswith("#"):
            continue  # Telegram resolves these from keys the theme does set
        else:
            # newer keys the night theme predates: recolor hues and dark greys,
            # leave light greys at Telegram's default
            r, g, b, _ = parse(default)
            if max(r, g, b) - min(r, g, b) < 45 and luma(r, g, b) > 80:
                continue
            value = remap(default, key)
        if not value.startswith("#") and value not in known:
            continue
        lines.append(f"{key}: {value};")
    out = Path(__file__).resolve().parent.parent
    text = "// Sehfan for Telegram Desktop. Generated by tools/gen.py.\n" + "\n".join(lines) + "\n"
    (out / "colors.tdesktop-theme").write_text(text)
    with zipfile.ZipFile(out / "sehfan.tdesktop-theme", "w", zipfile.ZIP_DEFLATED) as z:
        z.writestr("colors.tdesktop-theme", text)
        z.writestr("tiled.png", png_1x1(BG))
    print(f"{len(lines)} keys")


if __name__ == "__main__":
    main(*sys.argv[1:3])
