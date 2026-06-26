
;CodeVisionAVR C Compiler V3.12 Advanced
;(C) Copyright 1998-2014 Pavel Haiduc, HP InfoTech s.r.l.
;http://www.hpinfotech.com

;Build configuration    : Debug
;Chip type              : ATmega2560
;Program type           : Application
;Clock frequency        : 16,000000 MHz
;Memory model           : Small
;Optimize for           : Speed
;(s)printf features     : long, width
;(s)scanf features      : int, width
;External RAM size      : 0
;Data Stack size        : 2048 byte(s)
;Heap size              : 0 byte(s)
;Promote 'char' to 'int': Yes
;'char' is unsigned     : Yes
;8 bit enums            : Yes
;Global 'const' stored in FLASH: Yes
;Enhanced function parameter passing: Yes
;Enhanced core instructions: On
;Automatic register allocation for global variables: On
;Smart register allocation: On

	#define _MODEL_SMALL_

	#pragma AVRPART ADMIN PART_NAME ATmega2560
	#pragma AVRPART MEMORY PROG_FLASH 262144
	#pragma AVRPART MEMORY EEPROM 4096
	#pragma AVRPART MEMORY INT_SRAM SIZE 8192
	#pragma AVRPART MEMORY INT_SRAM START_ADDR 0x200

	#define CALL_SUPPORTED 1

	.LISTMAC
	.EQU EERE=0x0
	.EQU EEWE=0x1
	.EQU EEMWE=0x2
	.EQU UDRE=0x5
	.EQU RXC=0x7
	.EQU EECR=0x1F
	.EQU EEDR=0x20
	.EQU EEARL=0x21
	.EQU EEARH=0x22
	.EQU SPSR=0x2D
	.EQU SPDR=0x2E
	.EQU SMCR=0x33
	.EQU MCUSR=0x34
	.EQU MCUCR=0x35
	.EQU WDTCSR=0x60
	.EQU UCSR0A=0xC0
	.EQU UDR0=0xC6
	.EQU RAMPZ=0x3B
	.EQU EIND=0x3C
	.EQU SPL=0x3D
	.EQU SPH=0x3E
	.EQU SREG=0x3F
	.EQU XMCRA=0x74
	.EQU XMCRB=0x75
	.EQU GPIOR0=0x1E

	.DEF R0X0=R0
	.DEF R0X1=R1
	.DEF R0X2=R2
	.DEF R0X3=R3
	.DEF R0X4=R4
	.DEF R0X5=R5
	.DEF R0X6=R6
	.DEF R0X7=R7
	.DEF R0X8=R8
	.DEF R0X9=R9
	.DEF R0XA=R10
	.DEF R0XB=R11
	.DEF R0XC=R12
	.DEF R0XD=R13
	.DEF R0XE=R14
	.DEF R0XF=R15
	.DEF R0X10=R16
	.DEF R0X11=R17
	.DEF R0X12=R18
	.DEF R0X13=R19
	.DEF R0X14=R20
	.DEF R0X15=R21
	.DEF R0X16=R22
	.DEF R0X17=R23
	.DEF R0X18=R24
	.DEF R0X19=R25
	.DEF R0X1A=R26
	.DEF R0X1B=R27
	.DEF R0X1C=R28
	.DEF R0X1D=R29
	.DEF R0X1E=R30
	.DEF R0X1F=R31

	.EQU __SRAM_START=0x0200
	.EQU __SRAM_END=0x21FF
	.EQU __DSTACK_SIZE=0x0800
	.EQU __HEAP_SIZE=0x0000
	.EQU __CLEAR_SRAM_SIZE=__SRAM_END-__SRAM_START+1

	.MACRO __CPD1N
	CPI  R30,LOW(@0)
	LDI  R26,HIGH(@0)
	CPC  R31,R26
	LDI  R26,BYTE3(@0)
	CPC  R22,R26
	LDI  R26,BYTE4(@0)
	CPC  R23,R26
	.ENDM

	.MACRO __CPD2N
	CPI  R26,LOW(@0)
	LDI  R30,HIGH(@0)
	CPC  R27,R30
	LDI  R30,BYTE3(@0)
	CPC  R24,R30
	LDI  R30,BYTE4(@0)
	CPC  R25,R30
	.ENDM

	.MACRO __CPWRR
	CP   R@0,R@2
	CPC  R@1,R@3
	.ENDM

	.MACRO __CPWRN
	CPI  R@0,LOW(@2)
	LDI  R30,HIGH(@2)
	CPC  R@1,R30
	.ENDM

	.MACRO __ADDB1MN
	SUBI R30,LOW(-@0-(@1))
	.ENDM

	.MACRO __ADDB2MN
	SUBI R26,LOW(-@0-(@1))
	.ENDM

	.MACRO __ADDW1MN
	SUBI R30,LOW(-@0-(@1))
	SBCI R31,HIGH(-@0-(@1))
	.ENDM

	.MACRO __ADDW2MN
	SUBI R26,LOW(-@0-(@1))
	SBCI R27,HIGH(-@0-(@1))
	.ENDM

	.MACRO __ADDW1FN
	SUBI R30,LOW(-2*@0-(@1))
	SBCI R31,HIGH(-2*@0-(@1))
	.ENDM

	.MACRO __ADDD1FN
	SUBI R30,LOW(-2*@0-(@1))
	SBCI R31,HIGH(-2*@0-(@1))
	SBCI R22,BYTE3(-2*@0-(@1))
	.ENDM

	.MACRO __ADDD1N
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	SBCI R22,BYTE3(-@0)
	SBCI R23,BYTE4(-@0)
	.ENDM

	.MACRO __ADDD2N
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	SBCI R24,BYTE3(-@0)
	SBCI R25,BYTE4(-@0)
	.ENDM

	.MACRO __SUBD1N
	SUBI R30,LOW(@0)
	SBCI R31,HIGH(@0)
	SBCI R22,BYTE3(@0)
	SBCI R23,BYTE4(@0)
	.ENDM

	.MACRO __SUBD2N
	SUBI R26,LOW(@0)
	SBCI R27,HIGH(@0)
	SBCI R24,BYTE3(@0)
	SBCI R25,BYTE4(@0)
	.ENDM

	.MACRO __ANDBMNN
	LDS  R30,@0+(@1)
	ANDI R30,LOW(@2)
	STS  @0+(@1),R30
	.ENDM

	.MACRO __ANDWMNN
	LDS  R30,@0+(@1)
	ANDI R30,LOW(@2)
	STS  @0+(@1),R30
	LDS  R30,@0+(@1)+1
	ANDI R30,HIGH(@2)
	STS  @0+(@1)+1,R30
	.ENDM

	.MACRO __ANDD1N
	ANDI R30,LOW(@0)
	ANDI R31,HIGH(@0)
	ANDI R22,BYTE3(@0)
	ANDI R23,BYTE4(@0)
	.ENDM

	.MACRO __ANDD2N
	ANDI R26,LOW(@0)
	ANDI R27,HIGH(@0)
	ANDI R24,BYTE3(@0)
	ANDI R25,BYTE4(@0)
	.ENDM

	.MACRO __ORBMNN
	LDS  R30,@0+(@1)
	ORI  R30,LOW(@2)
	STS  @0+(@1),R30
	.ENDM

	.MACRO __ORWMNN
	LDS  R30,@0+(@1)
	ORI  R30,LOW(@2)
	STS  @0+(@1),R30
	LDS  R30,@0+(@1)+1
	ORI  R30,HIGH(@2)
	STS  @0+(@1)+1,R30
	.ENDM

	.MACRO __ORD1N
	ORI  R30,LOW(@0)
	ORI  R31,HIGH(@0)
	ORI  R22,BYTE3(@0)
	ORI  R23,BYTE4(@0)
	.ENDM

	.MACRO __ORD2N
	ORI  R26,LOW(@0)
	ORI  R27,HIGH(@0)
	ORI  R24,BYTE3(@0)
	ORI  R25,BYTE4(@0)
	.ENDM

	.MACRO __DELAY_USB
	LDI  R24,LOW(@0)
__DELAY_USB_LOOP:
	DEC  R24
	BRNE __DELAY_USB_LOOP
	.ENDM

	.MACRO __DELAY_USW
	LDI  R24,LOW(@0)
	LDI  R25,HIGH(@0)
