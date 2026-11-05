.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad19GetGroupControlBackEv
public loc_5411bd
.text segment byte public use32 'CODE'
_ZN4CPad19GetGroupControlBackEv:
cmp word ptr [ecx + 010Eh], 0
je short loc_5411bd
xor al, al
ret
loc_5411bd:
cmp word ptr [ecx + 012h], 0
setne al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
