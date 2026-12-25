	DEFW DROP, "DROP"
	PPOP x15
	NEXT
	ENDW DROP

	DEFW DUP, "DUP"
	PPUSH x15
	NEXT
	ENDW DUP

	DEFW NIP, "NIP"
	PPOP x14
	NEXT
	ENDW NIP

	DEFW SWAP, "SWAP"
	lw x14, 0(x8)
	sw x15, 0(x8)
	mv x15, x14
	NEXT
	ENDW SWAP

	DEFW OVER, "OVER"
	lw x14, 0(x8)
	PPUSH x15
	mv x15, x14
	NEXT
	ENDW OVER

	DEFW ROT, "ROT"
	lw x14, 0(x8)
	lw x13, 4(x8)
	sw x15, 0(x8)
	sw x14, 4(x8)
	mv x15, x13
	NEXT
	ENDW ROT

	DEFW NROT, "-ROT"
	lw x14, 0(x8)
	lw x13, 4(x8)
	sw x15, 4(x8)
	mv x15, x14
	sw x13, 0(x8)
	NEXT
	ENDW NROT

	DEFW TOR, ">R"
	RPUSH x15
	PPOP x15
	NEXT
	ENDW TOR

	DEFW FROMR, "R>"
	PPUSH x15
	RPOP x15
	NEXT
	ENDW FROMR

	DEFW RFETCH, "R@"
	PPUSH x15
	lw x15, 0(x9)
	NEXT
	ENDW RFETCH

	DEFW PICK, "PICK"
	slli x15, x15, 2
	add x15, x8, x15
	lw x15, 0(x15)
	NEXT
	ENDW PICK

	DEFW 2DROP, "2DROP"
	lw x15, 4(x8)
	addi x8, x8, 8
	NEXT
	ENDW 2DROP

	DEFW 2DUP, "2DUP"
	lw x14, 0(x8)
	addi x8, x8, -8
	sw x14, 0(x8)
	sw x15, 4(x8)
	NEXT
	ENDW 2DUP

	DEFW 2NIP, "2NIP"
	lw x14, 0(x8)
	addi x8, x8, 8
	sw x14, 0(x8)
	NEXT
	ENDW 2NIP

	DEFW 2SWAP, "2SWAP"
	lw x14, 0(x8)
	lw x13, 4(x8)
	lw x12, 8(x8)
	sw x15, 4(x8)
	sw x14, 8(x8)
	mv x15, x13
	sw x12, 0(x8)
	NEXT
	ENDW 2SWAP

	DEFW 2OVER, "2OVER"
	DOCOL
	FXC TOR, TOR, 2DUP
	FXC FROMR, FROMR, 2SWAP
	FXC EXIT
	ENDW 2OVER

	DEFW 3DROP, "3DROP"
	lw x15, 8(x8)
	addi x8, x8, 12
	NEXT
	ENDW 3DROP
