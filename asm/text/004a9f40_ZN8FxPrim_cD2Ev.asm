.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV8FxPrim_c:byte
public _ZN8FxPrim_cD2Ev
.text segment byte public use32 'CODE'
_ZN8FxPrim_cD2Ev:
xor eax, eax
mov dword ptr [ecx], offset _ZTV8FxPrim_c
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], eax
ret
db 090h
.text ends
end
