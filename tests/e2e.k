import std;
import cli_render from "..";

fn main() {
    var opt = cli_render::RenderOpt { fg: 32, bold: true, tty: true, no_color: false };
    let r = cli_render::style_text(opt, "pass");
    assert(r.ok && r.styled && r.text.len == 15);

    var pipe_opt = cli_render::RenderOpt { fg: 32, bold: true, tty: false, no_color: false };
    let p = cli_render::style_text(pipe_opt, "pass");
    assert(p.ok && !p.styled && p.text[..] == "pass");

    var bad = cli_render::RenderOpt { fg: 99, bold: false, tty: true, no_color: false };
    let e = cli_render::style_text(bad, "x");
    assert(!e.ok && e.rc == 1);
    assert(cli_render::render_diagnostic(e.rc) == "invalid_ansi_color");
    assert(cli_render::render_diagnostic(2) == "text_too_long");
    assert(cli_render::render_diagnostic(99) == "unknown_error");
    var long_msg: u8[>..] = [];
    for _ in 0..100 { long_msg.push(97); }
    let e2 = cli_render::style_text(opt, long_msg[..]);
    assert(!e2.ok && e2.rc == 2);
    var plain = cli_render::RenderOpt { fg: 0, bold: false, tty: true, no_color: false };
    let rp = cli_render::style_text(plain, "hi");
    assert(rp.ok && !rp.styled && rp.text[..] == "hi");
    print("E2E OK");
}
