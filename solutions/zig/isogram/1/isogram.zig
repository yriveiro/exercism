const std = @import("std");

pub fn isIsogram(str: []const u8) bool {
    var debug: std.heap.DebugAllocator(.{}) = .init;
    defer _ = debug.deinit();
    const allocator = debug.allocator();

    var set = std.AutoHashMap(u8, void).init(allocator);
    defer set.deinit();

    for (str) |char| {
        switch (char) {
            ' ', '-' => continue,
            else => {
                const lower = std.ascii.toLower(char);
        
                if (set.contains(lower)) {
                    return false;
                }
        
                _ = set.put(lower, {}) catch {};
            },
        }
    }

    return true;
}
