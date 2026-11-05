.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad15GetCarGunUpDownEv
public loc_53fc3f
public loc_53fc44
.text segment byte public use32 'CODE'
_ZN4CPad15GetCarGunUpDownEv:
cmp word ptr [ecx + 010Eh], 0
jne short loc_53fc44
movzx eax, word ptr [ecx + 010Ah]
test eax, eax
jl short loc_53fc44
cmp eax, 2
jle short loc_53fc3f
cmp eax, 3
jne short loc_53fc44
movsx edx, word ptr [ecx + 012h]
movsx eax, word ptr [ecx + 010h]
sub eax, edx
cdq
sub eax, edx
sar eax, 1
ret
loc_53fc3f:
mov ax, word ptr [ecx + 6]
ret
loc_53fc44:
xor ax, ax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
