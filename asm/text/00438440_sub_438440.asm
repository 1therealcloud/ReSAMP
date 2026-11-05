.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK11CPedScanner20GetClosestPedInRangeEv:near
public _sub_438440
.text segment byte public use32 'CODE'
_sub_438440:
add ecx, 0124h
jmp near ptr _ZNK11CPedScanner20GetClosestPedInRangeEv
db 090h,090h,090h,090h,090h
.text ends
end
