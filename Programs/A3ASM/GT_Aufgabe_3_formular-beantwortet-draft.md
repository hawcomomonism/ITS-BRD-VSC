[text](<../../../../../../../../chicken/GT Übung 03.md>)


Uint32 = 0 to 4.294.967.295
int32 = -2.147.483.648 to 2.147.483.647

### Aufgabe 1

#### Anw-01 - Anw-02

Register R0
00 00 00 12

Register R1
FF FF FF FF 80

####  Anw-03

Adresse
08 00 02 30

Inhalt
12 34 56 78

CPU Anweisung
ldr  r0, \[pc, #56\]  ; And instructions at the location @ (0x8000230) afterwards

#### Anw-04 - Anw-05
Adresse
20 00 00 0C

Inhalt
00 00 00 22

Anzahl geladener Bits
16

#### Anw-06

Inhalt
00 00 00 3e

Anzahl geladener Bits
32

#### Anw-07

Adresse
20 00 00 10 ; (Weil Konstante minus die andere wird zu #4)

Inhalt
47 11 12 34 ; Weil wir speichern den Wert in r2 mit 4 byte offset also in Memoryadresse von VariableC.

Anzahl geladener Bits.
32

#### Anw-08

MeinHalbWortFeld
Adresse
20 00 00 14 oder 08 00 02 38

Anzahl der Elemente
6

Anzahl bytes pro Element
2


MeinWortFeld
Adresse
20 00 00 20  oder 08 00 02 3c

Anzahl der Elemente
6

Anzahl bytes pro Element
4

MeinTextFeld
20 00 00 38  oder 08 00 02 44

Anzahl der Elemente
8

Anzahl bytes pro Element
1

#### Anw-09 - Anw-10

Register R1 nach Anw-09
00 00 00 22

Register R2 nach Anw-10
00 00 00 3e

#### Anw-11 - Anw-12

Register R4 nach Anw-12
00 00 00 45

Nr. (beginnend mit 0) des von Anw-12 gelesenen Elements:
5

#### Anw-13

Register R0 Wert:
20 00 00 16

Register R5 Wert:
00 00 00 3e


Nr. (beginnend mit 0) des von Anw-13 gelesenen Elements:
1

#### Anw-14

Register R0 Wert:
20 00 00 18

Register R6 Wert:
00 00 ff cc

Nr. (beginnend mit 0) des von Anw-13 gelesenen Elements:
2

#### Anw-15

Register R0 Wert:
20 00 00 1a

Adresse des überschriebenen Wertes:
20 00 00 1a

Nr. (beginnend mit 0) des von Anw-13 gelesenen Elements:
3


#### Anw-16 - Anw-19

Register 1
Hex:
0x12345678

Binär:
0001 0010 0011 0100 0101 0110 0111 1000

Unsigned:
16^7 * 1 + 16^6 * 2 + 16^5 * 3 + 16^4 * 4 + 16^3 * 5 + 16^2 * 6 + 16^1 * 7 + 16^0 * 8
120 + 1536 + 20480 + 262144 + 3145728 + 33664432 + 268435456
22136 + 262144 + 3145728 + 33664432 + 268435456
= 305419896

Signed:
= 305419896

Register 2
Hex:
0x9dca5986

Binär:
1001 1101 1100 1010 0101 1001 1000 0110

Unsigned:
= 2647284102

Signed:
1001 1101 1100 1010 0101 1001 1000 0110
0110 0010 0011 0101 1010 0110 0111 1001 +
0000 0000 0000 0000 0000 0000 0000 0001
0000 0000 0000 0000 0000 0000 0000 0010
0110 0010 0011 0101 1010 0110 0111 1010 =
0x6235a67a
= -1647683194

Register 3
Hex:
0xaffeaffe

Binär:
1010 1111 1111 1110 1010 1111 1111 1110

Unsigned:
= 2952703998

Signed:
1010 1111 1111 1110 1010 1111 1111 1110
0101 0000 0000 0001 0101 0000 0000 0001+
0000 0000 0000 0000 0000 0000 0000 0001
0101 0000 0000 0001 0101 0000 0000 0010 =
0x50015002
= -1342263298

Statusregister:
N = 1
Z = 0
C = 0
V = 0
Q = 0
1000 0001
[ N GE=0 EXC=0 T ]

Ergebnis Signed: ok
Ergebnis Unsigned: ok

#### Anw-20 - Anw-22

Register 1
Hex:
0xCC000000

Binär:
1100 1100 0000 0000 0000 0000 0000 0000

Unsigned:
= 3422552064

Signed:
1100 1100 0000 0000 0000 0000 0000 0000
0011 0011 1111 1111 1111 1111 1111 1111
0000 0000 0000 0000 0000 0000 0000 0001 +
0000 0011 1111 1111 1111 1111 1111 1110
0011 0100 0000 0000 0000 0000 0000 0000
0x34000000
= -872415232

Register 2
Hex:
0x4E000000

Binär:
0100 1110 0000 0000 0000 0000 0000 0000

Unsigned:
= 1308622848

Signed:
= 1308622848

Register 3
Hex:
0x7E000000

Binär:
0111 1110 0000 0000 0000 0000 0000 0000

Unsigned:
= 2113929216

Signed:
= 2113929216

Statusregister:
N = 0
Z = 0
C = 1
V = 1
Q = 0
0011 0001
[ C V GE=0 EXC=0 T ]


-872415232-1308622848 = -2181038080

Ergebnis Signed: not ok (33554432 too much)
Ergebnis Unsigned: ok


#### Anw-23 - Anw-25

Register 1
Hex:
0x27000000

Binär:
0010 0111 0000 0000 0000 0000 0000 0000

Unsigned:
= 654311424

Signed:
= 654311424

Register 2
Hex:
0x4E000000

Binär:
0100 0101 0000 0000 0000 0000 0000 0000

Unsigned:
= 1157627904

Signed:
= 1157627904

Register 3
Hex:
0xE2000000

Binär:
1110 0010 0000 0000 0000 0000 0000 0000

Unsigned:
= 3791650816

Signed:
1110 0010 0000 0000 0000 0000 0000 0000
0001 1101 1111 1111 1111 1111 1111 1111
0000 0000 0000 0000 0000 0000 0000 0001 +
0000 0011 1111 1111 1111 1111 1111 1110
0001 1110 0000 0000 0000 0000 0000 0000
0x1E000000
= -503316480

Statusregister:
N = 1
Z = 0
C = 0
V = 0
Q = 0
1000 0001
[ N GE=0 EXC=0 T ]

Ergebnis Signed: ok
Ergebnis Unsigned: ok
