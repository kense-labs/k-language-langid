namespace language_langid_core;

import std;

fn is_ascii_alpha(b: u8) -> bool {
    return (b >= 65 && b <= 90) || (b >= 97 && b <= 122);
}

fn is_cjk_lead(b: u8) -> bool {
    return b >= 228 && b <= 233;
}
