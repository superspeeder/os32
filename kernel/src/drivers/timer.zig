const interrupts = @import("../cpu/interrupts.zig");
const ports = @import("../cpu/ports.zig");

const std = @import("std");

var tick: u32 = 0;

pub fn init(freq: u32) void {
    interrupts.register_interrupt_handler(interrupts.IRQ0, &timer_callback);

    const divisor = 1193180 / freq;
    const low: u8 = @intCast(divisor & 0xff);
    const high: u8 = @intCast((divisor >> 8) & 0xff);
    ports.byte_out(0x43, 0x36);
    ports.byte_out(0x40, low);
    ports.byte_out(0x40, high);
}

fn timer_callback(r: interrupts.Registers) callconv(.c) void {
    _ = r;
    tick += 1;
    std.log.debug("Tick: {d}", .{tick});
}

pub fn get_ticks() u32 {
    return tick;
}
