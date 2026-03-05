GLOBAL _start

SECTION .data
prompt DB "Please enter two numbers separated by a space. The first number should be larger than the second: ",0
prompt_len EQU $-prompt

sum_text DB "sum = ",0
sum_text_len EQU $-sum_text

diff_text DB "difference = ",0
diff_text_len EQU $-diff_text

product_text DB "product = ",0
product_text_len EQU $-product_text

quotient_text DB "quotient = ",0
quotient_text_len EQU $-quotient_text

remainder_text DB " R ",0
remainder_text_len EQU $-remainder_text

newline DB 10


SECTION .bss
input_buffer RESB 4
num1 RESB 1
num2 RESB 1
sum RESB 1
diff RESB 1
prod RESB 1
quot RESB 1
rem RESB 1


SECTION .text
_start:
	; print prompt
	mov eax, 4
	mov ebx, 1
	mov ecx, prompt
	mov edx, prompt_len
	int 0x80

	; get user input
	mov eax, 3
	mov ebx, 0
	mov ecx, input_buffer
	mov edx, 4
	int 0x80

	mov eax, 4
	mov ebx, 1
	mov ecx, newline
	mov edx, 1
	int 0x80
 
	; separate the two numbers in the input
	; input[0] = num1
	; input[1] = space
	; input[2] = num2
	; input[3] = newline
	mov al, BYTE [input_buffer]
	mov bl, BYTE [input_buffer+2]

	; convert ascii to int
	sub eax, '0'
	sub ebx, '0'
	
	; move numbers to memory
	mov [num1], eax
	mov [num2], ebx

	; find sum
	mov eax, [num1]
	mov ebx, [num2]
	add eax, ebx		; convert to ascii for printing
	add eax, '0'
	mov [sum], eax		; move to memory
	
	; find diff
	mov eax, [num1]
	mov ebx, [num2]
	sub eax, ebx		; convert to ascii for printing
	add eax, '0'
	mov [diff], eax		; move to memory

	; find product
	mov eax, [num1]
	mov ebx, [num2]
	mul bl			; product in AX
	add eax, '0'		; convert to ascii for printing
	mov [prod], eax		; move to memory

	; find quotient
	mov eax, 0
	mov al, [num1]
	mov bl, [num2]
	div bl			; AL = quotient, AH = remainder
	add al, '0'		; convert to ascii for printing
	add ah, '0'
	mov [quot], al		; move to memory
	mov [rem], ah

	; print results of sum followed by newline
	mov eax, 4
	mov ebx, 1
	mov ecx, sum_text
	mov edx, sum_text_len
	int 0x80
	
	mov eax, 4
	mov ebx, 1
	mov ecx, sum
	mov edx, 1
	int 0x80

	mov eax, 4
	mov ebx, 1
	mov ecx, newline
	mov edx, 1
	int 0x80

	; print results of diff followed by newline
	mov eax, 4
	mov ebx, 1
	mov ecx, diff_text
	mov edx, diff_text_len
	int 0x80

	mov eax, 4
	mov ebx, 1
	mov ecx, diff
	mov edx, 1
	int 0x80
	
	mov eax, 4
	mov ebx, 1
	mov ecx, newline
	mov edx, 1
	int 0x80
	
	; print results of product followed by newline
	mov eax, 4	
	mov ebx, 1
	mov ecx, product_text
	mov edx, product_text_len
	int 0x80

	mov eax, 4
	mov ebx, 1
	mov ecx, prod
	mov edx, 1
	int 0x80

	mov eax, 4
	mov ebx, 1
	mov ecx, newline
	mov edx, 1 
	int 0x80

	; print results of division
	mov eax, 4
	mov ebx, 1
	mov ecx, quotient_text
	mov edx, quotient_text_len
	int 0x80
	
	mov eax, 4
	mov ebx, 1
	mov ecx, quot
	mov edx, 1
	int 0x80
	
	mov eax, 4
	mov ebx, 1
	mov ecx, remainder_text
	mov edx, remainder_text_len
	int 0x80
	
	mov eax, 4
	mov ebx, 1
	mov ecx, rem
 	mov edx, 1
	int 0x80

	; print newline to finish output
	mov eax, 4
	mov ebx, 1
	mov ecx, newline
	mov edx, 1
	int 0x80

	mov eax, 1
	mov ebx, 0
	int 0x80
