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
    assert(dsp_fir::fir_diagnostic(0) == "ok");
    assert(dsp_fir::fir_diagnostic(1) == "empty_fir_taps");
    assert(dsp_fir::fir_diagnostic(2) == "empty_input_block");
    assert(dsp_fir::fir_diagnostic(99) == "unknown_error");
    let cov_e2 = dsp_fir::filter_block(empty[..], taps[..]);
    assert(!cov_e2.ok && cov_e2.rc == 2);
    print("E2E OK");
}
