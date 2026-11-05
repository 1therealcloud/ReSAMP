.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_4212C0
public loc_4212d7
.text segment byte public use32 'CODE'
dummy_4212C0:
mov ax, word ptr [ecx + 012h]
and ax, 07800h
cmp ax, 0800h
je short loc_4212d7
cmp ax, 01000h
je short loc_4212d7
xor eax, eax
ret
loc_4212d7:
mov eax, 1
ret
db 090h,090h,090h
.text ends
end
