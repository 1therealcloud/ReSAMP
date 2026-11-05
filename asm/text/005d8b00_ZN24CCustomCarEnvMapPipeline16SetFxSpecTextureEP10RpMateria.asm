.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwTextureDestroyP9RwTexture:near
extern _ZN24CCustomCarEnvMapPipeline26ms_specularMapPluginOffsetE:byte
public _ZN24CCustomCarEnvMapPipeline16SetFxSpecTextureEP10RpMaterialP9RwTexture
public loc_5d8b32
public loc_5d8b38
public loc_5d8b48
.text segment byte public use32 'CODE'
_ZN24CCustomCarEnvMapPipeline16SetFxSpecTextureEP10RpMaterialP9RwTexture:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline26ms_specularMapPluginOffsetE]
push esi
mov esi, dword ptr [ecx + eax*1]
test esi, esi
je short loc_5d8b48
push edi
mov edi, dword ptr [esp + 010h]
test edi, edi
je short loc_5d8b38
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_5d8b32
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr [esi + 4], 0
loc_5d8b32:
mov dword ptr [esi + 4], edi
inc dword ptr [edi + 054h]
loc_5d8b38:
mov esi, dword ptr [esi + 4]
test esi, esi
pop edi
je short loc_5d8b48
mov byte ptr [esi + 051h], 011h
mov byte ptr [esi + 050h], 2
loc_5d8b48:
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
