	.PUSHSECTION .text.boot
_START:
__ZERO_ADDR:
	.GLOBAL _START
	.OPTION push
	.OPTION norvc
	j RESET
	.OPTION pop

	.P2ALIGN 2, 0
RESET:
	csrw mstatus, x0

	.OPTION push
	.OPTION norelax
	la gp, __global_pointer$
	.OPTION pop
	la sp, __stack_top

COPY_DATA:
	la x14, __data_lma
	la x13, __data_vma
	la x12, __data_end
	bgeu x13, x12, CLEAR_BSS
1:
	lw x11, 0(x14)
	sw x11, 0(x13)
	addi x14, x14, 4
	addi x13, x13, 4
	bltu x13, x12, 1b
	fence.i

CLEAR_BSS:
	la x14, __bss_start
	la x13, __bss_end
	bgeu x14, x13, QINGKE_SETUP
1:
	sw x0, 0(x14)
	addi x14, x14, 4
	bltu x14, x13, 1b

QINGKE_SETUP:
	la x14, 0x1f
	csrw 0xBC0, x14

	ori x14, x0, 0x3
	csrw 0x804, x14

	la x14, IRQ_VECTOR
	ori x14, x14, 0x3
	csrw mtvec, x14

	li x14, (MSTATUS_MPP_MACHINE | MSTATUS_MPIE | MSTATUS_MIE)
	csrw mstatus, x14

	la x14, FORTH
	csrw mepc, x14
	mret
	.POPSECTION
