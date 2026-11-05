.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPool_CustomSpecMapPipeMaterialData__allocate:near
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z13RwTextureReadPKcS0_:near
extern _ZN24CCustomCarEnvMapPipeline25m_gSpecMapPipeMatDataPoolE:byte
extern _ZN24CCustomCarEnvMapPipeline26ms_specularMapPluginOffsetE:byte
extern fZero:byte
public _ZN24CCustomCarEnvMapPipeline25pluginSpecMatStreamReadCBEP8RwStreamiPvii
public loc_5d98ea
.text segment byte public use32 'CODE'
_ZN24CCustomCarEnvMapPipeline25pluginSpecMatStreamReadCBEP8RwStreamiPvii:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline26ms_specularMapPluginOffsetE]
mov edx, dword ptr [esp + 8]
sub esp, 01Ch
push ebx
mov ebx, dword ptr [esp + 024h]
push esi
push edi
lea esi, [ecx + eax*1]
push edx
lea eax, [esp + 010h]
push eax
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[fZero]
add esp, 0Ch
fnstsw ax
test ah, 044h
jnp short loc_5d98ea
lea ecx, [esp + 010h]
push 0
push ecx
call near ptr _Z13RwTextureReadPKcS0_
mov edi, eax
add esp, 8
test edi, edi
je short loc_5d98ea
mov ecx, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline25m_gSpecMapPipeMatDataPoolE]
call near ptr CPool_CustomSpecMapPipeMaterialData__allocate
test eax, eax
mov dword ptr [esi], eax
je short loc_5d98ea
mov dword ptr [eax + 4], edi
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [eax], edx
loc_5d98ea:
pop edi
pop esi
mov eax, ebx
pop ebx
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
