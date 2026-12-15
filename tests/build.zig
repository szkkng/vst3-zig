const std = @import("std");
const Translator = @import("translate_c").Translator;

pub fn build(b: *std.Build) void {
    const optimize = b.standardOptimizeOption(.{});

    const test_step = b.step("test", "Check the VST3 ABI for every supported target");
    for (targets) |query| {
        const target = b.resolveTargetQuery(query);
        const translator: Translator = .init(b, b.dependency("translate_c", .{}), .{
            .c_source_file = b.dependency("vst3_c_api", .{}).path("vst3_c_api.h"),
            .target = target,
            .optimize = optimize,
            .char_signedness = null,
        });
        const tests = b.addTest(.{
            .root_module = b.createModule(.{
                .root_source_file = b.path("src/root.zig"),
                .target = target,
                .optimize = optimize,
            }),
        });
        tests.root_module.addImport("vst3_zig", b.dependency("vst3_zig", .{}).module("vst3_zig"));
        tests.root_module.addImport("vst3_c_api", translator.mod);
        test_step.dependOn(&tests.step);
    }
}

const targets = [_]std.Target.Query{
    .{ .cpu_arch = .x86_64, .os_tag = .windows },
    .{ .cpu_arch = .x86, .os_tag = .windows },
    .{ .cpu_arch = .aarch64, .os_tag = .windows },
    .{ .cpu_arch = .x86_64, .os_tag = .macos },
    .{ .cpu_arch = .aarch64, .os_tag = .macos },
    .{ .cpu_arch = .x86_64, .os_tag = .linux },
    .{ .cpu_arch = .x86, .os_tag = .linux },
    .{ .cpu_arch = .aarch64, .os_tag = .linux },
};
