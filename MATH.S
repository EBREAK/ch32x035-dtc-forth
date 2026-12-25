	DEFW 1PLUS, "1+"
	addi x15, x15, 1
	NEXT
	ENDW 1PLUS

	DEFW 2PLUS, "2+"
	addi x15, x15, 2
	NEXT
	ENDW 2PLUS

	DEFW 4PLUS, "4+"
	addi x15, x15, 4
	NEXT
	ENDW 4PLUS

	DEFW 1MINUS, "1-"
	addi x15, x15, -1
	NEXT
	ENDW 1MINUS

	DEFW 2MINUS, "2-"
	addi x15, x15, -2
	NEXT
	ENDW 2MINUS

	DEFW 4MINUS, "4-"
	addi x15, x15, -4
	NEXT
	ENDW 4MINUS

	DEFW 2MULTI, "2*"
	slli x15, x15, 1
	NEXT
	ENDW 2MULTI

	DEFW 4MULTI, "4*"
	slli x15, x15, 2
	NEXT
	ENDW 4MULTI

	DEFW 2UDIVID, "2U/"
	srli x15, x15, 1
	NEXT
	ENDW 2UDIVID

	DEFW 4UDIVID, "4U/"
	srli x15, x15, 2
	NEXT
	ENDW 4UDIVID

	DEFW 2DIVID, "2/"
	srai x15, x15, 1
	NEXT
	ENDW 2DIVID

	DEFW 4DIVID, "4/"
	srai x15, x15, 2
	NEXT
	ENDW 4DIVID

	DEFW INVERT, "INVERT"
	xori x15, x15, -1
	NEXT
	ENDW INVERT

	DEFW NEGATE, "NEGATE"
	sub x15, x0, x15
	NEXT
	ENDW NEGATE

	DEFW ABS, "ABS"
	srai x14, x15, 31
	xor x15, x15, x14
	sub x15, x15, x14
	NEXT
	ENDW ABS

	DEFW PLUS, "+"
	PPOP x14
	add x15, x14, x15
	NEXT
	ENDW PLUS

	DEFW MULTI, "*"
	PPOP x14
	mul x15, x14, x15
	NEXT
	ENDW MULTI

	DEFW MINUS, "-"
	PPOP x14
	sub x15, x14, x15
	NEXT
	ENDW MINUS

	DEFW UDIVID, "U/"
	PPOP x14
	divu x15, x14, x15
	NEXT
	ENDW UDIVID

	DEFW DIVID, "/"
	PPOP x14
	div x15, x14, x15
	NEXT
	ENDW DIVID

	DEFW UMOD, "UMOD"
	PPOP x14
	remu x15, x14, x15
	NEXT
	ENDW UMOD

	DEFW MOD, "MOD"
	PPOP x14
	rem x15, x14, x15
	NEXT
	ENDW MOD

	DEFW AND, "AND"
	PPOP x14
	and x15, x14, x15
	NEXT
	ENDW AND

	DEFW OR, "OR"
	PPOP x14
	or x15, x14, x15
	NEXT
	ENDW OR

	DEFW XOR, "XOR"
	PPOP x14
	xor x15, x14, x15
	NEXT
	ENDW XOR

	DEFW LSHIFT, "LSHIFT"
	PPOP x14
	sll x15, x14, x15
	NEXT
	ENDW LSHIFT

	DEFW RSHIFT, "RSHIFT"
	PPOP x14
	srl x15, x14, x15
	NEXT
	ENDW RSHIFT

	DEFW ARSHIFT, "ARSHIFT"
	PPOP x14
	sra x15, x14, x15
	NEXT
	ENDW ARSHIFT

	DEFW UMIN, "UMIN"
	PPOP x14
	sltu x13, x14, x15
	sub x13, x0, x13
	xor x12, x14, x15
	and x12, x12, x13
	xor x15, x15, x12
	NEXT
	ENDW UMIN

	DEFW MIN, "MIN"
	PPOP x14
	slt x13, x14, x15
	sub x13, x0, x13
	xor x12, x14, x15
	and x12, x12, x13
	xor x15, x15, x12
	NEXT
	ENDW MIN

	DEFW UMAX, "UMAX"
	PPOP x14
	sltu x13, x15, x14
	sub x13, x0, x13
	xor x12, x14, x15
	and x12, x12, x13
	xor x15, x15, x12
	NEXT
	ENDW UMAX

	DEFW MAX, "MAX"
	PPOP x14
	slt x13, x15, x14
	sub x13, x0, x13
	xor x12, x14, x15
	and x12, x12, x13
	xor x15, x15, x12
	NEXT
	ENDW MAX

	DEFW WALIGNED, "WALIGNED"
	addi x15, x15, 1
	andi x15, x15, -2
	NEXT
	ENDW WALIGNED

	DEFW ALIGNED, "ALIGNED"
	DEFW LALIGNED, "LALIGNED"
	addi x15, x15, 3
	andi x15, x15, -4
	NEXT
	ENDW LALIGNED
	ENDW ALIGNED

	DEFW DPLUS, "D+"
	lw x14, 0(x8)
	lw x13, 4(x8)
	lw x12, 8(x8)
	addi x8, x8, 8
	add x12, x12, x14
	sltu x14, x12, x14
	add x15, x15, x13
	add x15, x15, x14
	sw x12, 0(x8)
	NEXT
	ENDW DPLUS

	DEFW DMINUS, "D-"
	lw x14, 0(x8)
	lw x13, 4(x8)
	lw x12, 8(x8)
	addi x8, x8, 8
	sltu x11, x12, x14
	sub x12, x12, x14
	sub x15, x13, x15
	sub x15, x15, x11
	sw x12, 0(x8)
	NEXT
	ENDW DMINUS