__DELAY_USW_LOOP:
	SBIW R24,1
	BRNE __DELAY_USW_LOOP
	.ENDM

	.MACRO __GETD1S
	LDD  R30,Y+@0
	LDD  R31,Y+@0+1
	LDD  R22,Y+@0+2
	LDD  R23,Y+@0+3
	.ENDM

	.MACRO __GETD2S
	LDD  R26,Y+@0
	LDD  R27,Y+@0+1
	LDD  R24,Y+@0+2
	LDD  R25,Y+@0+3
	.ENDM

	.MACRO __PUTD1S
	STD  Y+@0,R30
	STD  Y+@0+1,R31
	STD  Y+@0+2,R22
	STD  Y+@0+3,R23
	.ENDM

	.MACRO __PUTD2S
	STD  Y+@0,R26
	STD  Y+@0+1,R27
	STD  Y+@0+2,R24
	STD  Y+@0+3,R25
	.ENDM

	.MACRO __PUTDZ2
	STD  Z+@0,R26
	STD  Z+@0+1,R27
	STD  Z+@0+2,R24
	STD  Z+@0+3,R25
	.ENDM

	.MACRO __CLRD1S
	STD  Y+@0,R30
	STD  Y+@0+1,R30
	STD  Y+@0+2,R30
	STD  Y+@0+3,R30
	.ENDM

	.MACRO __POINTB1MN
	LDI  R30,LOW(@0+(@1))
	.ENDM

	.MACRO __POINTW1MN
	LDI  R30,LOW(@0+(@1))
	LDI  R31,HIGH(@0+(@1))
	.ENDM

	.MACRO __POINTD1M
	LDI  R30,LOW(@0)
	LDI  R31,HIGH(@0)
	LDI  R22,BYTE3(@0)
	LDI  R23,BYTE4(@0)
	.ENDM

	.MACRO __POINTW1FN
	LDI  R30,LOW(2*@0+(@1))
	LDI  R31,HIGH(2*@0+(@1))
	.ENDM

	.MACRO __POINTD1FN
	LDI  R30,LOW(2*@0+(@1))
	LDI  R31,HIGH(2*@0+(@1))
	LDI  R22,BYTE3(2*@0+(@1))
	LDI  R23,BYTE4(2*@0+(@1))
	.ENDM

	.MACRO __POINTB2MN
	LDI  R26,LOW(@0+(@1))
	.ENDM

	.MACRO __POINTW2MN
	LDI  R26,LOW(@0+(@1))
	LDI  R27,HIGH(@0+(@1))
	.ENDM

	.MACRO __POINTW2FN
	LDI  R26,LOW(2*@0+(@1))
	LDI  R27,HIGH(2*@0+(@1))
	.ENDM

	.MACRO __POINTD2FN
	LDI  R26,LOW(2*@0+(@1))
	LDI  R27,HIGH(2*@0+(@1))
	LDI  R24,BYTE3(2*@0+(@1))
	LDI  R25,BYTE4(2*@0+(@1))
	.ENDM

	.MACRO __POINTBRM
	LDI  R@0,LOW(@1)
	.ENDM

	.MACRO __POINTWRM
	LDI  R@0,LOW(@2)
	LDI  R@1,HIGH(@2)
	.ENDM

	.MACRO __POINTBRMN
	LDI  R@0,LOW(@1+(@2))
	.ENDM

	.MACRO __POINTWRMN
	LDI  R@0,LOW(@2+(@3))
	LDI  R@1,HIGH(@2+(@3))
	.ENDM

	.MACRO __POINTWRFN
	LDI  R@0,LOW(@2*2+(@3))
	LDI  R@1,HIGH(@2*2+(@3))
	.ENDM

	.MACRO __GETD1N
	LDI  R30,LOW(@0)
	LDI  R31,HIGH(@0)
	LDI  R22,BYTE3(@0)
	LDI  R23,BYTE4(@0)
	.ENDM

	.MACRO __GETD2N
	LDI  R26,LOW(@0)
	LDI  R27,HIGH(@0)
	LDI  R24,BYTE3(@0)
	LDI  R25,BYTE4(@0)
	.ENDM

	.MACRO __GETB1MN
	LDS  R30,@0+(@1)
	.ENDM

	.MACRO __GETB1HMN
	LDS  R31,@0+(@1)
	.ENDM

	.MACRO __GETW1MN
	LDS  R30,@0+(@1)
	LDS  R31,@0+(@1)+1
	.ENDM

	.MACRO __GETD1MN
	LDS  R30,@0+(@1)
	LDS  R31,@0+(@1)+1
	LDS  R22,@0+(@1)+2
	LDS  R23,@0+(@1)+3
	.ENDM

	.MACRO __GETBRMN
	LDS  R@0,@1+(@2)
	.ENDM

	.MACRO __GETWRMN
	LDS  R@0,@2+(@3)
	LDS  R@1,@2+(@3)+1
	.ENDM

	.MACRO __GETWRZ
	LDD  R@0,Z+@2
	LDD  R@1,Z+@2+1
	.ENDM

	.MACRO __GETD2Z
	LDD  R26,Z+@0
	LDD  R27,Z+@0+1
	LDD  R24,Z+@0+2
	LDD  R25,Z+@0+3
	.ENDM

	.MACRO __GETB2MN
	LDS  R26,@0+(@1)
	.ENDM

	.MACRO __GETW2MN
	LDS  R26,@0+(@1)
	LDS  R27,@0+(@1)+1
	.ENDM

	.MACRO __GETD2MN
	LDS  R26,@0+(@1)
	LDS  R27,@0+(@1)+1
	LDS  R24,@0+(@1)+2
	LDS  R25,@0+(@1)+3
	.ENDM

	.MACRO __PUTB1MN
	STS  @0+(@1),R30
	.ENDM

	.MACRO __PUTW1MN
	STS  @0+(@1),R30
	STS  @0+(@1)+1,R31
	.ENDM

	.MACRO __PUTD1MN
	STS  @0+(@1),R30
	STS  @0+(@1)+1,R31
	STS  @0+(@1)+2,R22
	STS  @0+(@1)+3,R23
	.ENDM

	.MACRO __PUTB1EN
	LDI  R26,LOW(@0+(@1))
	LDI  R27,HIGH(@0+(@1))
	CALL __EEPROMWRB
	.ENDM

	.MACRO __PUTW1EN
	LDI  R26,LOW(@0+(@1))
	LDI  R27,HIGH(@0+(@1))
	CALL __EEPROMWRW
	.ENDM

	.MACRO __PUTD1EN
	LDI  R26,LOW(@0+(@1))
	LDI  R27,HIGH(@0+(@1))
	CALL __EEPROMWRD
	.ENDM

	.MACRO __PUTBR0MN
	STS  @0+(@1),R0
	.ENDM

	.MACRO __PUTBMRN
	STS  @0+(@1),R@2
	.ENDM

	.MACRO __PUTWMRN
	STS  @0+(@1),R@2
	STS  @0+(@1)+1,R@3
	.ENDM

	.MACRO __PUTBZR
	STD  Z+@1,R@0
	.ENDM

	.MACRO __PUTWZR
	STD  Z+@2,R@0
	STD  Z+@2+1,R@1
	.ENDM

	.MACRO __GETW1R
	MOV  R30,R@0
	MOV  R31,R@1
	.ENDM

	.MACRO __GETW2R
	MOV  R26,R@0
	MOV  R27,R@1
	.ENDM

	.MACRO __GETWRN
	LDI  R@0,LOW(@2)
	LDI  R@1,HIGH(@2)
	.ENDM

	.MACRO __PUTW1R
	MOV  R@0,R30
	MOV  R@1,R31
	.ENDM

	.MACRO __PUTW2R
	MOV  R@0,R26
	MOV  R@1,R27
	.ENDM

	.MACRO __ADDWRN
	SUBI R@0,LOW(-@2)
	SBCI R@1,HIGH(-@2)
	.ENDM

	.MACRO __ADDWRR
	ADD  R@0,R@2
	ADC  R@1,R@3
	.ENDM

	.MACRO __SUBWRN
	SUBI R@0,LOW(@2)
	SBCI R@1,HIGH(@2)
	.ENDM

	.MACRO __SUBWRR
	SUB  R@0,R@2
	SBC  R@1,R@3
	.ENDM

	.MACRO __ANDWRN
	ANDI R@0,LOW(@2)
	ANDI R@1,HIGH(@2)
	.ENDM

	.MACRO __ANDWRR
	AND  R@0,R@2
	AND  R@1,R@3
	.ENDM

	.MACRO __ORWRN
	ORI  R@0,LOW(@2)
	ORI  R@1,HIGH(@2)
	.ENDM

	.MACRO __ORWRR
	OR   R@0,R@2
	OR   R@1,R@3
	.ENDM

	.MACRO __EORWRR
	EOR  R@0,R@2
	EOR  R@1,R@3
	.ENDM

	.MACRO __GETWRS
	LDD  R@0,Y+@2
	LDD  R@1,Y+@2+1
	.ENDM

	.MACRO __PUTBSR
	STD  Y+@1,R@0
	.ENDM

	.MACRO __PUTWSR
	STD  Y+@2,R@0
	STD  Y+@2+1,R@1
	.ENDM

	.MACRO __MOVEWRR
	MOV  R@0,R@2
	MOV  R@1,R@3
	.ENDM

	.MACRO __INWR
	IN   R@0,@2
	IN   R@1,@2+1
	.ENDM

	.MACRO __OUTWR
	OUT  @2+1,R@1
	OUT  @2,R@0
	.ENDM

	.MACRO __CALL1MN
	LDS  R30,@0+(@1)
	LDS  R31,@0+(@1)+1
	ICALL
	.ENDM

	.MACRO __CALL1FN
	LDI  R30,LOW(2*@0+(@1))
	LDI  R31,HIGH(2*@0+(@1))
	CALL __GETW1PF
	ICALL
	.ENDM

	.MACRO __CALL2EN
	PUSH R26
	PUSH R27
	LDI  R26,LOW(@0+(@1))
	LDI  R27,HIGH(@0+(@1))
	CALL __EEPROMRDW
	POP  R27
	POP  R26
	ICALL
	.ENDM

	.MACRO __CALL2EX
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	CALL __EEPROMRDD
	ICALL
	.ENDM

	.MACRO __GETW1STACK
	IN   R30,SPL
	IN   R31,SPH
	ADIW R30,@0+1
	LD   R0,Z+
	LD   R31,Z
	MOV  R30,R0
	.ENDM

	.MACRO __GETD1STACK
	IN   R30,SPL
	IN   R31,SPH
	ADIW R30,@0+1
	LD   R0,Z+
	LD   R1,Z+
	LD   R22,Z
	MOVW R30,R0
	.ENDM

	.MACRO __NBST
	BST  R@0,@1
	IN   R30,SREG
	LDI  R31,0x40
	EOR  R30,R31
	OUT  SREG,R30
	.ENDM


	.MACRO __PUTB1SN
	LDD  R26,Y+@0
	LDD  R27,Y+@0+1
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X,R30
	.ENDM

	.MACRO __PUTW1SN
	LDD  R26,Y+@0
	LDD  R27,Y+@0+1
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1SN
	LDD  R26,Y+@0
	LDD  R27,Y+@0+1
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	CALL __PUTDP1
	.ENDM

	.MACRO __PUTB1SNS
	LDD  R26,Y+@0
	LDD  R27,Y+@0+1
	ADIW R26,@1
	ST   X,R30
	.ENDM

	.MACRO __PUTW1SNS
	LDD  R26,Y+@0
	LDD  R27,Y+@0+1
	ADIW R26,@1
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1SNS
	LDD  R26,Y+@0
	LDD  R27,Y+@0+1
	ADIW R26,@1
	CALL __PUTDP1
	.ENDM

	.MACRO __PUTB1PMN
	LDS  R26,@0
	LDS  R27,@0+1
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X,R30
	.ENDM

	.MACRO __PUTW1PMN
	LDS  R26,@0
	LDS  R27,@0+1
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1PMN
	LDS  R26,@0
	LDS  R27,@0+1
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	CALL __PUTDP1
	.ENDM

	.MACRO __PUTB1PMNS
	LDS  R26,@0
	LDS  R27,@0+1
	ADIW R26,@1
	ST   X,R30
	.ENDM

	.MACRO __PUTW1PMNS
	LDS  R26,@0
	LDS  R27,@0+1
	ADIW R26,@1
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1PMNS
	LDS  R26,@0
	LDS  R27,@0+1
	ADIW R26,@1
	CALL __PUTDP1
	.ENDM

	.MACRO __PUTB1RN
	MOVW R26,R@0
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X,R30
	.ENDM

	.MACRO __PUTW1RN
	MOVW R26,R@0
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1RN
	MOVW R26,R@0
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	CALL __PUTDP1
	.ENDM

	.MACRO __PUTB1RNS
	MOVW R26,R@0
	ADIW R26,@1
	ST   X,R30
	.ENDM

	.MACRO __PUTW1RNS
	MOVW R26,R@0
	ADIW R26,@1
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1RNS
	MOVW R26,R@0
	ADIW R26,@1
	CALL __PUTDP1
	.ENDM

	.MACRO __PUTB1RON
	MOV  R26,R@0
	MOV  R27,R@1
	SUBI R26,LOW(-@2)
	SBCI R27,HIGH(-@2)
	ST   X,R30
	.ENDM

	.MACRO __PUTW1RON
	MOV  R26,R@0
	MOV  R27,R@1
	SUBI R26,LOW(-@2)
	SBCI R27,HIGH(-@2)
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1RON
	MOV  R26,R@0
	MOV  R27,R@1
	SUBI R26,LOW(-@2)
	SBCI R27,HIGH(-@2)
	CALL __PUTDP1
	.ENDM

	.MACRO __PUTB1RONS
	MOV  R26,R@0
	MOV  R27,R@1
	ADIW R26,@2
	ST   X,R30
	.ENDM

	.MACRO __PUTW1RONS
	MOV  R26,R@0
	MOV  R27,R@1
	ADIW R26,@2
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1RONS
	MOV  R26,R@0
	MOV  R27,R@1
	ADIW R26,@2
	CALL __PUTDP1
	.ENDM


	.MACRO __GETB1SX
	MOVW R30,R28
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	LD   R30,Z
	.ENDM

	.MACRO __GETB1HSX
	MOVW R30,R28
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	LD   R31,Z
	.ENDM

	.MACRO __GETW1SX
	MOVW R30,R28
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	LD   R0,Z+
	LD   R31,Z
	MOV  R30,R0
	.ENDM

	.MACRO __GETD1SX
	MOVW R30,R28
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	LD   R0,Z+
	LD   R1,Z+
	LD   R22,Z+
	LD   R23,Z
	MOVW R30,R0
	.ENDM

	.MACRO __GETB2SX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	LD   R26,X
	.ENDM

	.MACRO __GETW2SX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	LD   R0,X+
	LD   R27,X
	MOV  R26,R0
	.ENDM

	.MACRO __GETD2SX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	LD   R0,X+
	LD   R1,X+
	LD   R24,X+
	LD   R25,X
	MOVW R26,R0
	.ENDM

	.MACRO __GETBRSX
	MOVW R30,R28
	SUBI R30,LOW(-@1)
	SBCI R31,HIGH(-@1)
	LD   R@0,Z
	.ENDM

	.MACRO __GETWRSX
	MOVW R30,R28
	SUBI R30,LOW(-@2)
	SBCI R31,HIGH(-@2)
	LD   R@0,Z+
	LD   R@1,Z
	.ENDM

	.MACRO __GETBRSX2
	MOVW R26,R28
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	LD   R@0,X
	.ENDM

	.MACRO __GETWRSX2
	MOVW R26,R28
	SUBI R26,LOW(-@2)
	SBCI R27,HIGH(-@2)
	LD   R@0,X+
	LD   R@1,X
	.ENDM

	.MACRO __LSLW8SX
	MOVW R30,R28
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	LD   R31,Z
	CLR  R30
	.ENDM

	.MACRO __PUTB1SX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	ST   X,R30
	.ENDM

	.MACRO __PUTW1SX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1SX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	ST   X+,R30
	ST   X+,R31
	ST   X+,R22
	ST   X,R23
	.ENDM

	.MACRO __CLRW1SX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	ST   X+,R30
	ST   X,R30
	.ENDM

	.MACRO __CLRD1SX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	ST   X+,R30
	ST   X+,R30
	ST   X+,R30
	ST   X,R30
	.ENDM

	.MACRO __PUTB2SX
	MOVW R30,R28
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	ST   Z,R26
	.ENDM

	.MACRO __PUTW2SX
	MOVW R30,R28
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	ST   Z+,R26
	ST   Z,R27
	.ENDM

	.MACRO __PUTD2SX
	MOVW R30,R28
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	ST   Z+,R26
	ST   Z+,R27
	ST   Z+,R24
	ST   Z,R25
	.ENDM

	.MACRO __PUTBSRX
	MOVW R30,R28
	SUBI R30,LOW(-@1)
	SBCI R31,HIGH(-@1)
	ST   Z,R@0
	.ENDM

	.MACRO __PUTWSRX
	MOVW R30,R28
	SUBI R30,LOW(-@2)
	SBCI R31,HIGH(-@2)
	ST   Z+,R@0
	ST   Z,R@1
	.ENDM

	.MACRO __PUTB1SNX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	LD   R0,X+
	LD   R27,X
	MOV  R26,R0
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X,R30
	.ENDM

	.MACRO __PUTW1SNX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	LD   R0,X+
	LD   R27,X
	MOV  R26,R0
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1SNX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	LD   R0,X+
	LD   R27,X
	MOV  R26,R0
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X+,R30
	ST   X+,R31
	ST   X+,R22
	ST   X,R23
	.ENDM

	.MACRO __MULBRR
	MULS R@0,R@1
	MOVW R30,R0
	.ENDM

	.MACRO __MULBRRU
	MUL  R@0,R@1
	MOVW R30,R0
	.ENDM

	.MACRO __MULBRR0
	MULS R@0,R@1
	.ENDM

	.MACRO __MULBRRU0
	MUL  R@0,R@1
	.ENDM

	.MACRO __MULBNWRU
	LDI  R26,@2
	MUL  R26,R@0
	MOVW R30,R0
	MUL  R26,R@1
	ADD  R31,R0
	.ENDM

;NAME DEFINITIONS FOR GLOBAL VARIABLES ALLOCATED TO REGISTERS
	.DEF _file_ram=R3
	.DEF _file_ram_msb=R4
	.DEF _file_len=R5
	.DEF _file_len_msb=R6
	.DEF _c25_run=R8
	.DEF _c25_wait=R7
	.DEF _c25_dump=R10
	.DEF _c25_swap=R9
	.DEF _c25_write=R12
	.DEF _c25_break=R11
	.DEF _c25_dumpret=R13
	.DEF _c25_dumpret_msb=R14

;GPIOR0 INITIALIZATION VALUE
	.EQU __GPIOR0_INIT=0x00

	.CSEG
	.ORG 0x00

;START OF CODE MARKER
__START_OF_CODE:

;INTERRUPT VECTORS
	JMP  __RESET
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  _ext_int3_isr
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00

_c25_dump_prog:
	.DB  0x80,0xFF,0x27,0xFF,0x0,0x0,0x0,0x0
	.DB  0x0,0x0,0x0,0x0,0x7F,0x78,0x7E,0x79
	.DB  0xFF,0xC9,0x0,0x68,0x1,0x60,0x2,0x70
	.DB  0x3,0x71,0x4,0x72,0x5,0x73,0x6,0x74
	.DB  0x7,0x75,0x8,0x76,0x9,0x77,0xA,0xFD
	.DB  0x7F,0x0,0xB,0xFD,0x7E,0x0,0x88,0x55
	.DB  0x0,0xD0,0x90,0xFF,0x7,0xCB,0xA0,0x7A
	.DB  0x90,0x55,0x7,0xCB,0x90,0x54,0x0,0xD0
	.DB  0x82,0xFF,0x80,0x30,0x0,0xC8,0x7E,0x51
	.DB  0x7F,0x50,0x80,0xFF,0x3E,0xFF,0x0,0xC8
	.DB  0x4,0xCA,0x4,0x60,0x0,0xCE,0x1,0xD0
	.DB  0x0,0x0,0x1C,0xCE,0x80,0xFF,0x6,0xFF
	.DB  0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0
	.DB  0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0
	.DB  0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0
	.DB  0x0,0x0,0x0,0x0,0x0,0xCE,0x26,0xCE

;GLOBAL REGISTER VARIABLES INITIALIZATION
__REG_VARS:
	.DB  LOW(_ram_segment),HIGH(_ram_segment),0x0,0x0
	.DB  0x0,0x0,0x0,0x0
	.DB  0x0,0x0,0xFF,0xFF

_0x3:
	.DB  0xFF,0x80,0x0,0x10,0x0,0x0,0x0,0x0
	.DB  0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0
	.DB  0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0
	.DB  0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0
	.DB  0xD1,0x0,0x8,0x0,0x55,0x89,0xD8,0x1
	.DB  0x12,0x34,0x55,0x90,0x60,0x90,0x68,0x80
	.DB  0xFE,0x80,0x0,0x30,0x55,0x90,0x60,0x80
	.DB  0x36,0xA0,0x34,0xA0,0x35,0xA0,0x7F,0x2
	.DB  0xCA,0x0,0x48,0xA0,0x49,0xA0,0xCC,0x1
	.DB  0xFF,0x80,0x0,0x15,0x0,0x0,0x0,0x0
	.DB  0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0
	.DB  0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0
	.DB  0xF2,0x80,0x0,0x52,0x7F,0x3,0x70,0xA0
	.DB  0x72,0xA0,0xD0,0x0,0x80,0x0,0xD2,0x0
	.DB  0x80,0x0,0x72,0x80,0x3C,0x80,0xCF,0xA0
	.DB  0xCE,0x14,0x44,0xA0,0x45,0x90,0x55,0x98
	.DB  0xF1,0xFA,0x0,0x47,0x55,0xE8,0xFB,0x89
	.DB  0x0,0x39,0xFF,0x80,0x0,0x4C,0x55,0xD8
	.DB  0xFB,0x89,0x0,0x39,0x55,0x8A,0x55,0x99
	.DB  0x72,0x80,0x41,0x90,0x32,0x90,0x30,0x80
	.DB  0x7E,0x3,0xCE,0x26,0xCA,0x0,0xCE,0x26
