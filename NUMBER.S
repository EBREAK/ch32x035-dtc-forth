	DEFW ISNUMBER, "NUMBER?"
	mv x14, x15
	PPOP x13
	mv x15, x0
	slti x12, x14, 2
	beqz x12, 1f
	NEXT
1:
	lbu x12, 0(x13)
	xori x12, x12, '$'
	beqz x12, 1f
	NEXT
1:
	addi x14, x14, -1
	addi x13, x13, 1
1:
	lbu x12, 0(x13)

	addi x11, x12, -0x30
	sltiu x11, x11, 10

	addi x12, x12, -0x41
	sltiu x12, x12, 6

	or x12, x12, x11
	bnez x12, 2f
	NEXT
2:
	addi x14, x14, -1
	addi x13, x13, 1

	bnez x14, 1b

	addi x15, x0, -1
	NEXT
	ENDW ISNUMBER

	DEFW STRTONUMBER, "STR>NUMBER"
	mv x14, x15
	PPOP x13
	mv x15, x0

	slti x12, x14, 2
	beqz x12, 1f
	NEXT
1:
	lbu x12, 0(x13)
	xori x12, x12, '$'
	beqz x12, 1f
	NEXT
1:
	addi x14, x14, -1
	addi x13, x13, 1
1:
	lbu x12, 0(x13)

	addi x12, x12, -0x30
	sltiu x11, x12, 10
	bnez x11, 2f
	addi x12, x12, -(0x41 - 0x30 - 0x0A)
2:
	slli x15, x15, 4
	or x15, x15, x12

	addi x14, x14, -1
	addi x13, x13, 1
	bnez x14, 1b

	NEXT
	ENDW STRTONUMBER
