.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV12CTaskComplex:byte
public _ZN12CTaskComplexC2Ev
.text segment byte public use32 'CODE'
_ZN12CTaskComplexC2Ev:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax], offset _ZTV12CTaskComplex
mov dword ptr [eax + 8], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
