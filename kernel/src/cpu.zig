pub const segments = @import("cpu/segments.zig");
pub const ports = @import("cpu/ports.zig");
pub const int = @import("cpu/interrupts.zig");
const mb = @import("boot/multiboot.zig");

pub fn init(_: mb.MultibootInfo, code_seg: u16, data_seg: u16) void {
    segments.code_seg = code_seg;
    segments.data_seg = data_seg;

    if (code_seg != 0x08 or data_seg != 0x10) {
        @panic("Unexpected segment selector values");
    }

    int.install();
}
