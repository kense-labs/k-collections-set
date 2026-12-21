import std;
import collections_set from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    let keys = "abc";
    for i in 27 {
        var s = collections_set::Set { .. };
        let a = i / 9; let b = i / 3 % 3; let c = i % 3;
        collections_set::add(s, keys[a..a + 1]);
        collections_set::add(s, keys[b..b + 1]);
        let ok = collections_set::add(s, keys[c..c + 1]);
        let want = c != a && c != b;
        let expected_sz = 1 + (if a != b { 1 } else { 0 }) + (if want { 1 } else { 0 });
        let base_ok = !collections_set::erase(s, "z") && collections_set::size(s) == expected_sz && !collections_set::is_empty(s) && collections_set::has(s, keys[c..c + 1]);
        let tog_off = !collections_set::toggle(s, keys[c..c + 1]) && !collections_set::has(s, keys[c..c + 1]);
        let tog_on = collections_set::toggle(s, keys[c..c + 1]) && collections_set::has(s, keys[c..c + 1]);
        collections_set::clear(s);
        let cleared = collections_set::is_empty(s) && collections_set::size(s) == 0;
        law(i, want, ok, base_ok && tog_off && tog_on && cleared);
    }
}
