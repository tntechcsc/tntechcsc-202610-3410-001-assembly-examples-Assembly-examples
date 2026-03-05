GLOBAL _start

SECTION .data
arr DB "312"

array_text DB "The original array: ", 0
array_text_len EQU $-array_text

sum_text DB "The sum of the array is: ", 0
sum_text_len EQU $-sum_text

delimeter DB ",", 0
newline DB 10

SECTION .bss
sum RESB 1

SECTION .text
_start: 
	mov eax, 4
	mov ebx, 1
	mov ecx, array_text
	mov edx, array_text_len
	int 0x80

	mov eax, 4
	mov ebx, 1
	mov ecx, arr
	mov edx, 1
	int 0x80

	mov eax, 4
	mov ebx, 1
	mov ecx, delimeter
	mov edx, 2
	int 0x80

	mov eax, 4
	mov ebx, 1
	mov ecx, arr+1
	mov edx, 1
	int 0x80

	mov eax, 4
	mov ebx, 1
	mov ecx, delimeter
	mov edx, 2
	int 0x80

	mov eax, 4
	mov ebx, 1
	mov ecx, arr+2
	mov edx, 1
	int 0x80

	mov eax, 4
	mov ebx, 1
	mov ecx, newline
	mov edx, 1
	int 0x80

	mov eax, 0		
	mov ebx, [arr]		
	sub ebx, '0'		
	add eax, ebx	

	mov ebx, [arr+1]	
	sub ebx, '0'		
	add eax, ebx		

	mov ebx, [arr+2]	
	sub ebx, '0'		
	add eax, ebx		

	add eax, '0'		
	mov [sum], eax		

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

	mov eax, 1
	mov ebx, 0
	int 0x80

