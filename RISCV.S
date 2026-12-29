	DEFW FENCE_I, "FENCE.I"
	fence.i
	NEXT
	ENDW FENCE_I

	DEFW FENCE, "FENCE"
	fence
	NEXT
	ENDW FENCE

	DEFW MIE_STORE, "MIE!"
	csrr x14, mstatus
	andi x13, x15, MSTATUS_MIE
	andi x14, x14, ~(MSTATUS_MIE)
	or x14, x14, x13
	csrw mstatus, x14
	fence.i
	PPOP x15
	NEXT
	ENDW MIE_STORE
