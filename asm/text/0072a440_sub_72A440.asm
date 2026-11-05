.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_72A440
public loc_72a454
.text segment byte public use32 'CODE'
_sub_72A440:
mov ax, word ptr [esp + 4]
db 066h,03Dh,010h,00h ; cmp ax, 0x10
je short loc_72a454
db 066h,03Dh,08h,00h ; cmp ax, 8
je short loc_72a454
xor eax, eax
ret
loc_72a454:
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
