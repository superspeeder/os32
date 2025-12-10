pub const serial = @import("drivers/serial.zig");
pub const timer = @import("drivers/timer.zig");
pub const framebuffer = @import("drivers/framebuffer.zig");

const mb = @import("boot/multiboot.zig");

// Serial must be initialized separately (since we use serial to log startup).

pub fn init(mbi: mb.MultibootInfo) void {
    timer.init(50);
    framebuffer.init(mbi);
}
