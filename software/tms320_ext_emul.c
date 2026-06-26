/*******************************************************
This program was created by the
CodeWizardAVR V3.12 Advanced
Automatic Program Generator
© Copyright 1998-2014 Pavel Haiduc, HP InfoTech s.r.l.
http://www.hpinfotech.com

Project : 
Version : 
Date    : 25.05.2026
Author  : 
Company : 
Comments: 


Chip type               : ATmega2560
Program type            : Application
AVR Core Clock frequency: 16,000000 MHz
Memory model            : Small
External RAM size       : 0
Data Stack size         : 2048
*******************************************************/

#include <mega2560.h>
#include <delay.h>
#include <stdio.h>
#include "BINARY.c"

int ram_segment[2048];
#include "kermit.c"

char c25_run=0; // признак непрерывного исполнения прерывания
char c25_wait=0; // признак, что прерывание остановило работу процессора
char c25_dump=0; // признак, что мы в шаговом режиме и процу поднято прерывание
char c25_swap=0; // признак что мы переключились на альтернативную память
char c25_write=0; // признак что произошла запись, информация об этом в wradd и wrdat
char c25_break=0; // признак достижения брекпоинта, переход в шаговый режим

int c25_dumpret=0xFFFF;
int c25_addr=0;
int c25_wradd=0;
int c25_wrdat=0;
int c25_datrd=0;

long c25_cycle=0;

flash int c25_dump_prog[64] = {
	0xFF80, 0xFF27, 0x0000, 0x0000,
	0x0000, 0x0000, 0x787F, 0x797E,
	0xC9FF, 0x6800, 0x6001, 0x7002,
	0x7103, 0x7204, 0x7305, 0x7406,
	0x7507, 0x7608, 0x7709, 0xFD0A,
	0x007F, 0xFD0B, 0x007E, 0x5588,
	0xD000, 0xFF90, 0xCB07, 0x7AA0,
	0x5590, 0xCB07, 0x5490, 0xD000,
	0xFF82, 0x3080, 0xC800, 0x517E,
	0x507F, 0xFF80, 0xFF3E, 0xC800,
	0xCA04, 0x6004, 0xCE00, 0xD001,
	0x0000, 0xCE1C, 0xFF80, 0xFF06,
	0x0000, 0x0000, 0x0000, 0x0000,
	0x0000, 0x0000, 0x0000, 0x0000,
	0x0000, 0x0000, 0x0000, 0x0000,
	0x0000, 0x0000, 0xCE00, 0xCE26
};
int c25_dump_data[32];


// External Interrupt 3 service routine
interrupt [EXT_INT3] void ext_int3_isr(void)
{
int temp_word;
// адрес на шине
c25_addr=PINA&0x00FF;
c25_addr|=PINC<<8;
if(c25_dump)
    {
    c25_run=0;
    if(c25_addr==0x0006)
        {
        // проц прыгнул на вектор прерывания
        PORTB.3=1; // снимаем сигнал прерывания
        c25_swap=1; // подменяем память 
        };
    if(c25_addr==c25_dumpret && c25_swap==0)
        {
        // проц читает первую инструкцию по адресу возврата
        c25_dump=0;
        ++c25_cycle;
        };
    };
if(c25_swap)
    {
    if(PINL&0x80) // проц читает данные
        {
        PORTB.0=0;
        if((c25_addr&0x00FF)<0x80) temp_word=c25_dump_prog[c25_addr&0x00FF];
        else temp_word=c25_dump_data[c25_addr&0x001F];
        PORTK=temp_word&0x00FF;
        DDRK=0xFF;
        PORTF=(temp_word>>8)&0x00FF;
        DDRF=0xFF;
        PORTB.1=0;
        //c25_datrd=temp_word;
        if(c25_addr==0xFF3F)
            {
            c25_dumpret=c25_dump_data[16]; // адрес возврата с вершины стека, по нему будем определять момент перехода в шаговый режим
            c25_swap=0;
            printf("ACC=%04X%04X ST0=%04X ST1=%04X PC=%04X\xa\xd", c25_dump_data[0], c25_dump_data[1], c25_dump_data[10], c25_dump_data[11], c25_dump_data[16]);
            printf("AR0=%04X AR1=%04X AR2=%04X AR3=%04X\xa\xd", c25_dump_data[2], c25_dump_data[3], c25_dump_data[4], c25_dump_data[5]);
            printf("AR4=%04X AR5=%04X AR6=%04X AR7=%04X\xa\xd", c25_dump_data[6], c25_dump_data[7], c25_dump_data[8], c25_dump_data[9]);
            printf("ST0=%04X ST1=%04X ST2=%04X ST3=%04X\xa\xd", c25_dump_data[17], c25_dump_data[18], c25_dump_data[19], c25_dump_data[20]);
            printf("ST4=%04X ST5=%04X ST6=%04X\xa\xd", c25_dump_data[21], c25_dump_data[22], c25_dump_data[23]); 
            };
        }
    else // проц выдаёт данные
        {
        PORTB.0=1;
        DDRK=0x00;
        PORTK=0xFF;
        DDRF=0x00;
        PORTF=0xFF;
        PORTB.1=0;
        delay_us(1);
        temp_word=PINK&0x00FF;
        temp_word|=((int)PINF<<8)&0xFF00;
        c25_dump_data[c25_addr&0x001F]=temp_word;
        //c25_wrdat=temp_word;
        };
    }
else
    {
    // выбор направления данных
    if(PINL&0x80) // проц читает данные
        {
        PORTB.0=0;
        temp_word=ram_segment[c25_addr&0x07FF];
        PORTK=temp_word&0x00FF;
        DDRK=0xFF;
        PORTF=(temp_word>>8)&0x00FF;
        DDRF=0xFF;
        PORTB.1=0;
        c25_datrd=temp_word;
        }
    else // проц выдаёт данные
        {
        PORTB.0=1;
        DDRK=0x00;
        PORTK=0xFF;
        DDRF=0x00;
        PORTF=0xFF;
        PORTB.1=0;
        delay_us(1);
        temp_word=PINK&0x00FF;
        temp_word|=((int)PINF<<8)&0xFF00;
        ram_segment[c25_addr&0x07FF]=temp_word;
        c25_wrdat=temp_word;
        c25_write=1;
        c25_wradd=c25_addr;
        // костылик
        if(c25_wradd==0xFE && c25_wrdat&0x8000)
            {
            c25_break=1;
            c25_run=0;
            };
        };
    };
if(c25_dump || c25_run)
    {
    PORTB.1=1;
    return;
    }
else
    {
    c25_wait=1; // ставим флаг остановки
    EIMSK&=~(1<<INT3); // выключаем прерывание
    };
}



