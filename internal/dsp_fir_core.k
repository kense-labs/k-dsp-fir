namespace dsp_fir_core;

import std;

inline fn fir_at(x: const i64[:], h: const i64[:], n: i64) -> i64 {
    var acc: i64 = 0;
    for k in 0..h.len {
        let xi = n - k;
        if xi >= 0 && xi < x.len {
            acc += h[k] * x[xi];
        }
    }
    return acc;
}
