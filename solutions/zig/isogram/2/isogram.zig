const std = @import("std");

// This version is better as don't allocate memory,
// as well, remove the problem with the fake try catch
// required to validate we don't have OOMs.
pub fn isIsogram(str: []const u8) bool {
    var seen: [26]bool = .{false} ** 26;

    for (str) |char| {
        switch (char) {
            ' ', '-' => continue,
            'a'...'z', 'A'...'Z' => {
                const lower = std.ascii.toLower(char);
                const index = lower - 'a';
        
                if (seen[index]) return false;
                seen[index] = true;
            },
            else => return false
        }
    }

    return true;
}
