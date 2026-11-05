.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN15CMissionCleanup8FindFreeEv
public loc_4637c4
public loc_4637d5
.text segment byte public use32 'CODE'
_ZN15CMissionCleanup8FindFreeEv:
mov eax, ecx
xor edx, edx
loc_4637c4:
cmp byte ptr [eax], 0
je short loc_4637d5
add eax, 8
inc edx
cmp dx, 04Bh
jb short loc_4637c4
xor eax, eax
loc_4637d5:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
