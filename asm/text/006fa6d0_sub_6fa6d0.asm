.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_6fa6d0
public loc_6fa6d7
.text segment byte public use32 'CODE'
sub_6fa6d0:
mov eax, ecx
xor edx, edx
or ecx, 0FFFFFFFFh
loc_6fa6d7:
mov dword ptr [eax + edx*4], ecx
mov dword ptr [eax + edx*4 + 010h], ecx
inc edx
cmp edx, 4
jl short loc_6fa6d7
mov byte ptr [eax + 020h], 0
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
