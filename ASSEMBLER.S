	.SET RVL_SHIF_FUNCT7, 25
	.SET RVL_MASK_FUNCT7, (0b1111111 << RVL_SHIF_FUNCT7)
	.SET RVL_SHIF_RS2, 20
	.SET RVL_MASK_RS2, (0b11111 << RVL_SHIF_RS2)
	.SET RVL_SHIF_RS1, 15
	.SET RVL_MASK_RS1, (0b11111 << RVL_SHIF_RS1)
	.SET RVL_SHIF_FUNCT3, 12
	.SET RVL_MASK_FUNCT3, (0b111 << RVL_SHIF_FUNCT3)
	.SET RVL_SHIF_RD, 7
	.SET RVL_MASK_RD, (0b11111 << RVL_SHIF_RD)
	.SET RVL_SHIF_OP, 0
	.SET RVL_MASK_OP, (0b1111111 << RVL_SHIF_OP)
	.SET RVL_SHIF_IMM12, 20
	.SET RVL_MASK_IMM12, (0b111111111111 << RVL_SHIF_IMM12)
	.SET RVL_SHIF_IMM12HI, 25
	.SET RVL_MASK_IMM12HI, (0b1111111 << RVL_SHIF_IMM12HI)
	.SET RVL_SHIF_IMM12LO, 7
	.SET RVL_MASK_IMM12LO, (0b11111 << RVL_SHIF_IMM12LO)
	.SET RVL_SHIF_IMM20, 12
	.SET RVL_MASK_IMM20, (0b11111111111111111111 << RVL_SHIF_IMM20)

	DEFW RVL_TYPE_R, "RVL.TYPE-R"
	li x14, (RVL_MASK_FUNCT7 | RVL_MASK_FUNCT3 | RVL_MASK_OP)
	and x15, x15, x14

	lw x14, 0(x8)
	andi x14, x14, (RVL_MASK_RD >> RVL_SHIF_RD)
	slli x14, x14, RVL_SHIF_RD
	or x15, x15, x14

	lw x14, 4(x8)
	andi x14, x14, (RVL_MASK_RS1 >> RVL_SHIF_RS1)
	slli x14, x14, RVL_SHIF_RS1
	or x15, x15, x14

	lw x14, 8(x8)
	andi x14, x14, (RVL_MASK_RS2 >> RVL_SHIF_RS2)
	slli x14, x14, RVL_SHIF_RS2
	or x15, x15, x14

	addi x8, x8, 12
	NEXT
	ENDW RVL_TYPE_R

	DEFW RVL_TYPE_I, "RVL.TYPE-I"
	li x14, (RVL_MASK_FUNCT3 | RVL_MASK_OP)
	and x15, x15, x14

	lw x14, 0(x8)
	andi x14, x14, (RVL_MASK_RD >> RVL_SHIF_RD)
	slli x14, x14, RVL_SHIF_RD
	or x15, x15, x14

	lw x14, 4(x8)
	andi x14, x14, (RVL_MASK_RS1 >> RVL_SHIF_RS1)
	slli x14, x14, RVL_SHIF_RS1
	or x15, x15, x14

	lw x14, 8(x8)
	slli x14, x14, RVL_SHIF_IMM12
	li x13, RVL_MASK_IMM12
	and x14, x14, x13
	or x15, x15, x14

	addi x8, x8, 12
	NEXT
	ENDW RVL_TYPE_I

	DEFW RVL_TYPE_S, "RVL.TYPE-S"
	li x14, (RVL_MASK_FUNCT3 | RVL_MASK_OP)
	and x15, x15, x14

	lw x14, 0(x8)
	andi x14, x14, (RVL_MASK_RS1 >> RVL_SHIF_RS1)
	slli x14, x14, RVL_SHIF_RS1
	or x15, x15, x14

	lw x14, 4(x8)
	andi x14, x14, (RVL_MASK_RS2 >> RVL_SHIF_RS2)
	slli x14, x14, RVL_SHIF_RS2
	or x15, x15, x14

	lw x14, 8(x8)
	andi x13, x14, (RVL_MASK_IMM12LO >> RVL_SHIF_IMM12LO)
	slli x13, x13, RVL_SHIF_IMM12LO
	or x15, x15, x13

	li x12, (RVL_MASK_IMM12HI >> (RVL_SHIF_IMM12HI - 5))
	and x13, x14, x12
	slli x13, x13, (RVL_SHIF_IMM12HI - 5)
	or x15, x15, x13

	addi x8, x8, 12
	NEXT
	ENDW RVL_TYPE_S

	DEFW RVL_TYPE_B, "RVL.TYPE-B"
	li x14, (RVL_MASK_FUNCT3 | RVL_MASK_OP)
	and x15, x15, x14

	lw x14, 0(x8)
	andi x14, x14, (RVL_MASK_RS1 >> RVL_SHIF_RS1)
	slli x14, x14, RVL_SHIF_RS1
	or x15, x15, x14

	lw x14, 4(x8)
	andi x14, x14, (RVL_MASK_RS2 >> RVL_SHIF_RS2)
	slli x14, x14, RVL_SHIF_RS2
	or x15, x15, x14

	lw x14, 8(x8)
	andi x13, x14, (0b11110)
	slli x13, x13, 7
	or x15, x15, x13

	li x12, (1 << 11)
	and x13, x14, x12
	srli x13, x13, 4
	or x15, x15, x13

	li x12, (1 << 12)
	and x13, x14, x12
	slli x13, x13, 19
	or x15, x15, x13

	andi x13, x14, (0b111111 << 5)
	slli x13, x13, 20
	or x15, x15, x13

	addi x8, x8, 12
	NEXT
	ENDW RVL_TYPE_B

	DEFW RVL_TYPE_U, "RVL.TYPE-U"
	li x14, RVL_MASK_OP
	and x15, x15, x14

	lw x14, 0(x8)
	andi x14, x14, (RVL_MASK_RD >> RVL_SHIF_RD)
	slli x14, x14, RVL_SHIF_RD
	or x15, x15, x14

	lw x14, 4(x8)
	li x13, (RVL_MASK_IMM20 >> RVL_SHIF_IMM20)
	and x14, x14, x13
	slli x14, x14, RVL_SHIF_IMM20
	or x15, x15, x14

	addi x8, x8, 8
	NEXT
	ENDW RVL_TYPE_U

	DEFW RVL_TYPE_J, "RVL.TYPE-J"
	li x14, RVL_MASK_OP
	and x15, x15, x14

	lw x14, 0(x8)
	andi x14, x14, (RVL_MASK_RD >> RVL_SHIF_RD)
	slli x14, x14, RVL_SHIF_RD
	or x15, x15, x14

	lw x14, 4(x8)
	andi x13, x14, (0b11111111110)
	slli x13, x13, 20
	or x15, x15, x13

	li x12, (0b1 << 11)
	and x13, x14, x12
	slli x13, x13, 9
	or x15, x15, x13

	li x12, (0b11111111 << 12)
	and x13, x14, x12
	or x15, x15, x13

	li x12, (0b1 << 20)
	and x13, x14, x12
	slli x13, x13, 11
	or x15, x15, x13

	addi x8, x8, 8
	NEXT
	ENDW RVL_TYPE_J

	DEFW RVW_JR, "RVW.JR"
	DOCOL
	FXC 0X1F, AND, 0X7, LSHIFT
	FLIU16 0B1000000000000010
	FXC OR, EXIT
	ENDW RVW_JR
