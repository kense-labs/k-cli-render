import std;
import cli_render from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let fgs: i64[5] = [0, 29, 31, 37, 38];
    for fi in 0..5 {
        for bold_i in 0..2 {
            for tty_i in 0..2 {
                for nc_i in 0..2 {
                    let fg = fgs[fi];
                    let bold = bold_i == 1;
                    let tty = tty_i == 1;
                    let nc = nc_i == 1;
                    var opt = cli_render::RenderOpt { fg: fg, bold: bold, tty: tty, no_color: nc };
                    let exp = fg == 0 || (fg >= 30 && fg <= 37);
                    let want_styled = exp && tty && !nc && (fg > 0 || bold);
                    let r = cli_render::style_text(opt, "hi");
                    let post = if exp {
                        r.rc == 0 && r.styled == want_styled && (if want_styled { r.text.len > 2 } else { r.text[..] == "hi" })
                    } else {
                        r.rc == 1 && !r.styled
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
