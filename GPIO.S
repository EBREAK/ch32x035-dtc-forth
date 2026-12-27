	DEFW GPIOA_BASE, "GPIOA-BASE"
	DOCONSTU32
	.4BYTE GPIOA_BASE
	ENDW GPIOA_BASE

	DEFW GPIOB_BASE, "GPIOB-BASE"
	DOCONSTU32
	.4BYTE GPIOB_BASE
	ENDW GPIOB_BASE

	DEFW GPIOC_BASE, "GPIOC-BASE"
	DOCONSTU32
	.4BYTE GPIOC_BASE
	ENDW GPIOC_BASE

	DEFW GPIO_MODE_PPOUT, "GPIO-MODE-PPOUT"
	DOCONSTU16
	.2BYTE GPIO_MODE_PPOUT
	ENDW GPIO_MODE_PPOUT

	DEFW GPIO_MODE_MUPPOUT, "GPIO-MODE-MUPPOUT"
	DOCONSTU16
	.2BYTE GPIO_MODE_MUPPOUT
	ENDW GPIO_MODE_MUPPOUT

	DEFW GPIO_MODE_AIN, "GPIO-MODE-AIN"
	DOCONSTU16
	.2BYTE GPIO_MODE_AIN
	ENDW GPIO_MODE_AIN

	DEFW GPIO_MODE_FLOATIN, "GPIO-MODE-FLOATIN"
	DOCONSTU16
	.2BYTE GPIO_MODE_FLOATIN
	ENDW GPIO_MODE_FLOATIN

	DEFW GPIO_MODE_PUDIN, "GPIO-MODE-PUDIN"
	DOCONSTU16
	.2BYTE GPIO_MODE_PUDIN
	ENDW GPIO_MODE_PUDIN

	/* PA0: $0 */
	/* PA1: $1 */
	/* PA2: $2 */
	/* .... */

	/* PB0: $20 */
	/* PB1: $21 */
	/* PB2: $22 */
	/* .... */

	/* PC0: $40 */
	/* PC1: $41 */
	/* PC2: $42 */
	/* .... */

	DEFW GPIO_MODE_STORE, "GPIO-MODE!"
	mv x14, x15
	lw x13, 0(x8)
	lw x15, 4(x8)
	addi x8, x8, 8
	li x12, 0x60
	bgeu x14, x12, 2f
	andi x12, x14, 0x1F
	li x11, 24
	bgeu x12, x11, 2f
	li x12, GPIO_MODE_MASK
	bgtu x13, x12, 2f
	srli x12, x14, 5
	slli x12, x12, 10
	li x11, GPIOA_BASE
	add x12, x12, x11
	andi x11, x14, 0x1F
	srli x11, x11, 3
	li x10, 0x2
	bltu x11, x10, 1f
	addi x11, x11, 5
1:
	slli x11, x11, 2
	add x12, x12, x11
	andi x11, x14, 0x7
	slli x11, x11, 2
	li x10, 0xF
	sll x11, x10, x11
	xori x11, x11, -1
	lw x10, 0(x12)
	and x10, x10, x11
	andi x11, x14, 0x7
	slli x11, x11, 2
	sll x13, x13, x11
	or x10, x10, x13
	sw x10, 0(x12)
2:
	NEXT
	ENDW GPIO_MODE_STORE

	DEFW GPIO_OUT_FETCH, "GPIO-OUT@"
	mv x14, x15
	li x15, 0
	li x13, 0x60
	bgeu x14, x13, 2f
	andi x13, x14, 0x1F
	li x12, 24
	bgeu x13, x12, 2f
	srli x13, x14, 5
	slli x13, x13, 10
	li x12, (GPIOA_BASE + R32_GPIO_OUTDR)
	add x12, x12, x13
	andi x14, x14, 0x1F
	li x11, 1
	sll x11, x11, x14
	lw x10, 0(x12)
	and x15, x10, x11
	sltu x15, x0, x15
	sub x15, x0, x15
2:
	NEXT
	ENDW GPIO_OUT_FETCH

	DEFW GPIO_OUT_STORE, "GPIO-OUT!"
	mv x14, x15
	lw x13, 0(x8)
	lw x15, 4(x8)
	addi x8, x8, 8
	li x12, 0x60
	bgeu x14, x12, 3f
	andi x12, x14, 0x1F
	li x11, 24
	bgeu x12, x11, 3f
	srli x12, x14, 5
	slli x12, x12, 10
	li x11, (GPIOA_BASE + R32_GPIO_BSHR)
	add x12, x12, x11
	andi x11, x14, 0x1F
	slti x11, x11, 0x10
	bnez x11, 1f
	addi x12, x12, (R32_GPIO_BSXR - R32_GPIO_BSHR)
	addi x14, x14, -16
1:
	bnez x13, 2f
	addi x14, x14, 16
2:
	li x11, 1
	andi x14, x14, 0x1F
	sll x11, x11, x14
	sw x11, 0(x12)
3:
	NEXT
	ENDW GPIO_OUT_STORE

	DEFW GPIO_IN_FETCH, "GPIO-IN@"
	mv x14, x15
	li x15, 0
	li x13, 0x60
	bgeu x14, x13, 2f
	andi x13, x14, 0x1F
	li x12, 0x18
	bgeu x13, x12, 2f
	srli x13, x14, 5
	slli x13, x13, 10
	li x12, (GPIOA_BASE + R32_GPIO_INDR)
	add x12, x12, x13
	andi x14, x14, 0x1F
	li x11, 1
	sll x11, x11, x14
	lw x10, 0(x12)
	and x15, x10, x11
	beqz x15, 2f
	li x15, -1
2:
	NEXT
	ENDW GPIO_IN_FETCH
