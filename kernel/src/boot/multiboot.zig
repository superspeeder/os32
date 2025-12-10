const MultibootTagHeader = extern struct {
    type_: u16,
    flags: u16,
    size: u32,
};

pub const FramebufferInfo = extern struct {
    buffer: [*]u32,
    pad: u32,
    pitch: u32,
    width: u32,
    height: u32,
    bpp: u8,
};

const MBFBR = extern struct {
    head: MultibootTagHeader,
    fb: FramebufferInfo,
};

pub const MultibootInfo = struct {
    framebuffer: FramebufferInfo,
};

pub fn loadMBI(magic: u32, addr: u32) MultibootInfo {
    if (magic != 0x36d76289) {
        @panic("Magic does not match\n");
    }

    if (addr & 7 != 0) {
        @panic("Unaligned mbi\n");
    }

    var tag: *MultibootTagHeader = @ptrFromInt(addr + 8);
    var mbi: MultibootInfo = undefined;

    while (tag.type_ != 0) {
        if (tag.type_ == 8) {
            // write_serial_string("fb tag\n");
            const mbfbr: MBFBR = @as(*MBFBR, @ptrCast(tag)).*;
            mbi.framebuffer = mbfbr.fb;
        }

        tag = @ptrCast(@alignCast(@as([*]u8, @ptrCast(tag)) + ((tag.size + 7) & ~@as(u32, 7))));
    }

    return mbi;
}
