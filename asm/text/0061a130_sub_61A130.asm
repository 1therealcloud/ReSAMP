.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_61A130
public loc_61a134
.text segment byte public use32 'CODE'
_sub_61A130:
xor edx, edx
xor eax, eax
loc_61a134:
mov dword ptr [ecx + eax*8], edx
mov byte ptr [ecx + eax*8 + 4], dl
inc eax
cmp eax, 010h
jl short loc_61a134
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
