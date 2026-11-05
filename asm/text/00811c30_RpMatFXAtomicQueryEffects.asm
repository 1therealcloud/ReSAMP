.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9ab84:byte
public _RpMatFXAtomicQueryEffects
.text segment byte public use32 'CODE'
_RpMatFXAtomicQueryEffects:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c9ab84]
mov eax, dword ptr [ecx + eax*1]
ret
db 090h,090h
.text ends
end
