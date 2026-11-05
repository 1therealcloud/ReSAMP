.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_62F2D0
public loc_62f2fb
.text segment byte public use32 'CODE'
dummy_62F2D0:
mov ax, word ptr [esp + 4]
test ax, ax
je short loc_62f2fb
db 066h,03Dh,02h,00h ; cmp ax, 2
je short loc_62f2fb
db 066h,03Dh,0Dh,00h ; cmp ax, 0xd
je short loc_62f2fb
db 066h,03Dh,06h,00h ; cmp ax, 6
je short loc_62f2fb
db 066h,03Dh,0Bh,00h ; cmp ax, 0xb
je short loc_62f2fb
db 066h,03Dh,011h,00h ; cmp ax, 0x11
je short loc_62f2fb
xor eax, eax
ret
loc_62f2fb:
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
