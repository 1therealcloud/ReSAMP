.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins13SetAtomicFlagEP8RpAtomict:near
public _ZN17CVehicleModelInfo15SetAtomicFlagCBEP8RwObjectPv
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo15SetAtomicFlagCBEP8RwObjectPv:
mov eax, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
push eax
push esi
call near ptr _ZN18CVisibilityPlugins13SetAtomicFlagEP8RpAtomict
add esp, 8
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
