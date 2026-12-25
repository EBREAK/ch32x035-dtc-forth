	DEFW CFETCHPLUS, "C@+"
	mv x14, x15
	addi x14, x14, 1
	PPUSH x15
	sw x14, 0(x8)
	/* FALL INTO CFETCH */
	DEFW CFETCH, "C@"
	lbu x15, 0(x15)
	NEXT
	ENDW CFETCH
	ENDW CFETCHPLUS

	DEFW WFETCHPLUS, "W@+"
	mv x14, x15
	addi x14, x14, 2
	PPUSH x15
	sw x14, 0(x8)
	DEFW XTFETCH, "XT@"
	DEFW WFETCH, "W@"
	andi x14, x15, 1
	bnez x14, 1f
	lhu x15, 0(x15)
	NEXT
1:
	lbu x14, 1(x15)
	slli x14, x14, 8
	lbu x15, 0(x15)
	or x15, x15, x14
	NEXT
	ENDW WFETCH
	ENDW XTFETCH
	ENDW WFETCHPLUS

	DEFW FETCHPLUS, "@+"
	DEFW LFETCHPLUS, "L@+"
	mv x14, x15
	addi x14, x14, 4
	PPUSH x15
	sw x14, 0(x8)
	DEFW FETCH, "@"
	DEFW LFETCH, "L@"
	andi x14, x15, 3
	bnez x14, 1f
	lw x15, 0(x15)
	NEXT
1:
	andi x14, x15, 1
	bnez x14, 2f
	lhu x14, 2(x15)
	slli x14, x14, 16
	lhu x15, 0(x15)
	or x15, x15, x14
	NEXT
2:
	lbu x14, 1(x15)
	slli x14, x14, 8
	lbu x13, 2(x15)
	slli x13, x13, 16
	or x14, x14, x13
	lbu x12, 3(x15)
	slli x12, x12, 24
	or x14, x14, x12
	lbu x15, 0(x15)
	or x15, x15, x14
	NEXT
	ENDW LFETCH
	ENDW FETCH
	ENDW LFETCHPLUS
	ENDW FETCHPLUS

	DEFW DP, "DP"
	.PUSHSECTION .data
	.P2ALIGN 2, 0
FORTH_DP:
	.4BYTE FORTH_RAM_START
	.POPSECTION
	DOCONSTU32
	.4BYTE FORTH_DP
	ENDW DP

	DEFW BEGIN "BEGIN"
	IMMEDIATE BEGIN
	DEFW HERE, "HERE"
	DOCOL
	FXC DP, FETCH, EXIT
	ENDW HERE
	ENDW BEGIN

	DEFW PAD, "PAD"
	DOCOL
	FXC DP, FETCH
	FLIS16 256
	FXC PLUS, EXIT
	ENDW PAD

	DEFW CSTORE, "C!"
	lbu x14, 0(x8)
	sb x14, 0(x15)
	lw x15, 4(x8)
	addi x8, x8, 8
	NEXT
	ENDW CSTORE

	DEFW XTSTORE, "XT!"
	DEFW WSTORE, "W!"
	lhu x14, 0(x8)
	andi x13, x15, 1
	bnez x13, 1f
	sh x14, 0(x15)
	lw x15, 4(x8)
	addi x8, x8, 8
	NEXT
1:
	sb x14, 0(x15)
	srli x14, x14, 8
	sb x14, 1(x15)
	lw x15, 4(x8)
	addi x8, x8, 8
	NEXT
	ENDW WSTORE
	ENDW XTSTORE

	DEFW STORE, "!"
	DEFW LSTORE, "L!"
	lw x14, 0(x8)
	andi x13, x15, 3
	bnez x13, 1f
	sw x14, 0(x15)
	lw x15, 4(x8)
	addi x8, x8, 8
	NEXT
1:
	andi x13, x15, 1
	bnez x13, 2f
	sh x14, 0(x15)
	srli x14, x14, 16
	sh x14, 2(x15)
	lw x15, 4(x8)
	addi x8, x8, 8
	NEXT
2:
	sb x14, 0(x15)
	srli x14, x14, 8
	sb x14, 1(x15)
	srli x14, x14, 8
	sb x14, 2(x15)
	srli x14, x14, 8
	sb x14, 3(x15)
	lw x15, 4(x8)
	addi x8, x8, 8
	NEXT
	ENDW LSTORE
	ENDW STORE

	DEFW ALLOT, "ALLOT"
	DOCOL
	FXC HERE, PLUS, DP, LSTORE
	FXC EXIT
	ENDW ALLOT

	DEFW CCOMMA, "C,"
	DOCOL
	FXC HERE, 0X1, ALLOT
	FXC CSTORE, EXIT
	ENDW CCOMMA

	DEFW XTCOMMA, "XT,"
	DEFW WCOMMA, "W,"
	DOCOL
	FXC HERE, 0X2, ALLOT
	FXC WSTORE, EXIT
	ENDW WCOMMA
	ENDW XTCOMMA

	DEFW COMMA, ","
	DEFW LCOMMA, "L,"
	DOCOL
	FXC HERE, 0X4, ALLOT
	FXC LSTORE, EXIT
	ENDW LCOMMA
	ENDW COMMA

	DEFW WALIGN, "WALIGN"
	DOCOL
	FXC HERE, WALIGNED
	FXC DP, LSTORE, EXIT,
	ENDW WALIGN

	DEFW ALIGN, "ALIGN"
	DEFW LALIGN, "LALIGN"
	DOCOL
	FXC HERE, LALIGNED
	FXC DP, LSTORE, EXIT,
	ENDW LALIGN
	ENDW ALIGN
