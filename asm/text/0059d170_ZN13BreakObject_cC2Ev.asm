.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN13BreakObject_cC2Ev
.text segment byte public use32 'CODE'
_ZN13BreakObject_cC2Ev:
mov eax, ecx
xor ecx, ecx
mov byte ptr [eax], cl
mov byte ptr [eax + 1], cl
mov dword ptr [eax + 8], ecx
ret
db 090h,090h,090h
.text ends
end
