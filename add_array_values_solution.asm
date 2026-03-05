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
	; print "The original array: "
	mov eax, 4
	mov ebx, 1
	mov ecx, array_text
	mov edx, array_text_len
	int 0x80

	; print the first element
	mov eax, 4
	mov ebx, 1
	mov ecx, arr
	mov edx, 1
	int 0x80

	; print a comma between first and second element
	mov eax, 4
	mov ebx, 1
	mov ecx, delimeter
	mov edx, 2
	int 0x80

	; print second element
	mov eax, 4
	mov ebx, 1
	mov ecx, arr+1
	mov edx, 1
	int 0x80

	; print comma between second and third element
	mov eax, 4
	mov ebx, 1
	mov ecx, delimeter
	mov edx, 2
	int 0x80

	; print third element
	mov eax, 4
	mov ebx, 1
	mov ecx, arr+2
	mov edx, 1
	int 0x80

	; print newline
	mov eax, 4
	mov ebx, 1
	mov ecx, newline
	mov edx, 1
	int 0x80

	mov eax, 0		; clear out eax
	mov ebx, [arr]		; ebx = arr[0]
	sub ebx, '0'		; convert ascii to int
	add eax, ebx		; sum = arr[0]

	mov ebx, [arr+1]	; ebx = arr[1]
	sub ebx, '0'		; convert ascii to int
	add eax, ebx		; sum = sum + arr[1]

	mov ebx, [arr+2]	; ebx, = arr[2]
	sub ebx, '0'		; convert ascii to int
	add eax, ebx		; sum = sum + arr[2]

	add eax, '0'		; convert int to ascii for printing
	mov [sum], eax		; mov sum to memory

	; print "The sum of the array is: "
	mov eax, 4
	mov ebx, 1
	mov ecx, sum_text
	mov edx, sum_text_len
	int 0x80

	; print sum
	mov eax, 4
	mov ebx, 1
	mov ecx, sum
	mov edx, 1
	int 0x80 

	; print newline
	mov eax, 4
	mov ebx, 1
	mov ecx, newline
	mov edx, 1
	int 0x80

	; exit
	mov eax, 1
	mov ebx, 0
	int 0x80

