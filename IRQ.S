	.PUSHSECTION .data.vector
	.P2ALIGN 2, 0
IRQ_VECTOR:
	.REPT IRQN_MAX
		.4BYTE ISR_UNHANDLE	
	.ENDR
	.POPSECTION

	.PUSHSECTION .data.ramfunc
	.P2ALIGN 2, 0
ISR_UNHANDLE:
	la x31, XT_REBOOT_ISP
	jr x31
	.POPSECTION

	DEFW IRQN_USART2, "IRQN-USART2"
	DOCONSTU16
	.2BYTE IRQN_USART2
	ENDW IRQN_USART2

	DEFW IRQ_VEC_FETCH, "IRQ-VEC@"
	mv x14, x15
	slli x14, x14, 2
	csrr x13, mtvec
	andi x13, x13, ~(0x3)
	add x13, x13, x14
	lw x15, 0(x13)
	NEXT
	ENDW IRQ_VEC_FETCH

	DEFW IRQ_VEC_STORE, "IRQ-VEC!"
	mv x14, x15
	lw x13, 0(x8)
	lw x15, 4(x8)
	addi x8, x8, 8
	li x12, IRQN_MAX
	bgeu x14, x12, 1f
	slli x14, x14, 2
	csrr x12, mtvec
	andi x12, x12, ~(0x3)
	add x12, x12, x14
	sw x13, 0(x12)
1:
	NEXT
	ENDW IRQ_VEC_STORE
