const std = @import("std");
const multiboot = @import("boot/multiboot.zig");
const log = @import("stdlib/log.zig");
const cpu = @import("cpu.zig");
const drivers = @import("drivers.zig");

pub export var stack: [16384]u8 align(16) linksection(".bss") = undefined;

fn hcf() noreturn {
    // asm volatile ("cli");
    while (true) {
        asm volatile ("hlt");
    }
}

// The assembly code for entry sets up a gdt, then passes the segment selectors to us for later use (i.e. setting up interrupts).
pub export fn kernel_main(magic: u32, addr: u32, code_seg: u16, data_seg: u16) callconv(.c) noreturn {
    drivers.serial.init();
    const mbi = multiboot.loadMBI(magic, addr);
    cpu.init(mbi, code_seg, data_seg);
    drivers.init(mbi);

    for (0..256) |i| {
        for (0..256) |j| {
            drivers.framebuffer.put_pixel(i, j, 0xff00ff);
        }
    }

    hcf();
}

pub const panic = std.debug.FullPanic(log.panicFn);
pub const std_options: std.Options = .{
    .logFn = log.logFn,
    // Segfaults aren't real (reality: kernel has priviledge level 0 so cannot segfault since we map 0-0xffffffff as code)
    .enable_segfault_handler = false,
};
