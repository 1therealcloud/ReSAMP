.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad22GetGroupControlForwardEv
public loc_54119d
.text segment byte public use32 'CODE'
_ZN4CPad22GetGroupControlForwardEv:
cmp word ptr [ecx + 010Eh], 0
je short loc_54119d
xor al, al
ret
loc_54119d:
cmp word ptr [ecx + 010h], 0
setne al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
