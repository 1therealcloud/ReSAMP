.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins11GetAtomicIdEP8RpAtomic:near
public _ZN17CVehicleModelInfo25HideAllComponentsAtomicCBEP8RpAtomicPv
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo25HideAllComponentsAtomicCBEP8RpAtomicPv:
push esi
mov esi, dword ptr [esp + 8]
push esi
call near ptr _ZN18CVisibilityPlugins11GetAtomicIdEP8RpAtomic
mov ecx, dword ptr [esp + 010h]
add esp, 4
db 085h,0C8h ; test eax, ecx
setne al
dec al
and eax, 4
mov byte ptr [esi + 2], al
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
