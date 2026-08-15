/// Writes a reversed copy of `s` to `buffer`.
pub fn reverse(buffer: []u8, s: []const u8) []u8 {
    for (s, 0..) |_, index| {
        buffer[index] = s[s.len - 1 - index];
    }

    return buffer[0..s.len];
}
