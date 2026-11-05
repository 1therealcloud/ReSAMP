.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV12COctTreeBase:byte
public _ZN12COctTreeBaseC2Ev
.text segment byte public use32 'CODE'
_ZN12COctTreeBaseC2Ev:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 01Ch], ecx
mov dword ptr [eax + 020h], ecx
mov dword ptr [eax + 024h], ecx
or edx, 0FFFFFFFFh
mov dword ptr [eax + 0Ah], edx
mov dword ptr [eax + 0Eh], edx
mov dword ptr [eax + 012h], edx
mov dword ptr [eax + 016h], edx
mov byte ptr [eax + 8], cl
mov dword ptr [eax], offset _ZTV12COctTreeBase
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
