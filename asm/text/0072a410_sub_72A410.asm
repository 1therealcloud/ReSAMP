.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_72A410
public loc_72a430
.text segment byte public use32 'CODE'
_sub_72A410:
mov ax, word ptr [esp + 4]
db 066h,03Dh,04h,00h ; cmp ax, 4
je short loc_72a430
db 066h,03Dh,0Fh,00h ; cmp ax, 0xf
je short loc_72a430
db 066h,03Dh,0Ch,00h ; cmp ax, 0xc
je short loc_72a430
db 066h,03Dh,07h,00h ; cmp ax, 7
je short loc_72a430
xor eax, eax
ret
loc_72a430:
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
