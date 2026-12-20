import std;
import language_langid from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for ma in 0..3 {
        for ti in 0..4 {
            let txt = if ti == 0 { "" } else if ti == 1 { "abc" } else if ti == 2 { "中文" } else { "a中" };
            let res = language_langid::detect_language(txt, ma);
            let expected = ti > 0 && ma >= 1;
            let post = if expected {
                res.rc == 0 && (ti != 1 || res.lang_code == 1) && (ti != 2 || res.lang_code == 2) && (ti != 3 || res.lang_code == 3)
            } else {
                res.rc == 1
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
