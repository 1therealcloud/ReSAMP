.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad19GetLookBehindForPedEv
public loc_53fecd
.text segment byte public use32 'CODE'
_ZN4CPad19GetLookBehindForPedEv:
cmp word ptr [ecx + 010Eh], 0
je short loc_53fecd
xor al, al
ret
loc_53fecd:
cmp word ptr [ecx + 026h], 0
setne al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
