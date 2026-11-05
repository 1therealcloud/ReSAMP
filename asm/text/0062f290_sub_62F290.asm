.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_62F290
public loc_62f2bc
.text segment byte public use32 'CODE'
_sub_62F290:
mov ax, word ptr [esp + 4]
db 066h,03Dh,01h,00h ; cmp ax, 1
je short loc_62f2bc
db 066h,03Dh,03h,00h ; cmp ax, 3
je short loc_62f2bc
db 066h,03Dh,0Eh,00h ; cmp ax, 0xe
je short loc_62f2bc
db 066h,03Dh,05h,00h ; cmp ax, 5
je short loc_62f2bc
db 066h,03Dh,0Ah,00h ; cmp ax, 0xa
je short loc_62f2bc
db 066h,03Dh,012h,00h ; cmp ax, 0x12
je short loc_62f2bc
xor eax, eax
ret
loc_62f2bc:
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
