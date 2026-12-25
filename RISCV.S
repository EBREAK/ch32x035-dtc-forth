	DEFW FENCE_I, "FENCE.I"
	fence.i
	NEXT
	ENDW FENCE_I

	DEFW FENCE, "FENCE"
	fence
	NEXT
	ENDW FENCE

	DEFW IRQ_ON, "IRQ-ON"
	li x14, 8
	csrrs x0, mstatus, x14
	NEXT
	ENDW IRQ_ON

	DEFW IRQ_OFF, "IRQ-OFF"
	li x14, 8
	csrrc x0, mstatus, x14
	NEXT
	ENDW IRQ_OFF
