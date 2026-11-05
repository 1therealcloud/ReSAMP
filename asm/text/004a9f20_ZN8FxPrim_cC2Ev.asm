.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV8FxPrim_c:byte
public _ZN8FxPrim_cC2Ev
.text segment byte public use32 'CODE'
_ZN8FxPrim_cC2Ev:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax], offset _ZTV8FxPrim_c
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
mov byte ptr [eax + 0Ch], 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
