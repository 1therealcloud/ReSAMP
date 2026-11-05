.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ___CxxDetectRethrow
public loc_8271c6
public loc_827237
public loc_82724d
.text segment byte public use32 'CODE'
___CxxDetectRethrow:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_8271c6
mov eax, dword ptr [eax]
cmp dword ptr [eax], 0E06D7363h
jne short loc_8271c6
cmp dword ptr [eax + 010h], 3
jne short loc_8271c6
cmp dword ptr [eax + 014h], 019930520h
jne short loc_8271c6
cmp dword ptr [eax + 01Ch], 0
jne short loc_8271c6
xor eax, eax
inc eax
ret
loc_8271c6:
xor eax, eax
ret
db 056h,08Bh,074h,024h,08h,083h,07Eh,08h,0FFh,074h,079h,056h,0E8h,06Eh,0A5h,0FFh
db 0FFh,083h,07Ch,024h,010h,00h,059h,075h,055h,0E8h,056h,09h,00h,00h,08Bh,040h
db 078h,081h,038h,063h,073h,06Dh,0E0h,075h,045h,0E8h,046h,09h,00h,00h,08Bh,040h
db 078h,083h,078h,010h,03h,075h,037h,0E8h,038h,09h,00h,00h,08Bh,040h,078h,081h
db 078h,014h,020h,05h,093h,019h,075h,026h,0E8h,027h,09h,00h,00h,08Bh,040h,078h
db 0FFh,070h,018h,0E8h,06h,0A5h,0FFh,0FFh,085h,0C0h,059h,074h,011h,06Ah,01h,0E8h
db 010h,09h,00h,00h,0FFh,070h,078h,0E8h,059h,0FEh,0FFh,0FFh,059h,059h
loc_827237:
db 0E8h,01h,09h,00h,00h,08Bh,04Eh,08h,089h,048h,078h,0E8h,0F6h,08h,00h,00h
db 08Bh,04Eh,0Ch,089h,048h,07Ch
loc_82724d:
db 05Eh,0C3h,06Ah,010h,058h,0C3h
.text ends
end
