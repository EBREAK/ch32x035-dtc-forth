	DEFW MEMCMP, "MEMCMP"
	mv x14, x15
	lw x13, 0(x8)
	lw x12, 4(x8)
	addi x8, x8, 8
1:
	beqz x14, MEMCMP_END
	lbu x11, 0(x13)
	lbu x10, 0(x12)
	sub x15, x10, x11
	bnez x15, MEMCMP_END
	addi x14, x14, -1
	addi x13, x13, 1
	addi x12, x12, 1
	j 1b
MEMCMP_END:
	NEXT
	ENDW MEMCMP

	DEFW MEMCSET, "MEMCSET"
	mv x14, x15
	lw x13, 0(x8)
	lbu x12, 4(x8)
	lw x15, 8(x8)
	addi x8, x8, 12
1:
	beqz x14, MEMCSET_END
	sb x12, 0(x13)
	addi x14, x14, -1
	addi x13, x13, 1
	j 1b
MEMCSET_END:
	NEXT
	ENDW MEMCSET

	DEFW MEMCOPY, "MEMCOPY"
	mv x14, x15
	lw x13, 0(x8)
	lw x12, 4(x8)
	lw x15, 8(x8)
	addi x8, x8, 12
1:
	beqz x14, MEMCOPY_END
	lbu x11, 0(x13)
	sb x11, 0(x12)
	addi x14, x14, -1
	addi x13, x13, 1
	addi x12, x12, 1
	j 1b
MEMCOPY_END:
	NEXT
	ENDW MEMCOPY
