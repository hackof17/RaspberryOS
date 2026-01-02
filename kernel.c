#include "uart.h"

/* 内核主函数：由 _start.S 调用 */
void kernel_main(void)
{
    uart_init();

    uart_puts("Kernel started.\n");

    /* 验证 BSS 是否被清零 */
    static int bss_test;
    if (bss_test == 0) {
        uart_puts("BSS cleared OK.\n");
    } else {
        uart_puts("BSS clear FAILED!\n");
    }

    /* 内核暂时什么也不做，原地停机 */
    while (1) {
        asm volatile("wfe");
    }
}
