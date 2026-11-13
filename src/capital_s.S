.section .text
.global main
main:
	nop
	mov w0, #1
	mov w1, #2
	// Add w0 to w1 and store in w2.
	add w2, w0, w1
	mov w0, #0
	ret

