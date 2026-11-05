.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CCustomCarEnvMapPipeline21fakeEnvMapPipeMatDataE:byte
extern _ZN24CCustomCarEnvMapPipeline21ms_envMapPluginOffsetE:byte
extern _ZN24CCustomCarEnvMapPipeline24m_gEnvMapPipeMatDataPoolE:byte
extern _ZN5CPoolI28CustomEnvMapPipeMaterialDataS0_E3NewEv:near
extern __ftol2:near
extern sniperZoomValue:byte
extern unk_c02d1c:byte
extern unk_c02d20:byte
public _sub_5DA3F0
public loc_5da437
public loc_5da44d
.text segment byte public use32 'CODE'
_sub_5DA3F0:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline21ms_envMapPluginOffsetE]
push esi
mov esi, dword ptr [ecx + eax*1]
cmp esi, offset _ZN24CCustomCarEnvMapPipeline21fakeEnvMapPipeMatDataE
push edi
lea edi, [ecx + eax*1]
jne short loc_5da437
mov ecx, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline24m_gEnvMapPipeMatDataPoolE]
call near ptr _ZN5CPoolI28CustomEnvMapPipeMaterialDataS0_E3NewEv
test eax, eax
mov dword ptr [edi], eax
je short loc_5da44d
mov esi, eax
mov eax, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline21fakeEnvMapPipeMatDataE]
mov edx, esi
mov dword ptr [edx], eax
mov ecx, dword ptr ds:[unk_c02d1c]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr ds:[unk_c02d20]
mov dword ptr [edx + 8], eax
loc_5da437:
test esi, esi
je short loc_5da44d
fld dword ptr [esp + 010h]
fmul dword ptr ds:[sniperZoomValue]
call near ptr __ftol2
mov byte ptr [esi + 4], al
loc_5da44d:
pop edi
pop esi
ret
.text ends
end
