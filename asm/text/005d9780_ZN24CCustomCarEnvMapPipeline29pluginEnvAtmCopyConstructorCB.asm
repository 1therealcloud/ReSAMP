.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPool_CustomEnvMapPipeAtmData__allocate:near
extern _ZN24CCustomCarEnvMapPipeline24m_gEnvMapPipeAtmDataPoolE:byte
public _ZN24CCustomCarEnvMapPipeline29pluginEnvAtmCopyConstructorCBEPvPKvii
public loc_5d97af
public loc_5d97c5
.text segment byte public use32 'CODE'
_ZN24CCustomCarEnvMapPipeline29pluginEnvAtmCopyConstructorCBEPvPKvii:
mov eax, dword ptr [esp + 8]
push ebx
mov ebx, dword ptr [esp + 010h]
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [eax + ebx*1]
test esi, esi
mov eax, dword ptr [ebx + ebp*1]
je short loc_5d97c5
test eax, eax
jne short loc_5d97af
mov ecx, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline24m_gEnvMapPipeAtmDataPoolE]
call near ptr CPool_CustomEnvMapPipeAtmData__allocate
test eax, eax
mov dword ptr [ebx + ebp*1], eax
je short loc_5d97c5
loc_5d97af:
mov ecx, dword ptr [esp + 01Ch]
mov edx, ecx
push edi
shr ecx, 2
mov edi, eax
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
pop edi
loc_5d97c5:
pop esi
mov eax, ebp
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
