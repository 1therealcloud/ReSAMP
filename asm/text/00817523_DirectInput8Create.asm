.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern GUID_POV:byte
extern GUID_RxAxis:byte
extern GUID_RyAxis:byte
extern GUID_RzAxis:byte
extern GUID_Slider:byte
extern GUID_XAxis:byte
extern GUID_YAxis:byte
extern GUID_ZAxis:byte
extern __imp_DirectInput8Create:byte
public DirectInput8Create
public DIMouseDataObjectFormat
public loc_8175e0
.text segment byte public use32 'CODE'
DirectInput8Create:
jmp dword ptr ds:[__imp_DirectInput8Create]
int 3
int 3
int 3
int 3
int 3
int 3
int 3
DIMouseDataObjectFormat:
add al, 088h
test dword ptr [eax], eax
add byte ptr [eax], al
add byte ptr [eax], al
add edi, edi
inc dword ptr [eax]
add byte ptr [eax], al
add byte ptr [eax], al
hlt
xchg dword ptr [ebp + 0400h], eax
add byte ptr [ebx], al
db 0FFh,0FFh,00h,00h,00h,00h,00h,0E4h,087h,085h,00h,08h,00h,00h,00h,03h
db 0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h,0Ch,00h,00h,00h,0Ch
db 0FFh,0FFh,00h,00h,00h,00h,00h,00h,00h,00h,00h,0Dh,00h,00h,00h,0Ch
db 0FFh,0FFh,00h,00h,00h,00h,00h,00h,00h,00h,00h,0Eh,00h,00h,00h,0Ch
db 0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h,0Fh,00h,00h,00h,0Ch
db 0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h,010h,00h,00h,00h,0Ch
db 0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h,011h,00h,00h,00h,0Ch
db 0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h,012h,00h,00h,00h,0Ch
db 0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h,013h,00h,00h,00h,0Ch
db 0FFh,0FFh,080h,00h,00h,00h,00h
loc_8175e0:
dd offset GUID_XAxis
db 00h,00h,00h,00h,03h,0FFh,0FFh,080h,00h,01h,00h,00h
dd offset GUID_YAxis
db 04h,00h,00h,00h,03h,0FFh,0FFh,080h,00h,01h,00h,00h
dd offset GUID_ZAxis
db 08h,00h,00h,00h,03h,0FFh,0FFh,080h,00h,01h,00h,00h
dd offset GUID_RxAxis
db 0Ch,00h,00h,00h,03h,0FFh,0FFh,080h,00h,01h,00h,00h
dd offset GUID_RyAxis
db 010h,00h,00h,00h,03h,0FFh,0FFh,080h,00h,01h,00h,00h
dd offset GUID_RzAxis
db 014h,00h,00h,00h,03h,0FFh,0FFh,080h,00h,01h,00h,00h
dd offset GUID_Slider
db 018h,00h,00h,00h,03h,0FFh,0FFh,080h,00h,01h,00h,00h
dd offset GUID_Slider
db 01Ch,00h,00h,00h,03h,0FFh,0FFh,080h,00h,01h,00h,00h
dd offset GUID_POV
db 020h,00h,00h,00h,010h,0FFh,0FFh,080h,00h,00h,00h,00h
dd offset GUID_POV
db 024h,00h,00h,00h,010h,0FFh,0FFh,080h,00h,00h,00h,00h
dd offset GUID_POV
db 028h,00h,00h,00h,010h,0FFh,0FFh,080h,00h,00h,00h,00h
dd offset GUID_POV
db 02Ch,00h,00h,00h,010h,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 030h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 031h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 032h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 033h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 034h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 035h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 036h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 037h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 038h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 039h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 03Ah,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 03Bh,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 03Ch,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 03Dh,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 03Eh,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 03Fh,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 040h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 041h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 042h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 043h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 044h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 045h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 046h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 047h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 048h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 049h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 04Ah,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 04Bh,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 04Ch,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 04Dh,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 04Eh,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 04Fh,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 050h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 051h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 052h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 053h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 054h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 055h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 056h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 057h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 058h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 059h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 05Ah,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 05Bh,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 05Ch,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 05Dh,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 05Eh,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 05Fh,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 060h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 061h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 062h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 063h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 064h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 065h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 066h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 067h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 068h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 069h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 06Ah,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 06Bh,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 06Ch,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 06Dh,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 06Eh,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 06Fh,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 070h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 071h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 072h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 073h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 074h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 075h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 076h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 077h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 078h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 079h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 07Ah,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 07Bh,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 07Ch,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 07Dh,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 07Eh,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 07Fh,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 080h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 081h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 082h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 083h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 084h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 085h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 086h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 087h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 088h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 089h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 08Ah,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 08Bh,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 08Ch,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 08Dh,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 08Eh,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 08Fh,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 090h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 091h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 092h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 093h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 094h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 095h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 096h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 097h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 098h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 099h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 09Ah,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 09Bh,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 09Ch,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 09Dh,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 09Eh,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 09Fh,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 0A0h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 0A1h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 0A2h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 0A3h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 0A4h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 0A5h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 0A6h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 0A7h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 0A8h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 0A9h,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 0AAh,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 0ABh,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 0ACh,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 0ADh,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 0AEh,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h,00h,00h,00h,00h
db 0AFh,00h,00h,00h,0Ch,0FFh,0FFh,080h,00h,00h,00h,00h
dd offset GUID_XAxis
db 0B0h,00h,00h,00h,03h,0FFh,0FFh,080h,00h,02h,00h,00h
dd offset GUID_YAxis
db 0B4h,00h,00h,00h,03h,0FFh,0FFh,080h,00h,02h,00h,00h
dd offset GUID_ZAxis
db 0B8h,00h,00h,00h,03h,0FFh,0FFh,080h,00h,02h,00h,00h
dd offset GUID_RxAxis
db 0BCh,00h,00h,00h,03h,0FFh,0FFh,080h,00h,02h,00h,00h
dd offset GUID_RyAxis
db 0C0h,00h,00h,00h,03h,0FFh,0FFh,080h,00h,02h,00h,00h
dd offset GUID_RzAxis
db 0C4h,00h,00h,00h,03h,0FFh,0FFh,080h,00h,02h,00h,00h
dd offset GUID_Slider
db 018h,00h,00h,00h,03h,0FFh,0FFh,080h,00h,02h,00h,00h
dd offset GUID_Slider
db 01Ch,00h,00h,00h,03h,0FFh,0FFh,080h,00h,02h,00h,00h
dd offset GUID_XAxis
db 0D0h,00h,00h,00h,03h,0FFh,0FFh,080h,00h,03h,00h,00h
dd offset GUID_YAxis
db 0D4h,00h,00h,00h,03h,0FFh,0FFh,080h,00h,03h,00h,00h
dd offset GUID_ZAxis
db 0D8h,00h,00h,00h,03h,0FFh,0FFh,080h,00h,03h,00h,00h
dd offset GUID_RxAxis
db 0DCh,00h,00h,00h,03h,0FFh,0FFh,080h,00h,03h,00h,00h
dd offset GUID_RyAxis
db 0E0h,00h,00h,00h,03h,0FFh,0FFh,080h,00h,03h,00h,00h
dd offset GUID_RzAxis
db 0E4h,00h,00h,00h,03h,0FFh,0FFh,080h,00h,03h,00h,00h
dd offset GUID_Slider
db 018h,00h,00h,00h,03h,0FFh,0FFh,080h,00h,03h,00h,00h
dd offset GUID_Slider
db 01Ch,00h,00h,00h,03h,0FFh,0FFh,080h,00h,03h,00h,00h
dd offset GUID_XAxis
db 0F0h,00h,00h,00h,03h,0FFh,0FFh,080h,00h,04h,00h,00h
dd offset GUID_YAxis
db 0F4h,00h,00h,00h,03h,0FFh,0FFh,080h,00h,04h,00h,00h
dd offset GUID_ZAxis
db 0F8h,00h,00h,00h,03h,0FFh,0FFh,080h,00h,04h,00h,00h
dd offset GUID_RxAxis
db 0FCh,00h,00h,00h,03h,0FFh,0FFh,080h,00h,04h,00h,00h
dd offset GUID_RyAxis
db 00h,01h,00h,00h,03h,0FFh,0FFh,080h,00h,04h,00h,00h
dd offset GUID_RzAxis
db 04h,01h,00h,00h,03h,0FFh,0FFh,080h,00h,04h,00h,00h
dd offset GUID_Slider
db 018h,00h,00h,00h,03h,0FFh,0FFh,080h,00h,04h,00h,00h
dd offset GUID_Slider
db 01Ch,00h,00h,00h,03h,0FFh,0FFh,080h,00h,04h,00h,00h
.text ends
end
