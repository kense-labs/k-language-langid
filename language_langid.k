namespace language_langid;

import std;
import .internal.language_langid_core;

struct LangResult {
    ok:        bool = false,
    rc:        i64  = 0,
    lang_code: i64  = 0, // 0=unknown, 1=en, 2=zh, 3=mixed
    latin_cnt: i64  = 0,
    cjk_cnt:   i64  = 0,
    other_cnt: i64  = 0,
}

inline fn langid_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "empty input or invalid min_alpha threshold";
}

inline fn detect_language(text: const u8[:], min_alpha: i64) -> LangResult {
    if text.len == 0 || min_alpha < 1 {
        return LangResult { ok: false, rc: 1, .. };
    }
    var lat: i64 = 0;
    var cjk: i64 = 0;
    var oth: i64 = 0;
    var i:   i64 = 0;
    while i < text.len {
        let b = text[i];
        if b < 128 {
            if language_langid_core::is_ascii_alpha(b) { lat += 1; } else { oth += 1; }
            i += 1;
        } else if language_langid_core::is_cjk_lead(b) && i + 2 < text.len {
            cjk += 1;
            i += 3;
        } else {
            oth += 1;
            i += 1;
        }
    }
    var code: i64 = 0;
    if lat + cjk >= min_alpha {
        if lat > 0 && cjk > 0 { code = 3; }
        else if cjk > 0 { code = 2; }
        else { code = 1; }
    }
    return LangResult { ok: true, rc: 0, lang_code: code, latin_cnt: lat, cjk_cnt: cjk, other_cnt: oth };
}
