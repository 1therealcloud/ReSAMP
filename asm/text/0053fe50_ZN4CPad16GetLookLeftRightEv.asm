.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad16GetLookLeftRightEv
public loc_53fe5e
.text segment byte public use32 'CODE'
_ZN4CPad16GetLookLeftRightEv:
cmp word ptr [ecx + 010Eh], 0
je short loc_53fe5e
xor ax, ax
ret
loc_53fe5e:
movsx eax, word ptr [ecx + 0Eh]
movsx ecx, word ptr [ecx + 0Ah]
sub eax, ecx
cdq
sub eax, edx
sar eax, 1
ret
db 090h,090h
.text ends
end
