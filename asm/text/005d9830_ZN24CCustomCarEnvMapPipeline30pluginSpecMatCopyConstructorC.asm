.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPool_CustomSpecMapPipeMaterialData__allocate:near
extern _ZN24CCustomCarEnvMapPipeline25m_gSpecMapPipeMatDataPoolE:byte
extern _ZN24CCustomCarEnvMapPipeline26ms_specularMapPluginOffsetE:byte
public _ZN24CCustomCarEnvMapPipeline30pluginSpecMatCopyConstructorCBEPvPKvii
public loc_5d9861
public loc_5d9872
.text segment byte public use32 'CODE'
_ZN24CCustomCarEnvMapPipeline30pluginSpecMatCopyConstructorCBEPvPKvii:
mov eax, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline26ms_specularMapPluginOffsetE]
mov ecx, dword ptr [esp + 8]
push ebx
mov ebx, dword ptr [esp + 8]
push esi
mov esi, dword ptr [eax + ecx*1]
test esi, esi
push edi
lea edi, [eax + ebx*1]
mov eax, dword ptr [edi]
je short loc_5d9872
test eax, eax
jne short loc_5d9861
mov ecx, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline25m_gSpecMapPipeMatDataPoolE]
call near ptr CPool_CustomSpecMapPipeMaterialData__allocate
test eax, eax
mov dword ptr [edi], eax
je short loc_5d9872
loc_5d9861:
mov edx, dword ptr [esi]
mov dword ptr [eax], edx
mov esi, dword ptr [esi + 4]
test esi, esi
mov dword ptr [eax + 4], esi
je short loc_5d9872
inc dword ptr [esi + 054h]
loc_5d9872:
pop edi
pop esi
mov eax, ebx
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
