import std;
import dsp_fir from "..";

fn main() {
    let imp:  i64[4] = [1, 0, 0, 0];
    let taps: i64[3] = [2, 3, 5];
    let r = dsp_fir::filter_block(imp[..], taps[..]);
    assert(r.ok && r.first_out == 2 && r.last_out == 0 && r.out_sum == 10);

    let empty: i64[0] = [];
    let e = dsp_fir::filter_block(imp[..], empty[..]);
    assert(!e.ok && e.rc == 1);
    assert(dsp_fir::fir_diagnostic(e.rc) == "empty_fir_taps");
    print("E2E OK");
}