_0x0:
	.DB  0x41,0x43,0x43,0x3D,0x25,0x30,0x34,0x58
	.DB  0x25,0x30,0x34,0x58,0x20,0x53,0x54,0x30
	.DB  0x3D,0x25,0x30,0x34,0x58,0x20,0x53,0x54
	.DB  0x31,0x3D,0x25,0x30,0x34,0x58,0x20,0x50
	.DB  0x43,0x3D,0x25,0x30,0x34,0x58,0xA,0xD
	.DB  0x0,0x41,0x52,0x30,0x3D,0x25,0x30,0x34
	.DB  0x58,0x20,0x41,0x52,0x31,0x3D,0x25,0x30
	.DB  0x34,0x58,0x20,0x41,0x52,0x32,0x3D,0x25
	.DB  0x30,0x34,0x58,0x20,0x41,0x52,0x33,0x3D
	.DB  0x25,0x30,0x34,0x58,0xA,0xD,0x0,0x41
	.DB  0x52,0x34,0x3D,0x25,0x30,0x34,0x58,0x20
	.DB  0x41,0x52,0x35,0x3D,0x25,0x30,0x34,0x58
	.DB  0x20,0x41,0x52,0x36,0x3D,0x25,0x30,0x34
	.DB  0x58,0x20,0x41,0x52,0x37,0x3D,0x25,0x30
	.DB  0x34,0x58,0xA,0xD,0x0,0x53,0x54,0x30
	.DB  0x3D,0x25,0x30,0x34,0x58,0x20,0x53,0x54
	.DB  0x31,0x3D,0x25,0x30,0x34,0x58,0x20,0x53
	.DB  0x54,0x32,0x3D,0x25,0x30,0x34,0x58,0x20
	.DB  0x53,0x54,0x33,0x3D,0x25,0x30,0x34,0x58
	.DB  0xA,0xD,0x0,0x53,0x54,0x34,0x3D,0x25
	.DB  0x30,0x34,0x58,0x20,0x53,0x54,0x35,0x3D
	.DB  0x25,0x30,0x34,0x58,0x20,0x53,0x54,0x36
	.DB  0x3D,0x25,0x30,0x34,0x58,0xA,0xD,0x0
	.DB  0x1B,0x5B,0x32,0x4A,0x0,0x1B,0x5B,0x48
	.DB  0x0,0x52,0x41,0x4D,0x20,0x63,0x6F,0x6E
	.DB  0x74,0x65,0x6E,0x74,0x20,0x28,0x66,0x69
	.DB  0x72,0x73,0x74,0x20,0x32,0x35,0x36,0x20
	.DB  0x77,0x6F,0x72,0x64,0x73,0x29,0x3A,0xA
	.DB  0xD,0xA,0xD,0x0,0x25,0x30,0x34,0x58
	.DB  0x20,0x0,0x1B,0x5B,0x33,0x32,0x3B,0x34
	.DB  0x30,0x6D,0x25,0x30,0x34,0x58,0x1B,0x5B
	.DB  0x30,0x6D,0x20,0x0,0x1B,0x5B,0x33,0x31
	.DB  0x3B,0x34,0x30,0x6D,0x74,0x6D,0x73,0x33
	.DB  0x32,0x30,0x63,0x32,0x35,0x20,0x73,0x74
	.DB  0x61,0x72,0x74,0x20,0x61,0x66,0x74,0x65
	.DB  0x72,0x20,0x72,0x65,0x73,0x65,0x74,0x1B
	.DB  0x5B,0x30,0x6D,0xA,0xD,0x0,0x1B,0x5B
	.DB  0x37,0x3B,0x30,0x48,0x72,0x64,0x20,0x25
	.DB  0x30,0x34,0x58,0x20,0x6F,0x6E,0x20,0x61
	.DB  0x64,0x64,0x72,0x20,0x25,0x30,0x34,0x58
	.DB  0xA,0xD,0x0,0x1B,0x5B,0x33,0x31,0x3B
	.DB  0x34,0x30,0x6D,0x77,0x72,0x20,0x25,0x30
	.DB  0x34,0x58,0x20,0x6F,0x6E,0x20,0x61,0x64
	.DB  0x64,0x72,0x20,0x25,0x30,0x34,0x58,0x1B
	.DB  0x5B,0x30,0x6D,0xA,0xD,0x0,0x1B,0x5B
	.DB  0x32,0x4B,0x25,0x63,0x25,0x63,0x0,0x1B
	.DB  0x5B,0x31,0x30,0x3B,0x30,0x48,0x43,0x79
	.DB  0x63,0x6C,0x65,0x3A,0x20,0x25,0x30,0x31
	.DB  0x33,0x6C,0x64,0x20,0x73,0x74,0x61,0x63
	.DB  0x6B,0x20,0x63,0x6F,0x6E,0x74,0x65,0x6E
	.DB  0x74,0x3A,0xA,0xD,0x0,0x1B,0x5B,0x33
	.DB  0x32,0x3B,0x34,0x30,0x6D,0x5B,0x25,0x30
	.DB  0x34,0x58,0x5D,0x1B,0x5B,0x30,0x6D,0x0
	.DB  0x20,0x25,0x30,0x34,0x58,0x20,0x0,0xA
	.DB  0x44,0x61,0x74,0x61,0x20,0x73,0x65,0x67
	.DB  0x20,0x63,0x6F,0x6E,0x74,0x65,0x6E,0x74
	.DB  0x3A,0xA,0xD,0x0,0x20,0x25,0x30,0x34
	.DB  0x58,0x0,0x25,0x64,0x20,0x62,0x79,0x74
	.DB  0x65,0x73,0x20,0x72,0x61,0x6D,0x20,0x63
	.DB  0x6F,0x6E,0x74,0x65,0x6E,0x74,0x20,0x72
	.DB  0x65,0x63,0x65,0x69,0x76,0x65,0x64,0x21
	.DB  0x21,0x21,0xA,0xD,0x0,0x73,0x68,0x69
	.DB  0x74,0x20,0x68,0x61,0x70,0x70,0x65,0x6E
	.DB  0x73,0x20,0x69,0x6E,0x20,0x66,0x69,0x6C
	.DB  0x65,0x20,0x72,0x65,0x63,0x65,0x69,0x76
	.DB  0x65,0x2E,0x2E,0x2E,0xA,0xD,0x0,0x64
	.DB  0x75,0x6D,0x70,0x20,0x6D,0x6F,0x64,0x65
	.DB  0x20,0x6E,0x6F,0x77,0x20,0x69,0x73,0x20
	.DB  0x0,0x4F,0x4E,0x0,0x4F,0x46,0x46,0x0
	.DB  0x53,0x65,0x6C,0x65,0x63,0x74,0x20,0x72
	.DB  0x75,0x6E,0x20,0x6D,0x6F,0x64,0x65,0x3A
	.DB  0x20,0x44,0x55,0x4D,0x50,0x20,0x72,0x65
	.DB  0x67,0x69,0x73,0x74,0x65,0x72,0x73,0x20
	.DB  0x28,0x64,0x29,0x20,0x6F,0x72,0x20,0x46
	.DB  0x41,0x53,0x54,0x20,0x28,0x61,0x6E,0x79
	.DB  0x6B,0x65,0x79,0x29,0x0,0x74,0x6D,0x73
	.DB  0x33,0x32,0x30,0x63,0x32,0x35,0x20,0x66
	.DB  0x61,0x73,0x74,0x20,0x72,0x75,0x6E,0x6E
	.DB  0x69,0x6E,0x67,0x20,0x6D,0x6F,0x64,0x65
	.DB  0x2C,0x20,0x70,0x72,0x65,0x73,0x73,0x20
	.DB  0x61,0x6E,0x79,0x20,0x6B,0x65,0x79,0x20
	.DB  0x74,0x6F,0x20,0x73,0x74,0x6F,0x70,0xA
	.DB  0xD,0x0,0x42,0x52,0x45,0x41,0x4B,0x21
	.DB  0x21,0x21,0x0

__GLOBAL_INI_TBL:
	.DW  0x0C
	.DW  0x03
	.DW  __REG_VARS*2

	.DW  0xA8
	.DW  _rawData
	.DW  _0x3*2

_0xFFFFFFFF:
	.DW  0

#define __GLOBAL_INI_TBL_PRESENT 1

__RESET:
	CLI
	CLR  R30
	OUT  EECR,R30

;INTERRUPT VECTORS ARE PLACED
;AT THE START OF FLASH
	LDI  R31,1
	OUT  MCUCR,R31
	OUT  MCUCR,R30
	STS  XMCRA,R30
	STS  XMCRB,R30

;CLEAR R2-R14
	LDI  R24,(14-2)+1
	LDI  R26,2
	CLR  R27
__CLEAR_REG:
	ST   X+,R30
	DEC  R24
	BRNE __CLEAR_REG

;CLEAR SRAM
	LDI  R24,LOW(__CLEAR_SRAM_SIZE)
	LDI  R25,HIGH(__CLEAR_SRAM_SIZE)
	LDI  R26,LOW(__SRAM_START)
	LDI  R27,HIGH(__SRAM_START)
__CLEAR_SRAM:
	ST   X+,R30
	SBIW R24,1
	BRNE __CLEAR_SRAM

;GLOBAL VARIABLES INITIALIZATION
	LDI  R30,LOW(__GLOBAL_INI_TBL*2)
	LDI  R31,HIGH(__GLOBAL_INI_TBL*2)
__GLOBAL_INI_NEXT:
	LPM  R24,Z+
	LPM  R25,Z+
	SBIW R24,0
	BREQ __GLOBAL_INI_END
	LPM  R26,Z+
	LPM  R27,Z+
	LPM  R0,Z+
	LPM  R1,Z+
	MOVW R22,R30
	MOVW R30,R0
__GLOBAL_INI_LOOP:
	LPM  R0,Z+
	ST   X+,R0
	SBIW R24,1
	BRNE __GLOBAL_INI_LOOP
	MOVW R30,R22
	RJMP __GLOBAL_INI_NEXT
__GLOBAL_INI_END:

	OUT  RAMPZ,R24

	OUT  EIND,R24

;GPIOR0 INITIALIZATION
	LDI  R30,__GPIOR0_INIT
	OUT  GPIOR0,R30

;HARDWARE STACK POINTER INITIALIZATION
	LDI  R30,LOW(__SRAM_END-__HEAP_SIZE)
	OUT  SPL,R30
	LDI  R30,HIGH(__SRAM_END-__HEAP_SIZE)
	OUT  SPH,R30

;DATA STACK POINTER INITIALIZATION
	LDI  R28,LOW(__SRAM_START+__DSTACK_SIZE)
	LDI  R29,HIGH(__SRAM_START+__DSTACK_SIZE)

	JMP  _main

	.ESEG
	.ORG 0

	.DSEG
	.ORG 0xA00

	.CSEG
;/*******************************************************
;This program was created by the
;CodeWizardAVR V3.12 Advanced
;Automatic Program Generator
;© Copyright 1998-2014 Pavel Haiduc, HP InfoTech s.r.l.
;http://www.hpinfotech.com
;
;Project :
;Version :
;Date    : 25.05.2026
;Author  :
;Company :
;Comments:
;
;
;Chip type               : ATmega2560
;Program type            : Application
;AVR Core Clock frequency: 16,000000 MHz
;Memory model            : Small
;External RAM size       : 0
;Data Stack size         : 2048
;*******************************************************/
;
;#include <mega2560.h>
	#ifndef __SLEEP_DEFINED__
	#define __SLEEP_DEFINED__
	.EQU __se_bit=0x01
	.EQU __sm_mask=0x0E
	.EQU __sm_powerdown=0x04
	.EQU __sm_powersave=0x06
	.EQU __sm_standby=0x0C
	.EQU __sm_ext_standby=0x0E
	.EQU __sm_adc_noise_red=0x02
	.SET power_ctrl_reg=smcr
	#endif
;#include <delay.h>
;#include <stdio.h>
;#include "BINARY.c"
;/* C:\Users\Standart\Documents\dosbox\telemark\source\BINARY.BIN (26.06.2026 17:50:50)
;   StartOffset(h): 00000000, EndOffset(h): 000000A7, Р”Р»РёРЅР°(h): 000000A8 */
;
;unsigned char rawData[168] = {
;	0xFF, 0x80, 0x00, 0x10, 0x00, 0x00, 0x00, 0x00,
;	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
;	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
;	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
;	0xD1, 0x00, 0x08, 0x00, 0x55, 0x89, 0xD8, 0x01,
;	0x12, 0x34, 0x55, 0x90, 0x60, 0x90, 0x68, 0x80,
;	0xFE, 0x80, 0x00, 0x30, 0x55, 0x90, 0x60, 0x80,
;	0x36, 0xA0, 0x34, 0xA0, 0x35, 0xA0, 0x7F, 0x02,
;	0xCA, 0x00, 0x48, 0xA0, 0x49, 0xA0, 0xCC, 0x01,
;	0xFF, 0x80, 0x00, 0x15, 0x00, 0x00, 0x00, 0x00,
;	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
;	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
;	0xF2, 0x80, 0x00, 0x52, 0x7F, 0x03, 0x70, 0xA0,
;	0x72, 0xA0, 0xD0, 0x00, 0x80, 0x00, 0xD2, 0x00,
;	0x80, 0x00, 0x72, 0x80, 0x3C, 0x80, 0xCF, 0xA0,
;	0xCE, 0x14, 0x44, 0xA0, 0x45, 0x90, 0x55, 0x98,
;	0xF1, 0xFA, 0x00, 0x47, 0x55, 0xE8, 0xFB, 0x89,
;	0x00, 0x39, 0xFF, 0x80, 0x00, 0x4C, 0x55, 0xD8,
;	0xFB, 0x89, 0x00, 0x39, 0x55, 0x8A, 0x55, 0x99,
;	0x72, 0x80, 0x41, 0x90, 0x32, 0x90, 0x30, 0x80,
;	0x7E, 0x03, 0xCE, 0x26, 0xCA, 0x00, 0xCE, 0x26
;};

	.DSEG
;
;int ram_segment[2048];
;#include "kermit.c"
;//#include <avr/io.h>
;//#include <string.h>
;// честно признаюсь, это навайбкодил, потому что лень
;
;#define MARK 0x01       // Символ SOH (Ctrl+A) - начало пакета Kermit
;#define MAX_RAM 4096    // Максимальный размер ОЗУ для файла
;char *file_ram=(char*)ram_segment;
;int file_len = 0;
;
;// Ожидание байта с таймаутом (адаптируйте под ваш таймер/UART)
;int uart_getc_timeout(void)
; 0000 001E {

	.CSEG
_uart_getc_timeout:
; .FSTART _uart_getc_timeout
;long timeout = 2000000; // Примерный программный таймаут
;while (!(UCSR0A & (1 << RXC0)))
	SBIW R28,4
	LDI  R30,LOW(128)
	ST   Y,R30
	LDI  R30,LOW(132)
	STD  Y+1,R30
	LDI  R30,LOW(30)
	STD  Y+2,R30
	LDI  R30,LOW(0)
	STD  Y+3,R30
;	timeout -> Y+0
_0x4:
	LDS  R30,192
	ANDI R30,LOW(0x80)
	BREQ PC+3
	JMP _0x6
;    {
;    if (--timeout == 0) return -1;
	CALL __GETD1S0
	SBIW R30,1
	SBCI R22,0
	SBCI R23,0
	CALL __PUTD1S0
	BREQ PC+3
	JMP _0x7
	LDI  R30,LOW(65535)
	LDI  R31,HIGH(65535)
	ADIW R28,4
	RET
;    }
_0x7:
	RJMP _0x4
_0x6:
;return UDR0;
	LDS  R30,198
	LDI  R31,0
	ADIW R28,4
	RET
;}
; .FEND
;
;
;// Функция отправки правильного ACK-пакета с честной чексуммой
;void send_kermit_ack(char seq)
;{
_send_kermit_ack:
; .FSTART _send_kermit_ack
;char len_char = 3 + 32; // Длина = 3 (поля SEQ, TYPE, DATA) + смещение 32
;char type = 'Y';           // 'Y' означает ACK
;
;// Считаем чексумму по стандарту Kermit:
;// Суммируются все символы от LEN до конца данных (в ACK данных нет, только LEN, SEQ, TYPE)
;int sum = len_char + seq + type;
;
;// Специфический алгоритм свертки Kermit для 1-байтовой чексуммы
;int chk = (sum + ((sum & 0xC0) >> 6)) & 0x3F;
;char chk_char = chk + 32;  // Переводим в печатный ASCII
;
;// Отправляем пакет в линию
;putchar(MARK);
	ST   -Y,R26
	SBIW R28,1
	CALL __SAVELOCR6
;	seq -> Y+7
;	len_char -> R17
;	type -> R16
;	sum -> R18,R19
;	chk -> R20,R21
;	chk_char -> Y+6
	LDI  R17,35
	LDI  R16,89
	MOV  R26,R17
	CLR  R27
	LDD  R30,Y+7
	LDI  R31,0
	ADD  R26,R30
	ADC  R27,R31
	MOV  R30,R16
	LDI  R31,0
	ADD  R30,R26
	ADC  R31,R27
	MOVW R18,R30
	ANDI R30,LOW(0xC0)
	ANDI R31,HIGH(0xC0)
	CALL __ASRW2
	CALL __ASRW4
	ADD  R30,R18
	ADC  R31,R19
	ANDI R30,LOW(0x3F)
	ANDI R31,HIGH(0x3F)
	MOVW R20,R30
	SUBI R30,-LOW(32)
	STD  Y+6,R30
	LDI  R26,LOW(1)
	CALL _putchar
;putchar(len_char);
	MOV  R26,R17
	CALL _putchar
;putchar(seq);
	LDD  R26,Y+7
	CALL _putchar
;putchar(type);
	MOV  R26,R16
	CALL _putchar
;putchar(chk_char);
	LDD  R26,Y+6
	CALL _putchar
;}
	CALL __LOADLOCR6
	ADIW R28,8
	RET
