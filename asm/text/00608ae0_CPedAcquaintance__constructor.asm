.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CPedAcquaintance__constructor
.text segment byte public use32 'CODE'
CPedAcquaintance__constructor:
mov eax, ecx
xor ecx, ecx
mov edx, eax
mov dword ptr [edx], ecx
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], ecx
mov dword ptr [edx + 0Ch], ecx
mov dword ptr [edx + 010h], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
