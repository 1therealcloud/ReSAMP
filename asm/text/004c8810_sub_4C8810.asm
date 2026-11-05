.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z25RpMatFXMaterialGetEffectsPK10RpMaterial:near
public _sub_4C8810
public loc_4c8835
.text segment byte public use32 'CODE'
_sub_4C8810:
push esi
mov esi, dword ptr [esp + 8]
push esi
call near ptr _Z25RpMatFXMaterialGetEffectsPK10RpMaterial
add esp, 4
test eax, eax
je short loc_4c8835
push esi
call near ptr _Z25RpMatFXMaterialGetEffectsPK10RpMaterial
mov ecx, dword ptr [esp + 010h]
add esp, 4
mov dword ptr [ecx], eax
xor eax, eax
pop esi
ret
loc_4c8835:
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