; .FEND
;
;
;// Ультра-компактный приемник Kermit с поддержкой TeraTerm
;char kermit_receive(void) {
_kermit_receive:
; .FSTART _kermit_receive
;char pkt[100];
;int ch=MARK;
;int len_char;
;int len;
;char i;
;char b;
;char seq;
;char type;
;char d_len;
;char byte;
;char init=0;
;
;file_len = 0;
	SBIW R28,63
	SBIW R28,44
	LDI  R30,LOW(0)
	ST   Y,R30
	CALL __SAVELOCR6
;	pkt -> Y+13
;	ch -> R16,R17
;	len_char -> R18,R19
;	len -> R20,R21
;	i -> Y+12
;	b -> Y+11
;	seq -> Y+10
;	type -> Y+9
;	d_len -> Y+8
;	byte -> Y+7
;	init -> Y+6
	__GETWRN 16,17,1
	CLR  R5
	CLR  R6
;
;while (1)
_0x8:
;    {
;    if(init) ch = uart_getc_timeout();
	LDD  R30,Y+6
	CPI  R30,0
	BRNE PC+3
	JMP _0xB
	CALL _uart_getc_timeout
	MOVW R16,R30
;    else init=1;
	RJMP _0xC
_0xB:
	LDI  R30,LOW(1)
	STD  Y+6,R30
;    if (ch == -1) return 0; // Выход по таймауту
_0xC:
	LDI  R30,LOW(65535)
	LDI  R31,HIGH(65535)
	CP   R30,R16
	CPC  R31,R17
	BREQ PC+3
	JMP _0xD
	LDI  R30,LOW(0)
	CALL __LOADLOCR6
	ADIW R28,63
	ADIW R28,50
	RET
;    if (ch != MARK) continue;
_0xD:
	LDI  R30,LOW(1)
	LDI  R31,HIGH(1)
	CP   R30,R16
	CPC  R31,R17
	BRNE PC+3
	JMP _0xE
	RJMP _0x8
;
;    len_char = uart_getc_timeout();
_0xE:
	CALL _uart_getc_timeout
	MOVW R18,R30
;    if (len_char == -1) return 0;
	LDI  R30,LOW(65535)
	LDI  R31,HIGH(65535)
	CP   R30,R18
	CPC  R31,R19
	BREQ PC+3
	JMP _0xF
	LDI  R30,LOW(0)
	CALL __LOADLOCR6
	ADIW R28,63
	ADIW R28,50
	RET
;    len = len_char - 32;
_0xF:
	MOVW R30,R18
	SBIW R30,32
	MOVW R20,R30
;
;    // Защита от переполнения локального буфера пакета
;    if (len > 95) len = 95;
	__CPWRN 20,21,96
	BRGE PC+3
	JMP _0x10
	__GETWRN 20,21,95
;
;    for (i = 0; i < len; i++)
_0x10:
	LDI  R30,LOW(0)
	STD  Y+12,R30
_0x12:
	MOVW R30,R20
	LDD  R26,Y+12
	LDI  R27,0
	CP   R26,R30
	CPC  R27,R31
	BRLT PC+3
	JMP _0x13
;        {
;        b = uart_getc_timeout();
	CALL _uart_getc_timeout
	STD  Y+11,R30
;        if (b == -1) return 0;
	LDD  R26,Y+11
	LDI  R30,LOW(255)
	LDI  R27,0
	SER  R31
	CP   R30,R26
	CPC  R31,R27
	BREQ PC+3
	JMP _0x14
	LDI  R30,LOW(0)
	CALL __LOADLOCR6
	ADIW R28,63
	ADIW R28,50
	RET
;        pkt[i] = b;
_0x14:
	LDD  R30,Y+12
	LDI  R31,0
	MOVW R26,R28
	ADIW R26,13
	ADD  R30,R26
	ADC  R31,R27
	LDD  R26,Y+11
	STD  Z+0,R26
;        };
_0x11:
	LDD  R30,Y+12
	SUBI R30,-LOW(1)
	STD  Y+12,R30
	RJMP _0x12
_0x13:
;
;    seq = pkt[0];
	LDD  R30,Y+13
	STD  Y+10,R30
;    type = pkt[1];
	LDD  R30,Y+14
	STD  Y+9,R30
;    d_len = len - 3;
	MOV  R30,R20
	SUBI R30,LOW(3)
	STD  Y+8,R30
;
;    if (type == 'S')
	LDD  R26,Y+9
	CPI  R26,LOW(0x53)
	BREQ PC+3
	JMP _0x15
;        {
;        // Инициализация связи — отвечаем правильным ACK
;        send_kermit_ack(seq);
	LDD  R26,Y+10
	CALL _send_kermit_ack
;        }
;    else if (type == 'D')
	RJMP _0x16
_0x15:
	LDD  R26,Y+9
	CPI  R26,LOW(0x44)
	BREQ PC+3
	JMP _0x17
;        {
;        // Данные файла — разэкранируем и пишем в ОЗУ
;        for (i = 2; i < 2 + d_len; i++)
	LDI  R30,LOW(2)
	STD  Y+12,R30
_0x19:
	LDD  R30,Y+8
	LDI  R31,0
	ADIW R30,2
	LDD  R26,Y+12
	LDI  R27,0
	CP   R26,R30
	CPC  R27,R31
	BRLT PC+3
	JMP _0x1A
;            {
;            byte = pkt[i];
	LDD  R30,Y+12
	LDI  R31,0
	MOVW R26,R28
	ADIW R26,13
	ADD  R26,R30
	ADC  R27,R31
	LD   R30,X
	STD  Y+7,R30
;            if (byte == '#')
	LDD  R26,Y+7
	CPI  R26,LOW(0x23)
	BREQ PC+3
	JMP _0x1B
;                {
;                i++;
	LDD  R30,Y+12
	SUBI R30,-LOW(1)
	STD  Y+12,R30
;                byte = pkt[i];
	LDI  R31,0
	MOVW R26,R28
	ADIW R26,13
	ADD  R26,R30
	ADC  R27,R31
	LD   R30,X
	STD  Y+7,R30
;                if (byte!='#') byte = byte ^ 0x40; // а тут нейронка сделала ошибку, исправил
	LDD  R26,Y+7
	CPI  R26,LOW(0x23)
	BRNE PC+3
	JMP _0x1C
	LDI  R30,LOW(64)
	EOR  R30,R26
	STD  Y+7,R30
;                // в логику они пока умеют не настолько хорошо
;                };
_0x1C:
_0x1B:
;            if (file_len < MAX_RAM)
	LDI  R30,LOW(4096)
	LDI  R31,HIGH(4096)
	CP   R5,R30
	CPC  R6,R31
	BRLT PC+3
	JMP _0x1D
;                {
;                file_ram[(file_len++)^1] = byte;
	__GETW1R 5,6
	ADIW R30,1
	__PUTW1R 5,6
	SBIW R30,1
	LDI  R26,LOW(1)
	LDI  R27,HIGH(1)
	EOR  R30,R26
	EOR  R31,R27
	ADD  R30,R3
	ADC  R31,R4
	LDD  R26,Y+7
	STD  Z+0,R26
;                }
;            else
	RJMP _0x1E
_0x1D:
;                {
;                return 0; // Переполнение RAM
	LDI  R30,LOW(0)
	CALL __LOADLOCR6
	ADIW R28,63
	ADIW R28,50
	RET
;                };
_0x1E:
;            };
_0x18:
	LDD  R30,Y+12
	SUBI R30,-LOW(1)
	STD  Y+12,R30
	RJMP _0x19
_0x1A:
;        send_kermit_ack(seq); // Подтверждаем блок данных
	LDD  R26,Y+10
	CALL _send_kermit_ack
;        }
;    else if (type == 'Z')
	RJMP _0x1F
_0x17:
	LDD  R26,Y+9
	CPI  R26,LOW(0x5A)
	BREQ PC+3
	JMP _0x20
;        {
;        // Конец файла (EOF) — TeraTerm ждет этот ACK больше всего!
;        send_kermit_ack(seq);
	LDD  R26,Y+10
	CALL _send_kermit_ack
;        // Не выходим сразу, так как следом пойдет пакет 'B'
;        }
;    else if (type == 'B')
	RJMP _0x21
_0x20:
	LDD  R26,Y+9
	CPI  R26,LOW(0x42)
	BREQ PC+3
	JMP _0x22
;        {
;        // Конец сессии передачи (Break)
;        send_kermit_ack(seq); // Отвечаем ACK на 'B'
	LDD  R26,Y+10
	CALL _send_kermit_ack
;        return 1; // Все пакеты приняты, Tera Term успешно закроет окно!
	LDI  R30,LOW(1)
	CALL __LOADLOCR6
	ADIW R28,63
	ADIW R28,50
	RET
;        }
;    else
_0x22:
;        {
;        // На любой другой неизвестный пакет (например, 'A' - атрибуты) тоже отвечаем ACK
;        send_kermit_ack(seq);
	LDD  R26,Y+10
	CALL _send_kermit_ack
;        };
_0x23:
_0x21:
_0x1F:
_0x16:
;    };
	RJMP _0x8
_0xA:
;}
	CALL __LOADLOCR6
	ADIW R28,63
	ADIW R28,50
	RET
