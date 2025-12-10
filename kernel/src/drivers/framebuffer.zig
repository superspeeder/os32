const mb = @import("../boot/multiboot.zig");

var framebuffer: mb.FramebufferInfo = undefined;

pub fn init(mbi: mb.MultibootInfo) void {
    framebuffer = mbi.framebuffer;
}

pub fn put_pixel(x: u32, y: u32, color: u32) void {
    framebuffer.buffer[x * (framebuffer.bpp / 32) + y * (framebuffer.pitch / 4)] = color;
}
