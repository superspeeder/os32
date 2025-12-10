const std = @import("std");

pub fn build(b: *std.Build) void {
    const Target = std.Target.x86;
    const target = b.resolveTargetQuery(.{
        .abi = .none,
        .cpu_arch = .x86,
        .ofmt = .elf,
        .os_tag = .freestanding,
        .cpu_features_add = Target.featureSet(&.{.soft_float}),
        .cpu_features_sub = Target.featureSet(&.{ .sse, .sse2, .avx, .avx2, .mmx }),
    });
    const optimize = b.standardOptimizeOption(.{});
    const exe = b.addExecutable(.{
        .name = "kernel",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/main.zig"),
            .target = target,
            .optimize = optimize,
        }),
    });
    exe.root_module.addCSourceFile(.{ .file = b.path("src/c/port.c") });
    exe.root_module.addCSourceFile(.{ .file = b.path("src/c/interrupts.c") });
    exe.setLinkerScript(b.path("linker.ld"));
    exe.addObjectFile(b.path("src/asm/header.o"));
    exe.addObjectFile(b.path("src/asm/entry.o"));
    exe.addObjectFile(b.path("src/asm/interrupts.o"));

    b.installArtifact(exe);
}
