namespace collections_set;

import std;
import dictionary;

struct Set { items: dictionary<u8[..127], bool> = dictionary<u8[..127], bool> { .. } }
fn add(s: Set&, key: const u8[:]) -> bool { if key.len > 127 { return false; } let k: u8[..127] = key; return insert(s.items, k, true); }
inline fn has(s: Set&, key: const u8[:]) -> bool { if key.len > 127 { return false; } let k: u8[..127] = key; return contains(s.items, k); }
inline fn erase(s: Set&, key: const u8[:]) -> bool { if key.len > 127 { return false; } let k: u8[..127] = key; return remove(s.items, k); }
inline fn size(s: Set&) -> i64 { return s.items.count; }
