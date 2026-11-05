.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4f4ce0
public loc_4f4d01
.text segment byte public use32 'CODE'
sub_4f4ce0:
mov ax, word ptr [ecx + 045Ch]
test ax, ax
je short loc_4f4d01
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je short loc_4f4d01
mov al, byte ptr [ecx + 036h]
and al, 0F8h
cmp al, 028h
je short loc_4f4d01
mov eax, 1
ret
loc_4f4d01:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
