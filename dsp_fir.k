namespace dsp_fir;

import std;
import .internal.dsp_fir_core;

struct FirResult {
    ok:        bool = false,
    rc:        i64  = 0,
    first_out: i64  = 0,
    last_out:  i64  = 0,
    out_sum:   i64  = 0,
}

inline fn fir_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_fir_taps"; }
    if rc == 2 { return "empty_input_block"; }
    return "unknown_error";
}

inline fn filter_block(x: const i64[:], taps: const i64[:]) -> FirResult {
    if taps.len == 0 || taps.len > 64 {
        return FirResult { ok: false, rc: 1, .. };
    }
    if x.len == 0 {
        return FirResult { ok: false, rc: 2, .. };
    }
    var sum:   i64 = 0;
    var first: i64 = 0;
    var last:  i64 = 0;
    for n in 0..x.len {
        let y = dsp_fir_core::fir_at(x, taps, n);
        if n == 0 { first = y; }
        last = y;
        sum += y;
    }
    return FirResult { ok: true, rc: 0, first_out: first, last_out: last, out_sum: sum };
}
