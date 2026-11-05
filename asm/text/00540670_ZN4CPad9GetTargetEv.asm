.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad9GetTargetEv
public loc_540698
public loc_5406a1
.text segment byte public use32 'CODE'
_ZN4CPad9GetTargetEv:
cmp word ptr [ecx + 010Eh], 0
jne short loc_5406a1
movzx eax, word ptr [ecx + 010Ah]
test eax, eax
jl short loc_5406a1
cmp eax, 2
jle short loc_540698
cmp eax, 3
jne short loc_5406a1
cmp word ptr [ecx + 8], 0
setne al
ret
loc_540698:
cmp word ptr [ecx + 0Ch], 0
setne al
ret
loc_5406a1:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
