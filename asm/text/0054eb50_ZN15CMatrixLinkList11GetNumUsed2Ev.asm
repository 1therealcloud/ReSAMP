.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN15CMatrixLinkList11GetNumUsed2Ev
public loc_54eb62
public loc_54eb6a
.text segment byte public use32 'CODE'
_ZN15CMatrixLinkList11GetNumUsed2Ev:
mov edx, dword ptr [ecx + 0F8h]
add ecx, 0FCh
xor eax, eax
cmp edx, ecx
je short loc_54eb6a
loc_54eb62:
mov edx, dword ptr [edx + 050h]
inc eax
cmp edx, ecx
jne short loc_54eb62
loc_54eb6a:
ret
db 090h,090h,090h,090h,090h
.text ends
end
