namespace cli_render_core;

import std;

inline fn valid_fg(fg: i64) -> bool {
    return fg == 0 || (fg >= 30 && fg <= 37);
}

inline fn append_uint(out: u8[>..]&, n: i64) {
    if n >= 10 {
        out.push((48 + n / 10) as u8);
    }
    out.push((48 + n % 10) as u8);
}
