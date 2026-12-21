import std;
import collections_set from "..";

fn main() {
    var s = collections_set::Set { .. };
    assert(collections_set::is_empty(s) && collections_set::size(s) == 0);
    assert(collections_set::add(s, "a") && !collections_set::add(s, "a") && collections_set::add(s, "b"));
    assert(!collections_set::is_empty(s));
    assert(!collections_set::erase(s, "c") && collections_set::size(s) == 2 && collections_set::has(s, "a"));
    assert(collections_set::erase(s, "b") && !collections_set::has(s, "b"));
    assert(collections_set::toggle(s, "b") && collections_set::has(s, "b"));
    assert(!collections_set::toggle(s, "b") && !collections_set::has(s, "b"));
    collections_set::clear(s);
    assert(collections_set::is_empty(s) && collections_set::size(s) == 0 && !collections_set::has(s, "a"));
    print("E2E OK");
}
