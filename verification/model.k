import std;
import dsp_fir from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let imp:   i64[3] = [1, 0, 0];
    let sil:   i64[3] = [0, 0, 0];
    let taps:  i64[2] = [3, 4];
    let empty: i64[0] = [];
    for xi in 0..2 {
        for ti in 0..2 {
            let res = if xi == 0 && ti == 0 {
                dsp_fir::filter_block(imp[..], empty[..])
            } else if xi == 0 && ti == 1 {
                dsp_fir::filter_block(imp[..], taps[..])
            } else if xi == 1 && ti == 0 {
                dsp_fir::filter_block(sil[..], empty[..])
            } else {
                dsp_fir::filter_block(sil[..], taps[..])
            };
            let exp = ti == 1;
            let post = if exp {
                res.rc == 0 && res.out_sum == (if xi == 0 { 7 } else { 0 })
            } else {
                res.rc > 0 && res.out_sum == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
