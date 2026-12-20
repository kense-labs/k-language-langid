import std;
import language_langid from "..";

fn main() {
    let en = language_langid::detect_language("hello world", 1);
    let zh = language_langid::detect_language("你好世界", 1);
    let mx = language_langid::detect_language("hello 世界", 1);
    assert(en.ok && en.lang_code == 1 && zh.ok && zh.lang_code == 2 && mx.ok && mx.lang_code == 3);

    let bad = language_langid::detect_language("", 1);
    assert(!bad.ok && bad.rc == 1);
    assert(language_langid::langid_diagnostic(bad.rc) == "empty input or invalid min_alpha threshold");
    print("E2E OK");
}
