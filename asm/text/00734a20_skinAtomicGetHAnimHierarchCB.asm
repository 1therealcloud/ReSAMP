.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RpSkinAtomicGetHAnimHierarchy:near
public _skinAtomicGetHAnimHierarchCB
.text segment byte public use32 'CODE'
_skinAtomicGetHAnimHierarchCB:
mov eax, dword ptr [esp + 4]
push eax
call near ptr RpSkinAtomicGetHAnimHierarchy
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [ecx], eax
add esp, 4
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
