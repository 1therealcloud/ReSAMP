.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6F9E10
public loc_6f9e15
.text segment byte public use32 'CODE'
_sub_6F9E10:
xor eax, eax
or edx, 0FFFFFFFFh
loc_6f9e15:
mov dword ptr [ecx + eax*4], edx
mov dword ptr [ecx + eax*4 + 010h], edx
inc eax
cmp eax, 4
jl short loc_6f9e15
mov byte ptr [ecx + 020h], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
