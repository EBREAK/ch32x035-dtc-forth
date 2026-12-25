	DEFW ZEQ, "0="
	sltiu  x15, x15, 1
	sub x15, x0, x15
	NEXT
	ENDW ZEQ

	DEFW ZNE, "0<>"
	sltu x15, x0, x15
	sub x15, x0, x15
	NEXT
	ENDW ZNE

	DEFW ZLT, "0<"
	slt x15, x15, x0
	sub x15, x0, x15
	NEXT
	ENDW ZLT

	DEFW ZGT, "0>"
	slt x15, x0, x15
	sub x15, x0, x15
	NEXT
	ENDW ZGT

	DEFW ZLE, "0<="
	slt x15, x0, x15
	addi x15, x15, -1
	NEXT
	ENDW ZLE

	DEFW ZGE, "0>="
	slt x15, x15, x0
	addi x15, x15, -1
	NEXT
	ENDW ZGE

	DEFW EQ, "="
	PPOP x14
	xor x14, x14, x15
	sltiu x15, x14, 1
	sub x15, x0, x15
	NEXT
	ENDW EQ

	DEFW NE, "<>"
	PPOP x14
	xor x14, x14, x15
	sltu x15, x0, x14
	sub x15, x0, x15
	NEXT
	ENDW NE

	DEFW ULT, "U<"
	PPOP x14
	sltu x15, x14, x15
	sub x15, x0, x15
	NEXT
	ENDW ULT

	DEFW LT, "<"
	PPOP x14
	slt x15, x14, x15
	sub x15, x0, x15
	NEXT
	ENDW LT

	DEFW UGT, "U>"
	PPOP x14
	sltu x15, x15, x14
	sub x15, x0, x15
	NEXT
	ENDW UGT

	DEFW GT, ">"
	PPOP x14
	slt x15, x15, x14
	sub x15, x0, x15
	NEXT
	ENDW GT

	DEFW ULE, "U<="
	PPOP x14
	sltu x15, x15, x14
	addi x15, x15, -1
	NEXT
	ENDW ULE

	DEFW LE, "<="
	PPOP x14
	slt x15, x15, x14
	addi x15, x15, -1
	NEXT
	ENDW LE

	DEFW UGE, "U>="
	PPOP x14
	sltu x15, x14, x15
	addi x15, x15, -1
	NEXT
	ENDW UGE

	DEFW GE, ">="
	PPOP x14
	slt x15, x14, x15
	addi x15, x15, -1
	NEXT
	ENDW GE
