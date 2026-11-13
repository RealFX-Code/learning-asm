.section .text
.global main

// TODO: Learn how to use mmap to get heap memory!

main:
	mov x0, 0
	movk x0, #0xbadd, lsl #48
	movk x0, #0xbabe, lsl #32
	movk x0, #0xbeef, lsl #16
	movk x0, #0xdead

	mov x1, 0
	movk x1, #0x0055, lsl #32
	movk x1, #0x007f, lsl #16
	movk x1, #0xfeeb

	str x0, [x1, 0]
