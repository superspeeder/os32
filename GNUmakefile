
os.iso: kernel
	mkdir -p isodir/boot/grub
	cp kernel/zig-out/bin/kernel isodir/boot/kernel
	cp grub.cfg isodir/boot/grub/grub.cfg
	grub-mkrescue isodir -o os.iso

	rm -r isodir

.PHONY: kernel
kernel:
	$(MAKE) -C kernel all

.PHONY: run
run: os.iso
	qemu-system-i386 -serial stdio -cdrom os.iso

.PHONY: run-kernel
run-kernel: kernel
	qemu-system-i386 -m 1G -serial stdio -kernel kernel/zig-out/bin/kernel