.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z25RpMatFXMaterialGetEffectsPK10RpMaterial:near
extern _ZN24CCustomCarEnvMapPipeline15SetFxEnvTextureEP10RpMaterialP9RwTexture:near
extern _ZN24CCustomCarEnvMapPipeline21ms_envMapPluginOffsetE:byte
extern _ZN24CCustomCarEnvMapPipeline26ms_specularMapPluginOffsetE:byte
extern fZero:byte
extern unk_859a3c:byte
public _ZN24CCustomCarEnvMapPipeline23CustomPipeMaterialSetupEP10RpMaterialPv
public loc_5da585
public loc_5da5c4
public loc_5da5cf
public loc_5da5f9
.text segment byte public use32 'CODE'
_ZN24CCustomCarEnvMapPipeline23CustomPipeMaterialSetupEP10RpMaterialPv:
push esi
mov esi, dword ptr [esp + 8]
push esi
mov dword ptr [esi + 010h], 0
call near ptr _Z25RpMatFXMaterialGetEffectsPK10RpMaterial
add esp, 4
cmp eax, 2
jne short loc_5da585
push 0
push esi
call near ptr _ZN24CCustomCarEnvMapPipeline15SetFxEnvTextureEP10RpMaterialP9RwTexture
add esp, 8
loc_5da585:
mov eax, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline21ms_envMapPluginOffsetE]
mov ecx, dword ptr [eax + esi*1]
xor edx, edx
test ecx, ecx
je short loc_5da5cf
movzx eax, byte ptr [ecx + 4]
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_859a3c]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_5da5cf
test ecx, ecx
je short loc_5da5cf
mov eax, dword ptr [ecx + 8]
test eax, eax
je short loc_5da5cf
test ecx, ecx
je short loc_5da5c4
mov ecx, dword ptr [ecx + 8]
loc_5da5c4:
mov al, byte ptr [ecx + 010h]
xor edx, edx
cmp al, 078h
sete dl
inc edx
loc_5da5cf:
mov ecx, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline26ms_specularMapPluginOffsetE]
mov ecx, dword ptr [ecx + esi*1]
test ecx, ecx
je short loc_5da5f9
fld dword ptr [ecx]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_5da5f9
test ecx, ecx
je short loc_5da5f9
mov eax, dword ptr [ecx + 4]
test eax, eax
je short loc_5da5f9
or edx, 4
loc_5da5f9:
mov eax, dword ptr [esi + 010h]
and eax, 0FFFFFFF8h
or eax, edx
mov dword ptr [esi + 010h], eax
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