void bus_init(void)
{
// Порты контроля шины и проца
PORTB=0x0A;
DDRB=0x0F;
// выход таймера 
DDRL|=(1<<DDL3);
// настраиваем OC5A на выход 8 МГц для тактирования проца
TCCR5A=(0<<COM5A1) | (1<<COM5A0) | (0<<COM5B1) | (0<<COM5B0) | (0<<COM5C1) | (0<<COM5C0) | (0<<WGM51) | (0<<WGM50);
TCCR5B=(0<<ICNC5) | (0<<ICES5) | (0<<WGM53) | (1<<WGM52) | (0<<CS52) | (0<<CS51) | (1<<CS50);
TCNT5H=0xFF;
TCNT5L=0xF0;
ICR5H=0x00;
ICR5L=0x00;
OCR5AH=0x00;
OCR5AL=0x00;
OCR5BH=0x00;
OCR5BL=0x00;
OCR5CH=0x00;
OCR5CL=0x00;
// включаем прерывание INT3 по низкому уровню
EICRA=(0<<ISC31) | (0<<ISC30) | (0<<ISC21) | (0<<ISC20) | (0<<ISC11) | (0<<ISC10) | (0<<ISC01) | (0<<ISC00);
EICRB=(0<<ISC71) | (0<<ISC70) | (0<<ISC61) | (0<<ISC60) | (0<<ISC51) | (0<<ISC50) | (0<<ISC41) | (0<<ISC40);
EIMSK=(0<<INT7) | (0<<INT6) | (0<<INT5) | (0<<INT4) | (1<<INT3) | (0<<INT2) | (0<<INT1) | (0<<INT0);
EIFR=(0<<INTF7) | (0<<INTF6) | (0<<INTF5) | (0<<INTF4) | (1<<INTF3) | (0<<INTF2) | (0<<INTF1) | (0<<INTF0);
// Communication Parameters: 8 Data, 1 Stop, No Parity
// USART0 Receiver: On
// USART0 Transmitter: On
// USART0 Mode: Asynchronous
// USART0 Baud Rate: 57600 (Double Speed Mode)
UCSR0A=(0<<RXC0) | (0<<TXC0) | (0<<UDRE0) | (0<<FE0) | (0<<DOR0) | (0<<UPE0) | (1<<U2X0) | (0<<MPCM0);
UCSR0B=(0<<RXCIE0) | (0<<TXCIE0) | (0<<UDRIE0) | (1<<RXEN0) | (1<<TXEN0) | (0<<UCSZ02) | (0<<RXB80) | (0<<TXB80);
UCSR0C=(0<<UMSEL01) | (0<<UMSEL00) | (0<<UPM01) | (0<<UPM00) | (0<<USBS0) | (1<<UCSZ01) | (1<<UCSZ00) | (0<<UCPOL0);
UBRR0H=0x00;
UBRR0L=0x22;
}


void single_step(void)
{
while(c25_wait==0){};
c25_wait=0;
EIFR=(1<<INTF3); // сбрасываем флаг прерывания
EIMSK|=(1<<INT3); // включаем прерывание
PORTB.3=1;
PORTB.1=1; // поднимаем STATE_CTRL и позволяем процу сделать шаг
}


void dumped_step(void)
{
if(c25_run==1)
    {
    c25_wait=0;
    c25_run=0;
    c25_write=0;
    };
while(c25_wait==0){};
c25_dump=1;
PORTB.3=0;
single_step();
single_step();
}


