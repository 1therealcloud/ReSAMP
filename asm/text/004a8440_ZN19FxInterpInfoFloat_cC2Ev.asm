.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV19FxInterpInfoFloat_c:byte
public _ZN19FxInterpInfoFloat_cC2Ev
.text segment byte public use32 'CODE'
_ZN19FxInterpInfoFloat_cC2Ev:
mov eax, ecx
xor ecx, ecx
mov byte ptr [eax + 4], cl
mov dword ptr [eax + 8], ecx
mov dword ptr [eax], offset _ZTV19FxInterpInfoFloat_c
mov dword ptr [eax + 0Ch], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
