.code16
.text
.global _start

_start:
	cli
	movw $0x7C00, %sp
	movw $0x0, %ax
	movw %ax, %es
	movw %ax, %ds
	movw %ax, %ss
	sti
	movw $0x0003, %ax
	int $0x10
	movb $0x02, %ah
	movb $0x00, %bh
	movw $0x0000, %dx
	int $0x10
	movw $msg_init, %si
	call printv
	movw $msg_key, %si
	call printv
	movb $0x00, %ah
	int $0x16
	movw $0x0040, %ax
	movw %ax, %ds
	movw $0x1234, %ds:0x0072
	ljmp $0xFFFF, %0x0000
	jmp .

printv:
	pusha
	movb $0x0E, %ah
1:
	lodsb
	cmpb $0, %al
	je 2f
	int 0x10
	jmp 1b
2:
	popa
	ret

msg_init:
	.ascii "\r\n==============================\r\n"
	.ascii "           Welcome To LUOS\r\n"
	.ascii "           Booting...\r\n"
	.asciz "==================================\r\n"
msg_key:
	.ascii "\r\n============================\r\n"
	.ascii "     Press Any Key to Reboot...\r\n"
	.asciz "===============================\r\n"



