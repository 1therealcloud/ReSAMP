.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __getptd:near
public ?__uncaught_exception@@YA_NXZ
public loc_82713c
public loc_827167
public loc_82716f
public loc_827197
.text segment byte public use32 'CODE'
?__uncaught_exception@@YA_NXZ:
call near ptr __getptd
xor ecx, ecx
cmp dword ptr [eax + 080h], ecx
setne cl
mov al, cl
ret
db 08Bh,044h,024h,04h,085h,0C0h,056h,057h,08Bh,07Ch,024h,010h,074h,056h,08Bh,030h
db 085h,0F6h,074h,050h,081h,03Eh,063h,073h,06Dh,0E0h,075h,01Dh,083h,07Eh,010h,03h
db 075h,017h,081h,07Eh,014h,020h,05h,093h,019h,075h,0Eh,083h,07Eh,01Ch,00h,075h
db 08h,0E8h,04h,0Ah,00h,00h,08Bh,070h,078h
loc_82713c:
db 0FFh,076h,018h,057h,0E8h,0BAh,0A5h,0FFh,0FFh,059h,059h,0E8h,0F1h,09h,00h,00h
db 08Bh,040h,078h,089h,047h,08h,0E8h,0E6h,09h,00h,00h,08Bh,040h,07Ch,089h,047h
db 0Ch,0E8h,0DBh,09h,00h,00h,089h,070h,078h,0EBh,08h
loc_827167:
db 083h,04Fh,08h,0FFh,083h,04Fh,0Ch,0FFh
loc_82716f:
db 0E8h,0C9h,09h,00h,00h,05h,080h,00h,00h,00h,0FFh,08h,0E8h,0BDh,09h,00h
db 00h,083h,0B8h,080h,00h,00h,00h,00h,05Fh,05Eh,07Dh,0Ch,0E8h,0ADh,09h,00h
db 00h,083h,0A0h,080h,00h,00h,00h,00h
loc_827197:
db 033h,0C0h,040h,0C3h
.text ends
end