void c25_reset(void)
{
int i;
PORTB.2=0;
c25_cycle=0;
printf("\x1b[2J");
printf("\x1b[H");
printf("RAM content (first 256 words):\xa\xd\xa\xd");
for (i=0; i<256; ++i)
    {
    if(ram_segment[i]==0)
        {
        printf("%04X ", ram_segment[i]);
        }
    else
        {
        printf("\x1b[32;40m%04X\x1b[0m ", ram_segment[i]);
        };
    if((i&0x000F)==0x0F) printf("\xa\xd");
    };
printf("\x1b[31;40mtms320c25 start after reset\x1b[0m\xa\xd");
PORTB.2=1;
getchar();
printf("\x1b[2J");
printf("\x1b[H");
}


void main(void)
{
// Declare your local variables here
int i;
char comm;
char run=0;
char dump=1;
// Crystal Oscillator division factor: 1
#pragma optsize-
CLKPR=(1<<CLKPCE);
CLKPR=(0<<CLKPCE) | (0<<CLKPS3) | (0<<CLKPS2) | (0<<CLKPS1) | (0<<CLKPS0);
#ifdef _OPTIMIZE_SIZE_
#pragma optsize+
#endif

// заполняем оперативу НОПами
//for(i=0; i<256; ++i) ram_segment[i]=0x5500;
// копируем прошивку
for(i=0; i<(sizeof(rawData)/2); ++i) ram_segment[i]=((int)rawData[i<<1]<<8)|(int)rawData[(i<<1)+1];



bus_init();
// выходы на контроль:
// PB0 - направление шины, 1-читаем что выдаёт проц, 0 - даём данные процу
// PB1 - STATE_CTRL
// PB2 - RST
// PB3 - INT2
// Входы контроля состояния:
// PL7 - R/~W
// PL6 - ~PS
// PL5 - ~IS
// PL4 - ~DS
#asm("sei")
getchar();
c25_dump=1;
c25_swap=1;
c25_reset();


while (1)
    {
    if(PINL&0x80) printf("\x1b[7;0Hrd %04X on addr %04X\xa\xd", c25_datrd, c25_addr);
    if(c25_write)
        {
        printf("\x1b[31;40mwr %04X on addr %04X\x1b[0m\xa\xd", c25_wrdat, c25_wradd);
        c25_write=0;
        }
    else printf("\x1b[2K%c%c", 0x0A, 0x0D);
    printf("\x1b[10;0HCycle: %013ld stack content:\xa\xd", c25_cycle);
    for (i=0x07F0; i<0x0800; ++i)
        {
        if(i==c25_dump_data[3])
            {
            printf("\x1b[32;40m[%04X]\x1b[0m", ram_segment[i]);
            }
        else
            {
            printf(" %04X ", ram_segment[i]);
            };
        if((i&0x0007)==0x07) printf("\xa\xd");
        };
    printf("\nData seg content:\xa\xd");
    for (i=0x0700; i<0x0710; ++i)
        {
        printf(" %04X", ram_segment[i]);
        if((i&0x0007)==0x07) printf("\xa\xd");
        };    
    //printf("D=%d S=%d%c%c", c25_dump, c25_swap, 0x0A, 0x0D);
    if((UCSR0A&(1<<RXC0))==0 && run==1) comm=' ';
    else
        {
        run=0;
        comm=getchar();
        };
    switch(comm)
        {
        case 0x01:
        if(kermit_receive())
            {
            printf("%d bytes ram content received!!!\xa\xd", file_len);
            for(i=(file_len>>1); i<sizeof(ram_segment); ++i) ram_segment[i]=0x0;
            getchar();
            }
        else
            {
            printf("shit happens in file receive...\xa\xd");
            getchar();
            }
        break;

        case 'c':
        c25_reset();
        c25_dump=1;
        c25_swap=1;
        single_step();
        break;

        case 'd':
        dump^=1;
        printf("\x1b[2J");
        printf("\x1b[H");
        printf("dump mode now is ");
        if(dump) printf("ON");
        else  printf("OFF");
        putchar(0x0A);
        putchar(0x0D);
        break;

        case 'r':
        printf("\x1b[2J");
        printf("\x1b[H");
        printf("Select run mode: DUMP registers (d) or FAST (anykey)");
        dump=(getchar()=='d' ? 1 : 0);
        if(dump)
            {
            printf("\x1b[2J");
            printf("\x1b[H");            
            run=1;
            }
        else
            {
            c25_run=1;
            single_step();
            printf("\x1b[2J");
            printf("\x1b[H");
            printf("tms320c25 fast running mode, press any key to stop\xa\xd");
            while(c25_run) if(UCSR0A&(1<<RXC0))
                {
                getchar();
                break;
                };
            if(c25_break)
                {
                printf("BREAK!!!");
                getchar();
                };
            printf("\x1b[2J");
            printf("\x1b[H");
            dump=1;            
            };

        default:
        if(dump)
            {
            printf("\x1b[H");
            dumped_step();
            }
        else single_step();
        break;       
        };
    }
}
