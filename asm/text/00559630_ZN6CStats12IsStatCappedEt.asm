.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN6CStats12IsStatCappedEt
public loc_559724
.text segment byte public use32 'CODE'
_ZN6CStats12IsStatCappedEt:
mov ax, word ptr [esp + 4]
db 066h,03Dh,041h,00h ; cmp ax, 0x41
je near ptr loc_559724
db 066h,03Dh,042h,00h ; cmp ax, 0x42
je near ptr loc_559724
db 066h,03Dh,043h,00h ; cmp ax, 0x43
je near ptr loc_559724
db 066h,03Dh,015h,00h ; cmp ax, 0x15
je near ptr loc_559724
db 066h,03Dh,016h,00h ; cmp ax, 0x16
je near ptr loc_559724
db 066h,03Dh,017h,00h ; cmp ax, 0x17
je near ptr loc_559724
db 066h,03Dh,018h,00h ; cmp ax, 0x18
je near ptr loc_559724
db 066h,03Dh,019h,00h ; cmp ax, 0x19
je near ptr loc_559724
db 066h,03Dh,045h,00h ; cmp ax, 0x45
je near ptr loc_559724
db 066h,03Dh,046h,00h ; cmp ax, 0x46
je near ptr loc_559724
db 066h,03Dh,047h,00h ; cmp ax, 0x47
je near ptr loc_559724
db 066h,03Dh,048h,00h ; cmp ax, 0x48
je short loc_559724
db 066h,03Dh,049h,00h ; cmp ax, 0x49
je short loc_559724
db 066h,03Dh,04Ah,00h ; cmp ax, 0x4a
je short loc_559724
db 066h,03Dh,04Bh,00h ; cmp ax, 0x4b
je short loc_559724
db 066h,03Dh,04Ch,00h ; cmp ax, 0x4c
je short loc_559724
db 066h,03Dh,04Dh,00h ; cmp ax, 0x4d
je short loc_559724
db 066h,03Dh,04Eh,00h ; cmp ax, 0x4e
je short loc_559724
db 066h,03Dh,04Fh,00h ; cmp ax, 0x4f
je short loc_559724
db 066h,03Dh,050h,00h ; cmp ax, 0x50
je short loc_559724
cmp ax, 0A4h
je short loc_559724
cmp ax, 0A5h
je short loc_559724
cmp ax, 0A0h
je short loc_559724
cmp ax, 0DFh
je short loc_559724
cmp ax, 0E1h
je short loc_559724
cmp ax, 0E5h
je short loc_559724
cmp ax, 0E9h
je short loc_559724
cmp ax, 0F1h
je short loc_559724
cmp ax, 0F2h
je short loc_559724
cmp ax, 0F3h
je short loc_559724
cmp ax, 0F4h
je short loc_559724
cmp ax, 0E6h
je short loc_559724
xor al, al
ret
loc_559724:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