; .FEND
;
;char c25_run=0; // признак непрерывного исполнения прерывания
;char c25_wait=0; // признак, что прерывание остановило работу процессора
;char c25_dump=0; // признак, что мы в шаговом режиме и процу поднято прерывание
;char c25_swap=0; // признак что мы переключились на альтернативную память
;char c25_write=0; // признак что произошла запись, информация об этом в wradd и wrdat
;char c25_break=0;
;
;int c25_dumpret=0xFFFF;
;int c25_addr=0;
;int c25_wradd=0;
;int c25_wrdat=0;
;int c25_datrd=0;
;
;long c25_cycle=0;
;
;flash int c25_dump_prog[64] = {
;	0xFF80, 0xFF27, 0x0000, 0x0000,
;	0x0000, 0x0000, 0x787F, 0x797E,
;	0xC9FF, 0x6800, 0x6001, 0x7002,
;	0x7103, 0x7204, 0x7305, 0x7406,
;	0x7507, 0x7608, 0x7709, 0xFD0A,
;	0x007F, 0xFD0B, 0x007E, 0x5588,
;	0xD000, 0xFF90, 0xCB07, 0x7AA0,
;	0x5590, 0xCB07, 0x5490, 0xD000,
;	0xFF82, 0x3080, 0xC800, 0x517E,
;	0x507F, 0xFF80, 0xFF3E, 0xC800,
;	0xCA04, 0x6004, 0xCE00, 0xD001,
;	0x0000, 0xCE1C, 0xFF80, 0xFF06,
;	0x0000, 0x0000, 0x0000, 0x0000,
;	0x0000, 0x0000, 0x0000, 0x0000,
;	0x0000, 0x0000, 0x0000, 0x0000,
;	0x0000, 0x0000, 0xCE00, 0xCE26
;};
;int c25_dump_data[32];
;
;
;// External Interrupt 3 service routine
;interrupt [EXT_INT3] void ext_int3_isr(void)
; 0000 0046 {
_ext_int3_isr:
; .FSTART _ext_int3_isr
	ST   -Y,R0
	ST   -Y,R1
	ST   -Y,R15
	ST   -Y,R22
	ST   -Y,R23
	ST   -Y,R24
	ST   -Y,R25
	ST   -Y,R26
	ST   -Y,R27
	ST   -Y,R30
	ST   -Y,R31
	IN   R30,SREG
	ST   -Y,R30
; 0000 0047 int temp_word;
; 0000 0048 // адрес на шине
; 0000 0049 c25_addr=PINA&0x00FF;
	ST   -Y,R17
	ST   -Y,R16
;	temp_word -> R16,R17
	IN   R30,0x0
	LDI  R31,0
	STS  _c25_addr,R30
	STS  _c25_addr+1,R31
; 0000 004A c25_addr|=PINC<<8;
	IN   R30,0x6
	MOV  R31,R30
	LDI  R30,0
	LDS  R26,_c25_addr
	LDS  R27,_c25_addr+1
	OR   R30,R26
	OR   R31,R27
	STS  _c25_addr,R30
	STS  _c25_addr+1,R31
; 0000 004B if(c25_dump)
	TST  R10
	BRNE PC+3
	JMP _0x24
; 0000 004C     {
; 0000 004D     c25_run=0;
	CLR  R8
; 0000 004E     if(c25_addr==0x0006)
	LDS  R26,_c25_addr
	LDS  R27,_c25_addr+1
	SBIW R26,6
	BREQ PC+3
	JMP _0x25
; 0000 004F         {
; 0000 0050         // проц прыгнул на вектор прерывания
; 0000 0051         PORTB.3=1; // снимаем сигнал прерывания
	SBI  0x5,3
; 0000 0052         c25_swap=1; // подменяем память
	LDI  R30,LOW(1)
	MOV  R9,R30
; 0000 0053         };
_0x25:
; 0000 0054     if(c25_addr==c25_dumpret && c25_swap==0)
	LDS  R26,_c25_addr
	LDS  R27,_c25_addr+1
	CP   R13,R26
	CPC  R14,R27
	BREQ PC+3
	JMP _0x29
	TST  R9
	BREQ PC+3
	JMP _0x29
	RJMP _0x2A
_0x29:
	RJMP _0x28
_0x2A:
; 0000 0055         {
; 0000 0056         // проц читает первую инструкцию по адресу возврата
; 0000 0057         c25_dump=0;
	CLR  R10
; 0000 0058         ++c25_cycle;
	LDI  R26,LOW(_c25_cycle)
	LDI  R27,HIGH(_c25_cycle)
	CALL __GETD1P_INC
	__SUBD1N -1
	CALL __PUTDP1_DEC
; 0000 0059         };
_0x28:
; 0000 005A     };
_0x24:
; 0000 005B if(c25_swap)
	TST  R9
	BRNE PC+3
	JMP _0x2B
; 0000 005C     {
; 0000 005D     if(PINL&0x80) // проц читает данные
	LDS  R30,265
	ANDI R30,LOW(0x80)
	BRNE PC+3
	JMP _0x2C
; 0000 005E         {
; 0000 005F         PORTB.0=0;
	CBI  0x5,0
; 0000 0060         if((c25_addr&0x00FF)<0x80) temp_word=c25_dump_prog[c25_addr&0x00FF];
	LDS  R30,_c25_addr
	LDS  R31,_c25_addr+1
	ANDI R31,HIGH(0xFF)
	CPI  R30,LOW(0x80)
	LDI  R26,HIGH(0x80)
	CPC  R31,R26
	BRLT PC+3
	JMP _0x2F
	LDS  R30,_c25_addr
	LDS  R31,_c25_addr+1
	ANDI R31,HIGH(0xFF)
	LDI  R26,LOW(_c25_dump_prog*2)
	LDI  R27,HIGH(_c25_dump_prog*2)
	LSL  R30
	ROL  R31
	ADD  R30,R26
	ADC  R31,R27
	CALL __GETW1PF
	MOVW R16,R30
; 0000 0061         else temp_word=c25_dump_data[c25_addr&0x001F];
	RJMP _0x30
_0x2F:
	LDS  R30,_c25_addr
	LDS  R31,_c25_addr+1
	ANDI R30,LOW(0x1F)
	ANDI R31,HIGH(0x1F)
	LDI  R26,LOW(_c25_dump_data)
	LDI  R27,HIGH(_c25_dump_data)
	LSL  R30
	ROL  R31
	ADD  R26,R30
	ADC  R27,R31
	LD   R16,X+
	LD   R17,X
; 0000 0062         PORTK=temp_word&0x00FF;
_0x30:
	MOV  R30,R16
	STS  264,R30
; 0000 0063         DDRK=0xFF;
	LDI  R30,LOW(255)
	STS  263,R30
; 0000 0064         PORTF=(temp_word>>8)&0x00FF;
	MOVW R30,R16
	CALL __ASRW8
	OUT  0x11,R30
; 0000 0065         DDRF=0xFF;
	LDI  R30,LOW(255)
	OUT  0x10,R30
; 0000 0066         PORTB.1=0;
	CBI  0x5,1
; 0000 0067         //c25_datrd=temp_word;
; 0000 0068         if(c25_addr==0xFF3F)
	LDS  R26,_c25_addr
	LDS  R27,_c25_addr+1
	CPI  R26,LOW(0xFF3F)
	LDI  R30,HIGH(0xFF3F)
	CPC  R27,R30
	BREQ PC+3
	JMP _0x33
; 0000 0069             {
; 0000 006A             c25_dumpret=c25_dump_data[16]; // адрес возврата с вершины стека, по нему будем определять момент перехода в ...
	__GETWRMN 13,14,_c25_dump_data,32
; 0000 006B             c25_swap=0;
	CLR  R9
; 0000 006C             printf("ACC=%04X%04X ST0=%04X ST1=%04X PC=%04X\xa\xd", c25_dump_data[0], c25_dump_data[1], c25_dump_data[10] ...
	__POINTW1FN _0x0,0
	ST   -Y,R31
	ST   -Y,R30
	LDS  R30,_c25_dump_data
	LDS  R31,_c25_dump_data+1
	CALL __CWD1
	CALL __PUTPARD1
	__GETW1MN _c25_dump_data,2
	CALL __CWD1
	CALL __PUTPARD1
	__GETW1MN _c25_dump_data,20
	CALL __CWD1
	CALL __PUTPARD1
	__GETW1MN _c25_dump_data,22
	CALL __CWD1
	CALL __PUTPARD1
	__GETW1MN _c25_dump_data,32
	CALL __CWD1
	CALL __PUTPARD1
	LDI  R24,20
	CALL _printf
	ADIW R28,22
; 0000 006D             printf("AR0=%04X AR1=%04X AR2=%04X AR3=%04X\xa\xd", c25_dump_data[2], c25_dump_data[3], c25_dump_data[4], c2 ...
	__POINTW1FN _0x0,41
	ST   -Y,R31
	ST   -Y,R30
	__GETW1MN _c25_dump_data,4
	CALL __CWD1
	CALL __PUTPARD1
	__GETW1MN _c25_dump_data,6
	CALL __CWD1
	CALL __PUTPARD1
	__GETW1MN _c25_dump_data,8
	CALL __CWD1
	CALL __PUTPARD1
	__GETW1MN _c25_dump_data,10
	CALL __CWD1
	CALL __PUTPARD1
	LDI  R24,16
	CALL _printf
	ADIW R28,18
; 0000 006E             printf("AR4=%04X AR5=%04X AR6=%04X AR7=%04X\xa\xd", c25_dump_data[6], c25_dump_data[7], c25_dump_data[8], c2 ...
	__POINTW1FN _0x0,79
	ST   -Y,R31
	ST   -Y,R30
	__GETW1MN _c25_dump_data,12
	CALL __CWD1
	CALL __PUTPARD1
	__GETW1MN _c25_dump_data,14
	CALL __CWD1
	CALL __PUTPARD1
	__GETW1MN _c25_dump_data,16
	CALL __CWD1
	CALL __PUTPARD1
	__GETW1MN _c25_dump_data,18
	CALL __CWD1
	CALL __PUTPARD1
	LDI  R24,16
	CALL _printf
	ADIW R28,18
; 0000 006F             printf("ST0=%04X ST1=%04X ST2=%04X ST3=%04X\xa\xd", c25_dump_data[17], c25_dump_data[18], c25_dump_data[19], ...
	__POINTW1FN _0x0,117
	ST   -Y,R31
	ST   -Y,R30
	__GETW1MN _c25_dump_data,34
	CALL __CWD1
	CALL __PUTPARD1
	__GETW1MN _c25_dump_data,36
	CALL __CWD1
	CALL __PUTPARD1
	__GETW1MN _c25_dump_data,38
	CALL __CWD1
	CALL __PUTPARD1
	__GETW1MN _c25_dump_data,40
	CALL __CWD1
	CALL __PUTPARD1
	LDI  R24,16
	CALL _printf
	ADIW R28,18
; 0000 0070             printf("ST4=%04X ST5=%04X ST6=%04X\xa\xd", c25_dump_data[21], c25_dump_data[22], c25_dump_data[23]);
	__POINTW1FN _0x0,155
	ST   -Y,R31
	ST   -Y,R30
	__GETW1MN _c25_dump_data,42
	CALL __CWD1
	CALL __PUTPARD1
	__GETW1MN _c25_dump_data,44
	CALL __CWD1
	CALL __PUTPARD1
	__GETW1MN _c25_dump_data,46
	CALL __CWD1
	CALL __PUTPARD1
	LDI  R24,12
	CALL _printf
	ADIW R28,14
; 0000 0071             };
_0x33:
; 0000 0072         }
; 0000 0073     else // проц выдаёт данные
	RJMP _0x34
_0x2C:
; 0000 0074         {
; 0000 0075         PORTB.0=1;
	SBI  0x5,0
; 0000 0076         DDRK=0x00;
	LDI  R30,LOW(0)
	STS  263,R30
; 0000 0077         PORTK=0xFF;
	LDI  R30,LOW(255)
	STS  264,R30
; 0000 0078         DDRF=0x00;
	LDI  R30,LOW(0)
	OUT  0x10,R30
; 0000 0079         PORTF=0xFF;
	LDI  R30,LOW(255)
	OUT  0x11,R30
; 0000 007A         PORTB.1=0;
	CBI  0x5,1
; 0000 007B         delay_us(1);
	__DELAY_USB 5
; 0000 007C         temp_word=PINK&0x00FF;
	LDS  R30,262
	LDI  R31,0
	ANDI R31,HIGH(0xFF)
	MOVW R16,R30
; 0000 007D         temp_word|=((int)PINF<<8)&0xFF00;
	IN   R30,0xF
	MOV  R31,R30
	LDI  R30,0
	__ORWRR 16,17,30,31
; 0000 007E         c25_dump_data[c25_addr&0x001F]=temp_word;
	LDS  R30,_c25_addr
	LDS  R31,_c25_addr+1
	ANDI R30,LOW(0x1F)
	ANDI R31,HIGH(0x1F)
	LDI  R26,LOW(_c25_dump_data)
	LDI  R27,HIGH(_c25_dump_data)
	LSL  R30
	ROL  R31
	ADD  R30,R26
	ADC  R31,R27
	ST   Z,R16
	STD  Z+1,R17
; 0000 007F         //c25_wrdat=temp_word;
; 0000 0080         };
_0x34:
; 0000 0081     }
; 0000 0082 else
	RJMP _0x39
_0x2B:
; 0000 0083     {
; 0000 0084     // выбор направления данных
; 0000 0085     if(PINL&0x80) // проц читает данные
	LDS  R30,265
	ANDI R30,LOW(0x80)
	BRNE PC+3
	JMP _0x3A
; 0000 0086         {
; 0000 0087         PORTB.0=0;
	CBI  0x5,0
; 0000 0088         temp_word=ram_segment[c25_addr&0x07FF];
	LDS  R30,_c25_addr
	LDS  R31,_c25_addr+1
	ANDI R31,HIGH(0x7FF)
	LDI  R26,LOW(_ram_segment)
	LDI  R27,HIGH(_ram_segment)
	LSL  R30
	ROL  R31
	ADD  R26,R30
	ADC  R27,R31
	LD   R16,X+
	LD   R17,X
; 0000 0089         PORTK=temp_word&0x00FF;
	MOV  R30,R16
	STS  264,R30
; 0000 008A         DDRK=0xFF;
	LDI  R30,LOW(255)
	STS  263,R30
; 0000 008B         PORTF=(temp_word>>8)&0x00FF;
	MOVW R30,R16
	CALL __ASRW8
	OUT  0x11,R30
; 0000 008C         DDRF=0xFF;
	LDI  R30,LOW(255)
	OUT  0x10,R30
; 0000 008D         PORTB.1=0;
	CBI  0x5,1
; 0000 008E         c25_datrd=temp_word;
	__PUTWMRN _c25_datrd,0,16,17
; 0000 008F         }
; 0000 0090     else // проц выдаёт данные
	RJMP _0x3F
_0x3A:
; 0000 0091         {
; 0000 0092         PORTB.0=1;
	SBI  0x5,0
; 0000 0093         DDRK=0x00;
	LDI  R30,LOW(0)
	STS  263,R30
; 0000 0094         PORTK=0xFF;
	LDI  R30,LOW(255)
	STS  264,R30
; 0000 0095         DDRF=0x00;
	LDI  R30,LOW(0)
	OUT  0x10,R30
; 0000 0096         PORTF=0xFF;
	LDI  R30,LOW(255)
	OUT  0x11,R30
; 0000 0097         PORTB.1=0;
	CBI  0x5,1
; 0000 0098         delay_us(1);
	__DELAY_USB 5
; 0000 0099         temp_word=PINK&0x00FF;
	LDS  R30,262
	LDI  R31,0
	ANDI R31,HIGH(0xFF)
	MOVW R16,R30
; 0000 009A         temp_word|=((int)PINF<<8)&0xFF00;
	IN   R30,0xF
	MOV  R31,R30
	LDI  R30,0
	__ORWRR 16,17,30,31
; 0000 009B         ram_segment[c25_addr&0x07FF]=temp_word;
	LDS  R30,_c25_addr
	LDS  R31,_c25_addr+1
	ANDI R31,HIGH(0x7FF)
	LDI  R26,LOW(_ram_segment)
	LDI  R27,HIGH(_ram_segment)
	LSL  R30
	ROL  R31
	ADD  R30,R26
	ADC  R31,R27
	ST   Z,R16
	STD  Z+1,R17
; 0000 009C         c25_wrdat=temp_word;
	__PUTWMRN _c25_wrdat,0,16,17
; 0000 009D         c25_write=1;
	LDI  R30,LOW(1)
	MOV  R12,R30
; 0000 009E         c25_wradd=c25_addr;
	LDS  R30,_c25_addr
	LDS  R31,_c25_addr+1
	STS  _c25_wradd,R30
	STS  _c25_wradd+1,R31
; 0000 009F         // костылик
; 0000 00A0         if(c25_wradd==0xFE && c25_wrdat&0x8000)
	LDS  R26,_c25_wradd
	LDS  R27,_c25_wradd+1
	CPI  R26,LOW(0xFE)
	LDI  R30,HIGH(0xFE)
	CPC  R27,R30
	BREQ PC+3
	JMP _0x45
	__GETB1MN _c25_wrdat,1
	ANDI R30,LOW(0x80)
	BRNE PC+3
	JMP _0x45
	RJMP _0x46
_0x45:
	RJMP _0x44
_0x46:
; 0000 00A1             {
; 0000 00A2             c25_break=1;
	LDI  R30,LOW(1)
	MOV  R11,R30
; 0000 00A3             c25_run=0;
	CLR  R8
; 0000 00A4             };
_0x44:
; 0000 00A5         };
_0x3F:
; 0000 00A6     };
_0x39:
; 0000 00A7 if(c25_dump || c25_run)
	TST  R10
	BREQ PC+3
	JMP _0x48
	TST  R8
	BREQ PC+3
	JMP _0x48
	RJMP _0x47
_0x48:
; 0000 00A8     {
; 0000 00A9     PORTB.1=1;
	SBI  0x5,1
; 0000 00AA     return;
	LD   R16,Y+
	LD   R17,Y+
	LD   R30,Y+
	OUT  SREG,R30
	LD   R31,Y+
	LD   R30,Y+
	LD   R27,Y+
	LD   R26,Y+
	LD   R25,Y+
	LD   R24,Y+
	LD   R23,Y+
	LD   R22,Y+
	LD   R15,Y+
	LD   R1,Y+
	LD   R0,Y+
	RETI
; 0000 00AB     }
; 0000 00AC else
_0x47:
; 0000 00AD     {
; 0000 00AE     c25_wait=1; // ставим флаг остановки
	LDI  R30,LOW(1)
	MOV  R7,R30
; 0000 00AF     EIMSK&=~(1<<INT3); // выключаем прерывание
	CBI  0x1D,3
; 0000 00B0     };
_0x4C:
; 0000 00B1 }
	LD   R16,Y+
	LD   R17,Y+
	LD   R30,Y+
	OUT  SREG,R30
	LD   R31,Y+
	LD   R30,Y+
	LD   R27,Y+
	LD   R26,Y+
	LD   R25,Y+
	LD   R24,Y+
	LD   R23,Y+
	LD   R22,Y+
	LD   R15,Y+
	LD   R1,Y+
	LD   R0,Y+
	RETI
; .FEND
;
;
;
;void bus_init(void)
; 0000 00B6 {
_bus_init:
; .FSTART _bus_init
; 0000 00B7 // Порты контроля шины и проца
; 0000 00B8 PORTB=0x0A;
	LDI  R30,LOW(10)
	OUT  0x5,R30
; 0000 00B9 DDRB=0x0F;
	LDI  R30,LOW(15)
	OUT  0x4,R30
; 0000 00BA // выход таймера
; 0000 00BB DDRL|=(1<<DDL3);
	LDS  R30,266
	ORI  R30,8
	STS  266,R30
; 0000 00BC // настраиваем OC5A на выход 8 МГц для тактирования проца
; 0000 00BD TCCR5A=(0<<COM5A1) | (1<<COM5A0) | (0<<COM5B1) | (0<<COM5B0) | (0<<COM5C1) | (0<<COM5C0) | (0<<WGM51) | (0<<WGM50);
	LDI  R30,LOW(64)
	STS  288,R30
; 0000 00BE TCCR5B=(0<<ICNC5) | (0<<ICES5) | (0<<WGM53) | (1<<WGM52) | (0<<CS52) | (0<<CS51) | (1<<CS50);
	LDI  R30,LOW(9)
	STS  289,R30
; 0000 00BF TCNT5H=0xFF;
	LDI  R30,LOW(255)
	STS  293,R30
; 0000 00C0 TCNT5L=0xF0;
	LDI  R30,LOW(240)
	STS  292,R30
; 0000 00C1 ICR5H=0x00;
	LDI  R30,LOW(0)
	STS  295,R30
; 0000 00C2 ICR5L=0x00;
	STS  294,R30
; 0000 00C3 OCR5AH=0x00;
	STS  297,R30
; 0000 00C4 OCR5AL=0x00;
	STS  296,R30
; 0000 00C5 OCR5BH=0x00;
	STS  299,R30
; 0000 00C6 OCR5BL=0x00;
	STS  298,R30
; 0000 00C7 OCR5CH=0x00;
	STS  301,R30
; 0000 00C8 OCR5CL=0x00;
	STS  300,R30
; 0000 00C9 // включаем прерывание INT3 по низкому уровню
; 0000 00CA EICRA=(0<<ISC31) | (0<<ISC30) | (0<<ISC21) | (0<<ISC20) | (0<<ISC11) | (0<<ISC10) | (0<<ISC01) | (0<<ISC00);
	STS  105,R30
; 0000 00CB EICRB=(0<<ISC71) | (0<<ISC70) | (0<<ISC61) | (0<<ISC60) | (0<<ISC51) | (0<<ISC50) | (0<<ISC41) | (0<<ISC40);
	STS  106,R30
; 0000 00CC EIMSK=(0<<INT7) | (0<<INT6) | (0<<INT5) | (0<<INT4) | (1<<INT3) | (0<<INT2) | (0<<INT1) | (0<<INT0);
	LDI  R30,LOW(8)
	OUT  0x1D,R30
; 0000 00CD EIFR=(0<<INTF7) | (0<<INTF6) | (0<<INTF5) | (0<<INTF4) | (1<<INTF3) | (0<<INTF2) | (0<<INTF1) | (0<<INTF0);
	OUT  0x1C,R30
; 0000 00CE // Communication Parameters: 8 Data, 1 Stop, No Parity
; 0000 00CF // USART0 Receiver: On
; 0000 00D0 // USART0 Transmitter: On
; 0000 00D1 // USART0 Mode: Asynchronous
; 0000 00D2 // USART0 Baud Rate: 57600 (Double Speed Mode)
; 0000 00D3 UCSR0A=(0<<RXC0) | (0<<TXC0) | (0<<UDRE0) | (0<<FE0) | (0<<DOR0) | (0<<UPE0) | (1<<U2X0) | (0<<MPCM0);
	LDI  R30,LOW(2)
	STS  192,R30
; 0000 00D4 UCSR0B=(0<<RXCIE0) | (0<<TXCIE0) | (0<<UDRIE0) | (1<<RXEN0) | (1<<TXEN0) | (0<<UCSZ02) | (0<<RXB80) | (0<<TXB80);
	LDI  R30,LOW(24)
	STS  193,R30
; 0000 00D5 UCSR0C=(0<<UMSEL01) | (0<<UMSEL00) | (0<<UPM01) | (0<<UPM00) | (0<<USBS0) | (1<<UCSZ01) | (1<<UCSZ00) | (0<<UCPOL0);
	LDI  R30,LOW(6)
	STS  194,R30
; 0000 00D6 UBRR0H=0x00;
	LDI  R30,LOW(0)
	STS  197,R30
; 0000 00D7 UBRR0L=0x22;
	LDI  R30,LOW(34)
	STS  196,R30
; 0000 00D8 }
	RET
; .FEND
;
;
;void single_step(void)
; 0000 00DC {
_single_step:
; .FSTART _single_step
; 0000 00DD while(c25_wait==0){};
_0x4D:
	TST  R7
	BREQ PC+3
	JMP _0x4F
	RJMP _0x4D
_0x4F:
; 0000 00DE c25_wait=0;
	CLR  R7
; 0000 00DF EIFR=(1<<INTF3); // сбрасываем флаг прерывания
	LDI  R30,LOW(8)
	OUT  0x1C,R30
; 0000 00E0 EIMSK|=(1<<INT3); // включаем прерывание
	SBI  0x1D,3
; 0000 00E1 PORTB.3=1;
	SBI  0x5,3
; 0000 00E2 PORTB.1=1; // поднимаем STATE_CTRL и позволяем процу сделать шаг
	SBI  0x5,1
; 0000 00E3 }
	RET
; .FEND
;
;
;void dumped_step(void)
; 0000 00E7 {
_dumped_step:
; .FSTART _dumped_step
; 0000 00E8 if(c25_run==1)
	LDI  R30,LOW(1)
	CP   R30,R8
	BREQ PC+3
	JMP _0x54
; 0000 00E9     {
; 0000 00EA     c25_wait=0;
	CLR  R7
; 0000 00EB     c25_run=0;
	CLR  R8
; 0000 00EC     c25_write=0;
	CLR  R12
; 0000 00ED     };
_0x54:
; 0000 00EE while(c25_wait==0){};
_0x55:
	TST  R7
	BREQ PC+3
	JMP _0x57
	RJMP _0x55
_0x57:
; 0000 00EF c25_dump=1;
	LDI  R30,LOW(1)
	MOV  R10,R30
; 0000 00F0 PORTB.3=0;
	CBI  0x5,3
; 0000 00F1 single_step();
	CALL _single_step
; 0000 00F2 single_step();
	CALL _single_step
; 0000 00F3 }
	RET
; .FEND
;
;
;void c25_reset(void)
; 0000 00F7 {
_c25_reset:
; .FSTART _c25_reset
; 0000 00F8 int i;
; 0000 00F9 PORTB.2=0;
	ST   -Y,R17
	ST   -Y,R16
;	i -> R16,R17
	CBI  0x5,2
; 0000 00FA c25_cycle=0;
	LDI  R30,LOW(0)
	STS  _c25_cycle,R30
	STS  _c25_cycle+1,R30
	STS  _c25_cycle+2,R30
	STS  _c25_cycle+3,R30
; 0000 00FB printf("\x1b[2J");
	__POINTW1FN _0x0,184
	ST   -Y,R31
	ST   -Y,R30
	LDI  R24,0
	CALL _printf
	ADIW R28,2
; 0000 00FC printf("\x1b[H");
	__POINTW1FN _0x0,189
	ST   -Y,R31
	ST   -Y,R30
	LDI  R24,0
	CALL _printf
	ADIW R28,2
; 0000 00FD printf("RAM content (first 256 words):\xa\xd\xa\xd");
	__POINTW1FN _0x0,193
	ST   -Y,R31
	ST   -Y,R30
	LDI  R24,0
	CALL _printf
	ADIW R28,2
; 0000 00FE for (i=0; i<256; ++i)
	__GETWRN 16,17,0
_0x5D:
	__CPWRN 16,17,256
	BRLT PC+3
	JMP _0x5E
; 0000 00FF     {
; 0000 0100     if(ram_segment[i]==0)
	MOVW R30,R16
	LDI  R26,LOW(_ram_segment)
	LDI  R27,HIGH(_ram_segment)
	LSL  R30
	ROL  R31
	ADD  R26,R30
	ADC  R27,R31
	CALL __GETW1P
	SBIW R30,0
	BREQ PC+3
	JMP _0x5F
; 0000 0101         {
; 0000 0102         printf("%04X ", ram_segment[i]);
	__POINTW1FN _0x0,228
	ST   -Y,R31
	ST   -Y,R30
	MOVW R30,R16
	LDI  R26,LOW(_ram_segment)
	LDI  R27,HIGH(_ram_segment)
	LSL  R30
	ROL  R31
	ADD  R26,R30
	ADC  R27,R31
	CALL __GETW1P
	CALL __CWD1
	CALL __PUTPARD1
	LDI  R24,4
	CALL _printf
	ADIW R28,6
; 0000 0103         }
; 0000 0104     else
	RJMP _0x60
_0x5F:
; 0000 0105         {
; 0000 0106         printf("\x1b[32;40m%04X\x1b[0m ", ram_segment[i]);
	__POINTW1FN _0x0,234
	ST   -Y,R31
	ST   -Y,R30
	MOVW R30,R16
	LDI  R26,LOW(_ram_segment)
	LDI  R27,HIGH(_ram_segment)
	LSL  R30
	ROL  R31
	ADD  R26,R30
	ADC  R27,R31
	CALL __GETW1P
	CALL __CWD1
	CALL __PUTPARD1
	LDI  R24,4
	CALL _printf
	ADIW R28,6
; 0000 0107         };
_0x60:
; 0000 0108     if((i&0x000F)==0x0F) printf("\xa\xd");
	MOVW R30,R16
	ANDI R30,LOW(0xF)
	CPI  R30,LOW(0xF)
	BREQ PC+3
	JMP _0x61
	__POINTW1FN _0x0,38
	ST   -Y,R31
	ST   -Y,R30
	LDI  R24,0
	CALL _printf
	ADIW R28,2
; 0000 0109     };
_0x61:
_0x5C:
	__ADDWRN 16,17,1
	RJMP _0x5D
_0x5E:
; 0000 010A printf("\x1b[31;40mtms320c25 start after reset\x1b[0m\xa\xd");
	__POINTW1FN _0x0,252
	ST   -Y,R31
	ST   -Y,R30
	LDI  R24,0
	CALL _printf
	ADIW R28,2
; 0000 010B PORTB.2=1;
	SBI  0x5,2
; 0000 010C getchar();
	CALL _getchar
; 0000 010D printf("\x1b[2J");
	__POINTW1FN _0x0,184
	ST   -Y,R31
	ST   -Y,R30
	LDI  R24,0
	CALL _printf
	ADIW R28,2
; 0000 010E printf("\x1b[H");
	__POINTW1FN _0x0,189
	ST   -Y,R31
	ST   -Y,R30
	LDI  R24,0
	CALL _printf
	ADIW R28,2
; 0000 010F }
	LD   R16,Y+
	LD   R17,Y+
	RET
; .FEND
;
;
;void main(void)
; 0000 0113 {
_main:
; .FSTART _main
; 0000 0114 // Declare your local variables here
; 0000 0115 int i;
; 0000 0116 char comm;
; 0000 0117 char run=0;
; 0000 0118 char dump=1;
; 0000 0119 // Crystal Oscillator division factor: 1
; 0000 011A #pragma optsize-
; 0000 011B CLKPR=(1<<CLKPCE);
;	i -> R16,R17
;	comm -> R19
;	run -> R18
;	dump -> R21
	LDI  R18,0
	LDI  R21,1
	LDI  R30,LOW(128)
	STS  97,R30
; 0000 011C CLKPR=(0<<CLKPCE) | (0<<CLKPS3) | (0<<CLKPS2) | (0<<CLKPS1) | (0<<CLKPS0);
	LDI  R30,LOW(0)
	STS  97,R30
; 0000 011D #ifdef _OPTIMIZE_SIZE_
; 0000 011E #pragma optsize+
; 0000 011F #endif
; 0000 0120 
; 0000 0121 // заполняем оперативу НОПами
; 0000 0122 //for(i=0; i<256; ++i) ram_segment[i]=0x5500;
; 0000 0123 // копируем прошивку
; 0000 0124 for(i=0; i<(sizeof(rawData)/2); ++i) ram_segment[i]=((int)rawData[i<<1]<<8)|(int)rawData[(i<<1)+1];
	__GETWRN 16,17,0
_0x65:
	__CPWRN 16,17,84
	BRLT PC+3
	JMP _0x66
	MOVW R30,R16
	LDI  R26,LOW(_ram_segment)
	LDI  R27,HIGH(_ram_segment)
	LSL  R30
	ROL  R31
	ADD  R30,R26
	ADC  R31,R27
	MOVW R0,R30
	MOVW R30,R16
	LSL  R30
	ROL  R31
	SUBI R30,LOW(-_rawData)
	SBCI R31,HIGH(-_rawData)
	LD   R31,Z
	LDI  R30,LOW(0)
	MOVW R26,R30
	MOVW R30,R16
	LSL  R30
	ROL  R31
	__ADDW1MN _rawData,1
	LD   R30,Z
	LDI  R31,0
	OR   R30,R26
	OR   R31,R27
	MOVW R26,R0
	ST   X+,R30
	ST   X,R31
_0x64:
	__ADDWRN 16,17,1
	RJMP _0x65
_0x66:
; 0000 0128 bus_init();
	CALL _bus_init
; 0000 0129 // выходы на контроль:
; 0000 012A // PB0 - направление шины, 0-читаем что выдаёт проц, 1 - даём данные процу
; 0000 012B // PB1 - STATE_CTRL
; 0000 012C // PB2 - RST
; 0000 012D // PB3 - INT2
; 0000 012E // Входы контроля состояния:
; 0000 012F // PL7 - R/~W
; 0000 0130 // PL6 - ~PS
; 0000 0131 // PL5 - ~IS
; 0000 0132 // PL4 - ~DS
; 0000 0133 #asm("sei")
	sei
; 0000 0134 getchar();
	CALL _getchar
; 0000 0135 c25_dump=1;
	LDI  R30,LOW(1)
	MOV  R10,R30
; 0000 0136 c25_swap=1;
	MOV  R9,R30
; 0000 0137 c25_reset();
	CALL _c25_reset
; 0000 0138 
; 0000 0139 
; 0000 013A while (1)
_0x67:
; 0000 013B     {
; 0000 013C     if(PINL&0x80) printf("\x1b[7;0Hrd %04X on addr %04X\xa\xd", c25_datrd, c25_addr);
	LDS  R30,265
	ANDI R30,LOW(0x80)
	BRNE PC+3
	JMP _0x6A
	__POINTW1FN _0x0,294
	ST   -Y,R31
	ST   -Y,R30
	LDS  R30,_c25_datrd
	LDS  R31,_c25_datrd+1
	CALL __CWD1
	CALL __PUTPARD1
	LDS  R30,_c25_addr
	LDS  R31,_c25_addr+1
	CALL __CWD1
	CALL __PUTPARD1
	LDI  R24,8
	CALL _printf
	ADIW R28,10
; 0000 013D     if(c25_write)
_0x6A:
	TST  R12
	BRNE PC+3
	JMP _0x6B
; 0000 013E         {
; 0000 013F         printf("\x1b[31;40mwr %04X on addr %04X\x1b[0m\xa\xd", c25_wrdat, c25_wradd);
	__POINTW1FN _0x0,323
	ST   -Y,R31
	ST   -Y,R30
	LDS  R30,_c25_wrdat
	LDS  R31,_c25_wrdat+1
	CALL __CWD1
	CALL __PUTPARD1
	LDS  R30,_c25_wradd
	LDS  R31,_c25_wradd+1
	CALL __CWD1
	CALL __PUTPARD1
	LDI  R24,8
	CALL _printf
	ADIW R28,10
; 0000 0140         c25_write=0;
	CLR  R12
; 0000 0141         }
; 0000 0142     else printf("\x1b[2K%c%c", 0x0A, 0x0D);
	RJMP _0x6C
_0x6B:
	__POINTW1FN _0x0,358
	ST   -Y,R31
	ST   -Y,R30
	__GETD1N 0xA
	CALL __PUTPARD1
	__GETD1N 0xD
	CALL __PUTPARD1
	LDI  R24,8
	CALL _printf
	ADIW R28,10
; 0000 0143     printf("\x1b[10;0HCycle: %013ld stack content:\xa\xd", c25_cycle);
_0x6C:
	__POINTW1FN _0x0,367
	ST   -Y,R31
	ST   -Y,R30
	LDS  R30,_c25_cycle
	LDS  R31,_c25_cycle+1
	LDS  R22,_c25_cycle+2
	LDS  R23,_c25_cycle+3
	CALL __PUTPARD1
	LDI  R24,4
	CALL _printf
	ADIW R28,6
; 0000 0144     for (i=0x07F0; i<0x0800; ++i)
	__GETWRN 16,17,2032
_0x6E:
	__CPWRN 16,17,2048
	BRLT PC+3
	JMP _0x6F
; 0000 0145         {
; 0000 0146         if(i==c25_dump_data[3])
	__GETW1MN _c25_dump_data,6
	CP   R30,R16
	CPC  R31,R17
	BREQ PC+3
	JMP _0x70
; 0000 0147             {
; 0000 0148             printf("\x1b[32;40m[%04X]\x1b[0m", ram_segment[i]);
	__POINTW1FN _0x0,405
	ST   -Y,R31
	ST   -Y,R30
	MOVW R30,R16
	LDI  R26,LOW(_ram_segment)
	LDI  R27,HIGH(_ram_segment)
	LSL  R30
	ROL  R31
	ADD  R26,R30
	ADC  R27,R31
	CALL __GETW1P
	CALL __CWD1
	CALL __PUTPARD1
	LDI  R24,4
	CALL _printf
	ADIW R28,6
; 0000 0149             }
; 0000 014A         else
	RJMP _0x71
_0x70:
; 0000 014B             {
; 0000 014C             printf(" %04X ", ram_segment[i]);
	__POINTW1FN _0x0,424
	ST   -Y,R31
	ST   -Y,R30
	MOVW R30,R16
	LDI  R26,LOW(_ram_segment)
	LDI  R27,HIGH(_ram_segment)
	LSL  R30
	ROL  R31
	ADD  R26,R30
	ADC  R27,R31
	CALL __GETW1P
	CALL __CWD1
	CALL __PUTPARD1
	LDI  R24,4
	CALL _printf
	ADIW R28,6
; 0000 014D             };
_0x71:
; 0000 014E         if((i&0x0007)==0x07) printf("\xa\xd");
	MOVW R30,R16
	ANDI R30,LOW(0x7)
	CPI  R30,LOW(0x7)
	BREQ PC+3
	JMP _0x72
	__POINTW1FN _0x0,38
	ST   -Y,R31
	ST   -Y,R30
	LDI  R24,0
	CALL _printf
	ADIW R28,2
; 0000 014F         };
_0x72:
_0x6D:
	__ADDWRN 16,17,1
	RJMP _0x6E
_0x6F:
; 0000 0150     printf("\nData seg content:\xa\xd");
	__POINTW1FN _0x0,431
	ST   -Y,R31
	ST   -Y,R30
	LDI  R24,0
	CALL _printf
	ADIW R28,2
; 0000 0151     for (i=0x0700; i<0x0710; ++i)
	__GETWRN 16,17,1792
_0x74:
	__CPWRN 16,17,1808
	BRLT PC+3
	JMP _0x75
; 0000 0152         {
; 0000 0153         printf(" %04X", ram_segment[i]);
	__POINTW1FN _0x0,452
	ST   -Y,R31
	ST   -Y,R30
	MOVW R30,R16
	LDI  R26,LOW(_ram_segment)
	LDI  R27,HIGH(_ram_segment)
	LSL  R30
	ROL  R31
	ADD  R26,R30
	ADC  R27,R31
	CALL __GETW1P
	CALL __CWD1
	CALL __PUTPARD1
	LDI  R24,4
	CALL _printf
	ADIW R28,6
; 0000 0154         if((i&0x0007)==0x07) printf("\xa\xd");
	MOVW R30,R16
	ANDI R30,LOW(0x7)
	CPI  R30,LOW(0x7)
	BREQ PC+3
	JMP _0x76
	__POINTW1FN _0x0,38
	ST   -Y,R31
	ST   -Y,R30
	LDI  R24,0
	CALL _printf
	ADIW R28,2
; 0000 0155         };
_0x76:
_0x73:
	__ADDWRN 16,17,1
	RJMP _0x74
_0x75:
; 0000 0156     //printf("D=%d S=%d%c%c", c25_dump, c25_swap, 0x0A, 0x0D);
; 0000 0157     if((UCSR0A&(1<<RXC0))==0 && run==1) comm=' ';
	LDS  R30,192
	ANDI R30,LOW(0x80)
	BREQ PC+3
	JMP _0x78
	CPI  R18,1
	BREQ PC+3
	JMP _0x78
	RJMP _0x79
_0x78:
	RJMP _0x77
_0x79:
	LDI  R19,LOW(32)
; 0000 0158     else
	RJMP _0x7A
_0x77:
; 0000 0159         {
; 0000 015A         run=0;
	LDI  R18,LOW(0)
; 0000 015B         comm=getchar();
	CALL _getchar
	MOV  R19,R30
; 0000 015C         };
_0x7A:
; 0000 015D     switch(comm)
	MOV  R30,R19
	LDI  R31,0
; 0000 015E         {
; 0000 015F         case 0x01:
	CPI  R30,LOW(0x1)
	LDI  R26,HIGH(0x1)
	CPC  R31,R26
	BREQ PC+3
	JMP _0x7E
; 0000 0160         if(kermit_receive())
	CALL _kermit_receive
	CPI  R30,0
	BRNE PC+3
	JMP _0x7F
; 0000 0161             {
; 0000 0162             printf("%d bytes ram content received!!!\xa\xd", file_len);
	__POINTW1FN _0x0,458
	ST   -Y,R31
	ST   -Y,R30
	__GETW1R 5,6
	CALL __CWD1
	CALL __PUTPARD1
	LDI  R24,4
	CALL _printf
	ADIW R28,6
; 0000 0163             for(i=(file_len>>1); i<sizeof(ram_segment); ++i) ram_segment[i]=0x0;
	__GETW1R 5,6
	ASR  R31
	ROR  R30
	MOVW R16,R30
_0x81:
	__CPWRN 16,17,4096
	BRLT PC+3
	JMP _0x82
	MOVW R30,R16
	LDI  R26,LOW(_ram_segment)
	LDI  R27,HIGH(_ram_segment)
	LSL  R30
	ROL  R31
	ADD  R26,R30
	ADC  R27,R31
	LDI  R30,LOW(0)
	LDI  R31,HIGH(0)
	ST   X+,R30
	ST   X,R31
_0x80:
	__ADDWRN 16,17,1
	RJMP _0x81
_0x82:
; 0000 0164 getchar();
	CALL _getchar
; 0000 0165             }
; 0000 0166         else
	RJMP _0x83
_0x7F:
; 0000 0167             {
; 0000 0168             printf("shit happens in file receive...\xa\xd");
	__POINTW1FN _0x0,493
	ST   -Y,R31
	ST   -Y,R30
	LDI  R24,0
	CALL _printf
	ADIW R28,2
; 0000 0169             getchar();
	CALL _getchar
; 0000 016A             }
_0x83:
; 0000 016B         break;
	RJMP _0x7D
; 0000 016C 
; 0000 016D         case 'c':
_0x7E:
	CPI  R30,LOW(0x63)
	LDI  R26,HIGH(0x63)
	CPC  R31,R26
	BREQ PC+3
	JMP _0x84
; 0000 016E         c25_reset();
	CALL _c25_reset
; 0000 016F         c25_dump=1;
	LDI  R30,LOW(1)
	MOV  R10,R30
; 0000 0170         c25_swap=1;
	MOV  R9,R30
; 0000 0171         single_step();
	CALL _single_step
; 0000 0172         break;
	RJMP _0x7D
; 0000 0173 
; 0000 0174         case 'd':
_0x84:
	CPI  R30,LOW(0x64)
	LDI  R26,HIGH(0x64)
	CPC  R31,R26
	BREQ PC+3
	JMP _0x85
; 0000 0175         dump^=1;
	LDI  R30,LOW(1)
	EOR  R21,R30
; 0000 0176         printf("\x1b[2J");
	__POINTW1FN _0x0,184
	ST   -Y,R31
	ST   -Y,R30
	LDI  R24,0
	CALL _printf
	ADIW R28,2
; 0000 0177         printf("\x1b[H");
	__POINTW1FN _0x0,189
	ST   -Y,R31
	ST   -Y,R30
	LDI  R24,0
	CALL _printf
	ADIW R28,2
; 0000 0178         printf("dump mode now is ");
	__POINTW1FN _0x0,527
	ST   -Y,R31
	ST   -Y,R30
	LDI  R24,0
	CALL _printf
	ADIW R28,2
; 0000 0179         if(dump) printf("ON");
	CPI  R21,0
	BRNE PC+3
	JMP _0x86
	__POINTW1FN _0x0,545
	ST   -Y,R31
	ST   -Y,R30
	LDI  R24,0
	CALL _printf
	ADIW R28,2
; 0000 017A         else  printf("OFF");
	RJMP _0x87
_0x86:
	__POINTW1FN _0x0,548
	ST   -Y,R31
	ST   -Y,R30
	LDI  R24,0
	CALL _printf
	ADIW R28,2
; 0000 017B         putchar(0x0A);
_0x87:
	LDI  R26,LOW(10)
	CALL _putchar
; 0000 017C         putchar(0x0D);
	LDI  R26,LOW(13)
	CALL _putchar
; 0000 017D         break;
	RJMP _0x7D
; 0000 017E 
; 0000 017F         case 'r':
_0x85:
	CPI  R30,LOW(0x72)
	LDI  R26,HIGH(0x72)
	CPC  R31,R26
	BREQ PC+3
	JMP _0x93
; 0000 0180         printf("\x1b[2J");
	__POINTW1FN _0x0,184
	ST   -Y,R31
	ST   -Y,R30
	LDI  R24,0
	CALL _printf
	ADIW R28,2
; 0000 0181         printf("\x1b[H");
	__POINTW1FN _0x0,189
	ST   -Y,R31
	ST   -Y,R30
	LDI  R24,0
	CALL _printf
	ADIW R28,2
; 0000 0182         printf("Select run mode: DUMP registers (d) or FAST (anykey)");
	__POINTW1FN _0x0,552
	ST   -Y,R31
	ST   -Y,R30
	LDI  R24,0
	CALL _printf
	ADIW R28,2
; 0000 0183         dump=(getchar()=='d' ? 1 : 0);
	CALL _getchar
	CPI  R30,LOW(0x64)
	BREQ PC+3
	JMP _0x89
	LDI  R30,LOW(1)
	RJMP _0x8A
_0x89:
	LDI  R30,LOW(0)
_0x8A:
_0x8B:
	MOV  R21,R30
; 0000 0184         if(dump)
	CPI  R21,0
	BRNE PC+3
	JMP _0x8C
; 0000 0185             {
; 0000 0186             printf("\x1b[2J");
	__POINTW1FN _0x0,184
	ST   -Y,R31
	ST   -Y,R30
	LDI  R24,0
	CALL _printf
	ADIW R28,2
; 0000 0187             printf("\x1b[H");
	__POINTW1FN _0x0,189
	ST   -Y,R31
	ST   -Y,R30
	LDI  R24,0
	CALL _printf
	ADIW R28,2
; 0000 0188             run=1;
	LDI  R18,LOW(1)
; 0000 0189             }
; 0000 018A         else
	RJMP _0x8D
_0x8C:
; 0000 018B             {
; 0000 018C             c25_run=1;
	LDI  R30,LOW(1)
	MOV  R8,R30
; 0000 018D             single_step();
	CALL _single_step
; 0000 018E             printf("\x1b[2J");
	__POINTW1FN _0x0,184
	ST   -Y,R31
	ST   -Y,R30
	LDI  R24,0
	CALL _printf
	ADIW R28,2
; 0000 018F             printf("\x1b[H");
	__POINTW1FN _0x0,189
	ST   -Y,R31
	ST   -Y,R30
	LDI  R24,0
	CALL _printf
	ADIW R28,2
; 0000 0190             printf("tms320c25 fast running mode, press any key to stop\xa\xd");
	__POINTW1FN _0x0,605
	ST   -Y,R31
	ST   -Y,R30
	LDI  R24,0
	CALL _printf
	ADIW R28,2
; 0000 0191             while(c25_run) if(UCSR0A&(1<<RXC0))
_0x8E:
	TST  R8
	BRNE PC+3
	JMP _0x90
	LDS  R30,192
	ANDI R30,LOW(0x80)
	BRNE PC+3
	JMP _0x91
; 0000 0192                 {
; 0000 0193                 getchar();
	CALL _getchar
; 0000 0194                 break;
	RJMP _0x90
; 0000 0195                 };
_0x91:
	RJMP _0x8E
_0x90:
; 0000 0196             if(c25_break)
	TST  R11
	BRNE PC+3
	JMP _0x92
; 0000 0197                 {
; 0000 0198                 printf("BREAK!!!");
	__POINTW1FN _0x0,658
	ST   -Y,R31
	ST   -Y,R30
	LDI  R24,0
	CALL _printf
	ADIW R28,2
; 0000 0199                 getchar();
	CALL _getchar
; 0000 019A                 };
_0x92:
; 0000 019B             printf("\x1b[2J");
	__POINTW1FN _0x0,184
	ST   -Y,R31
	ST   -Y,R30
	LDI  R24,0
	CALL _printf
	ADIW R28,2
; 0000 019C             printf("\x1b[H");
	__POINTW1FN _0x0,189
	ST   -Y,R31
	ST   -Y,R30
	LDI  R24,0
	CALL _printf
	ADIW R28,2
; 0000 019D             dump=1;
	LDI  R21,LOW(1)
; 0000 019E             };
_0x8D:
; 0000 019F 
; 0000 01A0         default:
_0x93:
; 0000 01A1         if(dump)
	CPI  R21,0
	BRNE PC+3
	JMP _0x94
; 0000 01A2             {
; 0000 01A3             printf("\x1b[H");
	__POINTW1FN _0x0,189
	ST   -Y,R31
	ST   -Y,R30
	LDI  R24,0
	CALL _printf
	ADIW R28,2
; 0000 01A4             dumped_step();
	CALL _dumped_step
; 0000 01A5             }
; 0000 01A6         else single_step();
	RJMP _0x95
_0x94:
	CALL _single_step
; 0000 01A7         break;
_0x95:
; 0000 01A8         };
_0x7D:
; 0000 01A9     }
	RJMP _0x67
_0x69:
; 0000 01AA }
_0x96:
	RJMP _0x96
; .FEND
	#ifndef __SLEEP_DEFINED__
	#define __SLEEP_DEFINED__
	.EQU __se_bit=0x01
	.EQU __sm_mask=0x0E
	.EQU __sm_powerdown=0x04
	.EQU __sm_powersave=0x06
	.EQU __sm_standby=0x0C
	.EQU __sm_ext_standby=0x0E
	.EQU __sm_adc_noise_red=0x02
	.SET power_ctrl_reg=smcr
	#endif

	.CSEG
_getchar:
; .FSTART _getchar
_0x2000003:
	LDS  R30,192
	ANDI R30,LOW(0x80)
	BREQ PC+3
	JMP _0x2000005
	RJMP _0x2000003
_0x2000005:
	LDS  R30,198
	RET
; .FEND
_putchar:
; .FSTART _putchar
	ST   -Y,R26
_0x2000006:
	LDS  R30,192
	ANDI R30,LOW(0x20)
	BREQ PC+3
	JMP _0x2000008
	RJMP _0x2000006
_0x2000008:
	LD   R30,Y
	STS  198,R30
	ADIW R28,1
	RET
; .FEND
_put_usart_G100:
; .FSTART _put_usart_G100
	ST   -Y,R27
	ST   -Y,R26
	LDD  R26,Y+2
	CALL _putchar
	LD   R26,Y
	LDD  R27,Y+1
	LD   R30,X+
	LD   R31,X+
	ADIW R30,1
	ST   -X,R31
	ST   -X,R30
	ADIW R28,3
	RET
; .FEND
__print_G100:
; .FSTART __print_G100
	ST   -Y,R27
	ST   -Y,R26
	SBIW R28,11
	CALL __SAVELOCR6
	LDI  R17,0
	LDD  R26,Y+17
	LDD  R27,Y+17+1
	LDI  R30,LOW(0)
	LDI  R31,HIGH(0)
	ST   X+,R30
	ST   X,R31
_0x200001C:
	LDD  R30,Y+23
	LDD  R31,Y+23+1
	ADIW R30,1
	STD  Y+23,R30
	STD  Y+23+1,R31
	SBIW R30,1
	LPM  R30,Z
	MOV  R18,R30
	CPI  R30,0
	BRNE PC+3
	JMP _0x200001E
	MOV  R30,R17
	CPI  R30,0
	BREQ PC+3
	JMP _0x2000022
	CPI  R18,37
	BREQ PC+3
	JMP _0x2000023
	LDI  R17,LOW(1)
	RJMP _0x2000024
_0x2000023:
	ST   -Y,R18
	LDD  R26,Y+18
	LDD  R27,Y+18+1
	LDD  R30,Y+20
	LDD  R31,Y+20+1
	ICALL
_0x2000024:
	RJMP _0x2000021
_0x2000022:
	CPI  R30,LOW(0x1)
	BREQ PC+3
	JMP _0x2000025
	CPI  R18,37
	BREQ PC+3
	JMP _0x2000026
	ST   -Y,R18
	LDD  R26,Y+18
	LDD  R27,Y+18+1
	LDD  R30,Y+20
	LDD  R31,Y+20+1
	ICALL
	LDI  R17,LOW(0)
	RJMP _0x2000021
_0x2000026:
	LDI  R17,LOW(2)
	LDI  R20,LOW(0)
	LDI  R16,LOW(0)
	CPI  R18,45
	BREQ PC+3
	JMP _0x2000027
	LDI  R16,LOW(1)
	RJMP _0x2000021
_0x2000027:
	CPI  R18,43
	BREQ PC+3
	JMP _0x2000028
	LDI  R20,LOW(43)
	RJMP _0x2000021
_0x2000028:
	CPI  R18,32
	BREQ PC+3
	JMP _0x2000029
	LDI  R20,LOW(32)
	RJMP _0x2000021
_0x2000029:
	RJMP _0x200002A
_0x2000025:
	CPI  R30,LOW(0x2)
	BREQ PC+3
	JMP _0x200002B
_0x200002A:
	LDI  R21,LOW(0)
	LDI  R17,LOW(3)
	CPI  R18,48
	BREQ PC+3
	JMP _0x200002C
	ORI  R16,LOW(128)
	RJMP _0x2000021
_0x200002C:
	RJMP _0x200002D
_0x200002B:
	CPI  R30,LOW(0x3)
	BREQ PC+3
	JMP _0x200002E
_0x200002D:
	CPI  R18,48
	BRSH PC+3
	JMP _0x2000030
	CPI  R18,58
	BRLO PC+3
	JMP _0x2000030
	RJMP _0x2000031
_0x2000030:
	RJMP _0x200002F
_0x2000031:
	LDI  R26,LOW(10)
	MUL  R21,R26
	MOV  R21,R0
	MOV  R30,R18
	SUBI R30,LOW(48)
	ADD  R21,R30
	RJMP _0x2000021
_0x200002F:
	CPI  R18,108
	BREQ PC+3
	JMP _0x2000032
	ORI  R16,LOW(2)
	LDI  R17,LOW(5)
	RJMP _0x2000021
_0x2000032:
	RJMP _0x2000033
_0x200002E:
	CPI  R30,LOW(0x5)
	BREQ PC+3
	JMP _0x2000021
_0x2000033:
	MOV  R30,R18
	CPI  R30,LOW(0x63)
	BREQ PC+3
	JMP _0x2000038
	LDD  R30,Y+21
	LDD  R31,Y+21+1
	SBIW R30,4
	STD  Y+21,R30
	STD  Y+21+1,R31
	LDD  R26,Z+4
	ST   -Y,R26
	LDD  R26,Y+18
	LDD  R27,Y+18+1
	LDD  R30,Y+20
	LDD  R31,Y+20+1
	ICALL
	RJMP _0x2000039
	RJMP _0x200003A
_0x2000038:
	CPI  R30,LOW(0x73)
	BREQ PC+3
	JMP _0x200003B
_0x200003A:
	LDD  R30,Y+21
	LDD  R31,Y+21+1
	SBIW R30,4
	STD  Y+21,R30
	STD  Y+21+1,R31
	LDD  R26,Y+21
	LDD  R27,Y+21+1
	ADIW R26,4
	CALL __GETW1P
	STD  Y+6,R30
	STD  Y+6+1,R31
	LDD  R26,Y+6
	LDD  R27,Y+6+1
	CALL _strlen
	MOV  R17,R30
	RJMP _0x200003C
	RJMP _0x200003D
_0x200003B:
	CPI  R30,LOW(0x70)
	BREQ PC+3
	JMP _0x200003E
_0x200003D:
	LDD  R30,Y+21
	LDD  R31,Y+21+1
	SBIW R30,4
	STD  Y+21,R30
	STD  Y+21+1,R31
	LDD  R26,Y+21
	LDD  R27,Y+21+1
	ADIW R26,4
	CALL __GETW1P
	STD  Y+6,R30
	STD  Y+6+1,R31
	LDD  R26,Y+6
	LDD  R27,Y+6+1
	CALL _strlenf
	MOV  R17,R30
	ORI  R16,LOW(8)
_0x200003C:
	ANDI R16,LOW(127)
	LDI  R30,LOW(0)
	STD  Y+16,R30
	LDI  R19,LOW(0)
	RJMP _0x200003F
	RJMP _0x2000040
_0x200003E:
	CPI  R30,LOW(0x64)
	BREQ PC+3
	JMP _0x2000041
_0x2000040:
	RJMP _0x2000042
_0x2000041:
	CPI  R30,LOW(0x69)
	BREQ PC+3
	JMP _0x2000043
_0x2000042:
	ORI  R16,LOW(4)
	RJMP _0x2000044
_0x2000043:
	CPI  R30,LOW(0x75)
	BREQ PC+3
	JMP _0x2000045
_0x2000044:
	LDI  R30,LOW(10)
	STD  Y+16,R30
	SBRS R16,1
	RJMP _0x2000046
	__GETD1N 0x3B9ACA00
	__PUTD1S 8
	LDI  R17,LOW(10)
	RJMP _0x2000047
_0x2000046:
	__GETD1N 0x2710
	__PUTD1S 8
	LDI  R17,LOW(5)
	RJMP _0x2000047
	RJMP _0x2000048
_0x2000045:
	CPI  R30,LOW(0x58)
	BREQ PC+3
	JMP _0x2000049
_0x2000048:
	ORI  R16,LOW(8)
	RJMP _0x200004A
_0x2000049:
	CPI  R30,LOW(0x78)
	BREQ PC+3
	JMP _0x200007D
_0x200004A:
	LDI  R30,LOW(16)
	STD  Y+16,R30
	SBRS R16,1
	RJMP _0x200004C
	__GETD1N 0x10000000
	__PUTD1S 8
	LDI  R17,LOW(8)
	RJMP _0x2000047
_0x200004C:
	__GETD1N 0x1000
	__PUTD1S 8
	LDI  R17,LOW(4)
_0x2000047:
	SBRS R16,1
	RJMP _0x200004D
	LDD  R30,Y+21
	LDD  R31,Y+21+1
	SBIW R30,4
	STD  Y+21,R30
	STD  Y+21+1,R31
	LDD  R26,Y+21
	LDD  R27,Y+21+1
	ADIW R26,4
	CALL __GETD1P
	__PUTD1S 12
	RJMP _0x200004E
_0x200004D:
	SBRS R16,2
	RJMP _0x200004F
	LDD  R30,Y+21
	LDD  R31,Y+21+1
	SBIW R30,4
	STD  Y+21,R30
	STD  Y+21+1,R31
	LDD  R26,Y+21
	LDD  R27,Y+21+1
	ADIW R26,4
	CALL __GETW1P
	CALL __CWD1
	__PUTD1S 12
	RJMP _0x2000050
_0x200004F:
	LDD  R30,Y+21
	LDD  R31,Y+21+1
	SBIW R30,4
	STD  Y+21,R30
	STD  Y+21+1,R31
	LDD  R26,Y+21
	LDD  R27,Y+21+1
	ADIW R26,4
	CALL __GETW1P
	CLR  R22
	CLR  R23
	__PUTD1S 12
_0x2000050:
_0x200004E:
	SBRS R16,2
	RJMP _0x2000051
	LDD  R26,Y+15
	TST  R26
	BRMI PC+3
	JMP _0x2000052
	__GETD1S 12
	CALL __ANEGD1
	__PUTD1S 12
	LDI  R20,LOW(45)
_0x2000052:
	CPI  R20,0
	BRNE PC+3
	JMP _0x2000053
	SUBI R17,-LOW(1)
	RJMP _0x2000054
_0x2000053:
	ANDI R16,LOW(251)
_0x2000054:
_0x2000051:
_0x200003F:
	SBRC R16,0
	RJMP _0x2000055
_0x2000056:
	CP   R17,R21
	BRLO PC+3
	JMP _0x2000058
	SBRS R16,7
	RJMP _0x2000059
	SBRS R16,2
	RJMP _0x200005A
	ANDI R16,LOW(251)
	MOV  R18,R20
	SUBI R17,LOW(1)
	RJMP _0x200005B
_0x200005A:
	LDI  R18,LOW(48)
_0x200005B:
	RJMP _0x200005C
_0x2000059:
	LDI  R18,LOW(32)
_0x200005C:
	ST   -Y,R18
	LDD  R26,Y+18
	LDD  R27,Y+18+1
	LDD  R30,Y+20
	LDD  R31,Y+20+1
	ICALL
	SUBI R21,LOW(1)
	RJMP _0x2000056
_0x2000058:
_0x2000055:
	MOV  R19,R17
	LDD  R30,Y+16
	CPI  R30,0
	BREQ PC+3
	JMP _0x200005D
_0x200005E:
	CPI  R19,0
	BRNE PC+3
	JMP _0x2000060
	SBRS R16,3
	RJMP _0x2000061
	LDD  R30,Y+6
	LDD  R31,Y+6+1
	LPM  R18,Z+
	STD  Y+6,R30
	STD  Y+6+1,R31
	RJMP _0x2000062
_0x2000061:
	LDD  R26,Y+6
	LDD  R27,Y+6+1
	LD   R18,X+
	STD  Y+6,R26
	STD  Y+6+1,R27
_0x2000062:
	ST   -Y,R18
	LDD  R26,Y+18
	LDD  R27,Y+18+1
	LDD  R30,Y+20
	LDD  R31,Y+20+1
	ICALL
	CPI  R21,0
	BRNE PC+3
	JMP _0x2000063
	SUBI R21,LOW(1)
_0x2000063:
	SUBI R19,LOW(1)
	RJMP _0x200005E
_0x2000060:
	RJMP _0x2000064
_0x200005D:
_0x2000066:
	__GETD1S 8
	__GETD2S 12
	CALL __DIVD21U
	MOV  R18,R30
	CPI  R18,10
	BRSH PC+3
	JMP _0x2000068
	SBRS R16,3
	RJMP _0x2000069
	SUBI R18,-LOW(55)
	RJMP _0x200006A
_0x2000069:
	SUBI R18,-LOW(87)
_0x200006A:
	RJMP _0x200006B
_0x2000068:
	SUBI R18,-LOW(48)
_0x200006B:
	SBRS R16,4
	RJMP _0x200006C
	RJMP _0x200006D
_0x200006C:
	CPI  R18,49
	BRLO PC+3
	JMP _0x200006F
	__GETD2S 8
	__CPD2N 0x1
	BRNE PC+3
	JMP _0x200006F
	RJMP _0x200006E
_0x200006F:
	RJMP _0x2000071
_0x200006E:
	CP   R21,R19
	BRSH PC+3
	JMP _0x2000073
	SBRC R16,0
	RJMP _0x2000073
	RJMP _0x2000074
_0x2000073:
	RJMP _0x2000072
_0x2000074:
	LDI  R18,LOW(32)
	SBRS R16,7
	RJMP _0x2000075
	LDI  R18,LOW(48)
_0x2000071:
	ORI  R16,LOW(16)
	SBRS R16,2
	RJMP _0x2000076
	ANDI R16,LOW(251)
	ST   -Y,R20
	LDD  R26,Y+18
	LDD  R27,Y+18+1
	LDD  R30,Y+20
	LDD  R31,Y+20+1
	ICALL
	CPI  R21,0
	BRNE PC+3
	JMP _0x2000077
	SUBI R21,LOW(1)
_0x2000077:
_0x2000076:
_0x2000075:
_0x200006D:
	ST   -Y,R18
	LDD  R26,Y+18
	LDD  R27,Y+18+1
	LDD  R30,Y+20
	LDD  R31,Y+20+1
	ICALL
	CPI  R21,0
	BRNE PC+3
	JMP _0x2000078
	SUBI R21,LOW(1)
_0x2000078:
_0x2000072:
	SUBI R19,LOW(1)
	__GETD1S 8
	__GETD2S 12
	CALL __MODD21U
	__PUTD1S 12
	LDD  R30,Y+16
	__GETD2S 8
	CLR  R31
	CLR  R22
	CLR  R23
	CALL __DIVD21U
	__PUTD1S 8
_0x2000065:
	__GETD1S 8
	CALL __CPD10
	BRNE PC+3
	JMP _0x2000067
	RJMP _0x2000066
_0x2000067:
_0x2000064:
	SBRS R16,0
	RJMP _0x2000079
_0x200007A:
	CPI  R21,0
	BRNE PC+3
	JMP _0x200007C
	SUBI R21,LOW(1)
	LDI  R30,LOW(32)
	ST   -Y,R30
	LDD  R26,Y+18
	LDD  R27,Y+18+1
	LDD  R30,Y+20
	LDD  R31,Y+20+1
	ICALL
	RJMP _0x200007A
_0x200007C:
_0x2000079:
_0x200007D:
_0x2000039:
	LDI  R17,LOW(0)
_0x2000037:
_0x2000021:
	RJMP _0x200001C
_0x200001E:
	LDD  R26,Y+17
	LDD  R27,Y+17+1
	CALL __GETW1P
	CALL __LOADLOCR6
	ADIW R28,25
	RET
; .FEND
_printf:
; .FSTART _printf
	PUSH R15
	MOV  R15,R24
	SBIW R28,6
	ST   -Y,R17
	ST   -Y,R16
	MOVW R26,R28
	ADIW R26,4
	CALL __ADDW2R15
	MOVW R16,R26
	LDI  R30,LOW(0)
	STD  Y+4,R30
	STD  Y+4+1,R30
	STD  Y+6,R30
	STD  Y+6+1,R30
	MOVW R26,R28
	ADIW R26,8
	CALL __ADDW2R15
	CALL __GETW1P
	ST   -Y,R31
	ST   -Y,R30
	ST   -Y,R17
	ST   -Y,R16
	LDI  R30,LOW(_put_usart_G100)
	LDI  R31,HIGH(_put_usart_G100)
	ST   -Y,R31
	ST   -Y,R30
	MOVW R26,R28
	ADIW R26,8
	CALL __print_G100
	LDD  R17,Y+1
	LDD  R16,Y+0
	ADIW R28,8
	POP  R15
	RET
; .FEND

	.CSEG

	.CSEG
_strlen:
; .FSTART _strlen
	ST   -Y,R27
	ST   -Y,R26
    ld   r26,y+
    ld   r27,y+
    clr  r30
    clr  r31
strlen0:
    ld   r22,x+
    tst  r22
    breq strlen1
    adiw r30,1
    rjmp strlen0
strlen1:
    ret
; .FEND
_strlenf:
; .FSTART _strlenf
	ST   -Y,R27
	ST   -Y,R26
    clr  r26
    clr  r27
    ld   r30,y+
    ld   r31,y+
strlenf0:
	lpm  r0,z+
    tst  r0
    breq strlenf1
    adiw r26,1
    rjmp strlenf0
strlenf1:
    movw r30,r26
    ret
; .FEND

	.DSEG
_rawData:
	.BYTE 0xA8
_ram_segment:
	.BYTE 0x1000
_c25_addr:
	.BYTE 0x2
_c25_wradd:
	.BYTE 0x2
_c25_wrdat:
	.BYTE 0x2
_c25_datrd:
	.BYTE 0x2
_c25_cycle:
	.BYTE 0x4
_c25_dump_data:
	.BYTE 0x40

	.CSEG

	.CSEG
__ADDW2R15:
	CLR  R0
	ADD  R26,R15
	ADC  R27,R0
	RET

__ANEGD1:
	COM  R31
	COM  R22
	COM  R23
	NEG  R30
	SBCI R31,-1
	SBCI R22,-1
	SBCI R23,-1
	RET

__ASRW4:
	ASR  R31
	ROR  R30
__ASRW3:
	ASR  R31
	ROR  R30
__ASRW2:
	ASR  R31
	ROR  R30
	ASR  R31
	ROR  R30
	RET

__ASRW8:
	MOV  R30,R31
	CLR  R31
	SBRC R30,7
	SER  R31
	RET

__CWD1:
	MOV  R22,R31
	ADD  R22,R22
	SBC  R22,R22
	MOV  R23,R22
	RET

__DIVD21U:
	PUSH R19
	PUSH R20
	PUSH R21
	CLR  R0
	CLR  R1
	CLR  R20
	CLR  R21
	LDI  R19,32
__DIVD21U1:
	LSL  R26
	ROL  R27
	ROL  R24
	ROL  R25
	ROL  R0
	ROL  R1
	ROL  R20
	ROL  R21
	SUB  R0,R30
	SBC  R1,R31
	SBC  R20,R22
	SBC  R21,R23
	BRCC __DIVD21U2
	ADD  R0,R30
	ADC  R1,R31
	ADC  R20,R22
	ADC  R21,R23
	RJMP __DIVD21U3
__DIVD21U2:
	SBR  R26,1
__DIVD21U3:
	DEC  R19
	BRNE __DIVD21U1
	MOVW R30,R26
	MOVW R22,R24
	MOVW R26,R0
	MOVW R24,R20
	POP  R21
	POP  R20
	POP  R19
	RET

__MODD21U:
	RCALL __DIVD21U
	MOVW R30,R26
	MOVW R22,R24
	RET

__GETW1P:
	LD   R30,X+
	LD   R31,X
	SBIW R26,1
	RET

__GETD1P:
	LD   R30,X+
	LD   R31,X+
	LD   R22,X+
	LD   R23,X
	SBIW R26,3
	RET

__GETD1P_INC:
	LD   R30,X+
	LD   R31,X+
	LD   R22,X+
	LD   R23,X+
	RET

__PUTDP1_DEC:
	ST   -X,R23
	ST   -X,R22
	ST   -X,R31
	ST   -X,R30
	RET

__GETW1PF:
	LPM  R0,Z+
	LPM  R31,Z
	MOV  R30,R0
	RET

__GETD1S0:
	LD   R30,Y
	LDD  R31,Y+1
	LDD  R22,Y+2
	LDD  R23,Y+3
	RET

__PUTD1S0:
	ST   Y,R30
	STD  Y+1,R31
	STD  Y+2,R22
	STD  Y+3,R23
	RET

__PUTPARD1:
	ST   -Y,R23
	ST   -Y,R22
	ST   -Y,R31
	ST   -Y,R30
	RET

__CPD10:
	SBIW R30,0
	SBCI R22,0
	SBCI R23,0
	RET

__SAVELOCR6:
	ST   -Y,R21
__SAVELOCR5:
	ST   -Y,R20
__SAVELOCR4:
	ST   -Y,R19
__SAVELOCR3:
	ST   -Y,R18
__SAVELOCR2:
	ST   -Y,R17
	ST   -Y,R16
	RET

__LOADLOCR6:
	LDD  R21,Y+5
__LOADLOCR5:
	LDD  R20,Y+4
__LOADLOCR4:
	LDD  R19,Y+3
__LOADLOCR3:
	LDD  R18,Y+2
__LOADLOCR2:
	LDD  R17,Y+1
	LD   R16,Y
	RET

;END OF CODE MARKER
__END_OF_CODE:
