namespace cli_render;

import std;
import .internal.cli_render_core;

struct RenderOpt {
    fg:       i64  = 0,
    bold:     bool = false,
    tty:      bool = true,
    no_color: bool = false,
}

struct StyleResult {
    ok:     bool      = false,
    rc:     i64       = 0,
    styled: bool      = false,
    text:   u8[..127] = "",
}

inline fn render_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_ansi_color"; }
    if rc == 2 { return "text_too_long"; }
    return "unknown_error";
}

inline fn style_text(opt: RenderOpt&, msg: const u8[:]) -> StyleResult {
    if !cli_render_core::valid_fg(opt.fg) {
        return StyleResult { ok: false, rc: 1, styled: false, .. };
    }
    if msg.len > 96 {
        return StyleResult { ok: false, rc: 2, styled: false, .. };
    }
    var res = StyleResult { ok: true, rc: 0, styled: false, .. };
    if !opt.tty || opt.no_color {
        res.text = msg;
        return res;
    }
    if opt.fg == 0 && !opt.bold {
        res.text = msg;
        return res;
    }
    var buf: u8[>..] = [];
    buf.push(27);
    buf.push(91);
    if opt.bold {
        buf.push(49);
        if opt.fg > 0 { buf.push(59); }
    }
    if opt.fg > 0 {
        cli_render_core::append_uint(buf, opt.fg);
    }
    buf.push(109);
    buf.append(msg);
    buf.push(27);
    buf.append("[0m");
    res.styled = true;
    res.text = buf[..];
    return res;
}
