void asm_lidtl(const void* idtr) {
    asm volatile ("lidtl (%0)" :: "r" (idtr));
}