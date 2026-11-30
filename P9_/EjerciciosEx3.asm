section .text
    global NotBit32b
    global XchgBits
    global str_cnt_chr
    global isPrime
    global shr_s

; uint32_t NotBit32b(uint32_t dato, uint8_t numbit)
NotBit32b:
    push ebp
    mov ebp, esp
    mov eax, [ebp+8]        ; dato
    mov ecx, [ebp+12]       ; numbit
    mov edx, 1
    shl edx, cl             ; 1 en la posicion numbit
    xor eax, edx            ; xor invierte ese bit
    pop ebp
    ret

; uint32_t XchgBits(uint32_t dato, uint8_t numbit1, uint8_t numbit2)
XchgBits:
    push ebp
    mov ebp, esp
    push esi
    mov eax, [ebp+8]        ; dato
    mov ecx, [ebp+12]       ; numbit1
    mov edx, eax
    shr edx, cl             ; edx = dato >> numbit1
    mov ecx, [ebp+16]       ; numbit2
    mov esi, eax
    shr esi, cl             ; esi = dato >> numbit2
    xor edx, esi
    and edx, 1              ; 1 si los dos bits son distintos
    jz xchg_fin             ; si son iguales no hay nada que cambiar
    mov edx, 1
    shl edx, cl             ; 1 en la posicion numbit2
    xor eax, edx
    mov ecx, [ebp+12]
    mov edx, 1
    shl edx, cl             ; 1 en la posicion numbit1
    xor eax, edx            ; se invierten los dos bits
xchg_fin:
    pop esi
    pop ebp
    ret

; int str_cnt_chr(char *str, char letra)
str_cnt_chr:
    push ebp
    mov ebp, esp
    mov edx, [ebp+8]        ; edx = inicio de la cadena
    mov cl, [ebp+12]        ; cl = letra buscada
    mov eax, 0              ; contador
cnt_loop:
    mov ch, [edx]
    cmp ch, 0               ; fin de la cadena??
    je cnt_fin
    cmp ch, cl
    jne cnt_sig
    inc eax                 ; la letra coincide
cnt_sig:
    inc edx
    jmp cnt_loop
cnt_fin:
    pop ebp
    ret

; uint8_t isPrime(uint32_t dato)
isPrime:
    push ebp
    mov ebp, esp
    push ebx
    mov ebx, [ebp+8]        ; ebx = dato
    cmp ebx, 2
    jb no_primo             ; menor que 2 -> no es primo
    je es_primo             ; igual a 2 -> es primo
    test ebx, 1
    jz no_primo             ; par -> no es primo
    mov ecx, 3              ; primer divisor
prime_loop:
    mov eax, ebx
    mov edx, 0
    div ecx                 ; eax = cociente, edx = residuo
    cmp eax, ecx
    jb es_primo             ; el divisor ya paso la raiz -> es primo
    cmp edx, 0
    je no_primo             ; se dividio exacto -> no es primo
    add ecx, 2              ; siguiente divisor impar
    jmp prime_loop
es_primo:
    mov eax, 1
    jmp prime_fin
no_primo:
    mov eax, 0
prime_fin:
    pop ebx
    pop ebp
    ret

; int shr_s(int dato)
shr_s:
    push ebp
    mov ebp, esp
    mov eax, [ebp+8]
    sar eax, 1              ; corrimiento aritmetico = respeta el signo
    pop ebp
    ret
