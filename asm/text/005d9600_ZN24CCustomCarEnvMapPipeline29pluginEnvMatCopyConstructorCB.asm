.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CCustomCarEnvMapPipeline21fakeEnvMapPipeMatDataE:byte
extern _ZN24CCustomCarEnvMapPipeline24m_gEnvMapPipeMatDataPoolE:byte
extern _ZN5CPoolI28CustomEnvMapPipeMaterialDataS0_E3NewEv:near
public _ZN24CCustomCarEnvMapPipeline29pluginEnvMatCopyConstructorCBEPvPKvii
public loc_5d963c
public loc_5d9652
.text segment byte public use32 'CODE'
_ZN24CCustomCarEnvMapPipeline29pluginEnvMatCopyConstructorCBEPvPKvii:
mov eax, dword ptr [esp + 8]
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
mov ebp, dword ptr [esp + 014h]
push esi
mov esi, dword ptr [eax + ebp*1]
test esi, esi
mov eax, dword ptr [ebx + ebp*1]
je short loc_5d9652
test eax, eax
jne short loc_5d963c
mov ecx, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline24m_gEnvMapPipeMatDataPoolE]
call near ptr _ZN5CPoolI28CustomEnvMapPipeMaterialDataS0_E3NewEv
test eax, eax
mov dword ptr [ebx + ebp*1], eax
jne short loc_5d963c
pop esi
mov dword ptr [ebx + ebp*1], offset _ZN24CCustomCarEnvMapPipeline21fakeEnvMapPipeMatDataE
pop ebp
mov eax, ebx
pop ebx
ret
loc_5d963c:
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
loc_5d9652:
pop esi
pop ebp
mov eax, ebx
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
