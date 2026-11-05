.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z25RpMatFXMaterialGetEffectsPK10RpMaterial:near
extern _Z35RpMatFXMaterialSetEnvMapCoefficientP10RpMaterialf:near
extern unk_858c54:byte
extern unk_858cdc:byte
public _ZN17CVehicleModelInfo16SetEnvMapCoeffCBEP10RpMaterialPv
public loc_4c88d5
public loc_4c88e8
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo16SetEnvMapCoeffCBEP10RpMaterialPv:
push esi
mov esi, dword ptr [esp + 8]
push esi
call near ptr _Z25RpMatFXMaterialGetEffectsPK10RpMaterial
add esp, 4
cmp eax, 2
jne short loc_4c88e8
mov eax, dword ptr [esp + 0Ch]
fild dword ptr [esp + 0Ch]
test eax, eax
jge short loc_4c88d5
fadd dword ptr ds:[unk_858c54]
loc_4c88d5:
fmul dword ptr ds:[unk_858cdc]
push ecx
fstp dword ptr [esp]
push esi
call near ptr _Z35RpMatFXMaterialSetEnvMapCoefficientP10RpMaterialf
add esp, 8
loc_4c88e8:
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
