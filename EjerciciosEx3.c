#include <stdio.h>
#include <stdint.h>

uint32_t NotBit32b(uint32_t dato, uint8_t numbit);
uint32_t XchgBits(uint32_t dato, uint8_t numbit1, uint8_t numbit2);
int str_cnt_chr(char *str, char letra);
uint8_t isPrime(uint32_t dato);
int shr_s(int dato);

int main()
{
    printf("NotBit32b(0x00123456, 1) = 0x%08X\n", NotBit32b(0x00123456, 1));
    printf("NotBit32b(0, 31) = 0x%08X\n", NotBit32b(0, 31));

    printf("XchgBits(0x00123456, 1, 3) = 0x%08X\n", XchgBits(0x00123456, 1, 3));
    printf("XchgBits(0x00000001, 0, 31) = 0x%08X\n", XchgBits(0x00000001, 0, 31));

    printf("str_cnt_chr(\"Hola Mundo\", 'o') = %d\n", str_cnt_chr("Hola Mundo", 'o'));
    printf("str_cnt_chr(\"Hola Mundo\", 'z') = %d\n", str_cnt_chr("Hola Mundo", 'z'));

    printf("isPrime(1) = %d\n", isPrime(1));
    printf("isPrime(2) = %d\n", isPrime(2));
    printf("isPrime(17) = %d\n", isPrime(17));
    printf("isPrime(100) = %d\n", isPrime(100));
    printf("isPrime(7919) = %d\n", isPrime(7919));

    printf("shr_s(-126) = %d\n", shr_s(-126));
    printf("shr_s(8) = %d\n", shr_s(8));
    printf("shr_s(-7) = %d\n", shr_s(-7));

    return 0;
}
