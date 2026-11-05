.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad17GetHydraulicsJumpEv
public loc_53ff7d
.text segment byte public use32 'CODE'
_ZN4CPad17GetHydraulicsJumpEv:
cmp word ptr [ecx + 010Eh], 0
je short loc_53ff7d
xor al, al
ret
loc_53ff7d:
cmp word ptr [ecx + 026h], 0
setne al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
