.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad18GetCarGunLeftRightEv
public loc_53fc7f
public loc_53fc84
.text segment byte public use32 'CODE'
_ZN4CPad18GetCarGunLeftRightEv:
cmp word ptr [ecx + 010Eh], 0
jne short loc_53fc84
movzx eax, word ptr [ecx + 010Ah]
test eax, eax
jl short loc_53fc84
cmp eax, 2
jle short loc_53fc7f
cmp eax, 3
jne short loc_53fc84
movsx eax, word ptr [ecx + 016h]
movsx ecx, word ptr [ecx + 014h]
sub eax, ecx
cdq
sub eax, edx
sar eax, 1
ret
loc_53fc7f:
mov ax, word ptr [ecx + 4]
ret
loc_53fc84:
xor ax, ax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
