.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CCustomCarEnvMapPipeline21fakeEnvMapPipeMatDataE:byte
extern _ZN24CCustomCarEnvMapPipeline24m_gEnvMapPipeMatDataPoolE:byte
extern _ZN5CPoolI28CustomEnvMapPipeMaterialDataS0_E3NewEv:near
extern unk_c02d1c:byte
extern unk_c02d20:byte
public _ZN23CCustomBuildingPipeline17GetFxEnvShininessEP10RpMaterial
public loc_5d9591
public loc_5d95ad
.text segment byte public use32 'CODE'
_ZN23CCustomBuildingPipeline17GetFxEnvShininessEP10RpMaterial:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi]
cmp eax, offset _ZN24CCustomCarEnvMapPipeline21fakeEnvMapPipeMatDataE
jne short loc_5d95ad
mov ecx, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline24m_gEnvMapPipeMatDataPoolE]
call near ptr _ZN5CPoolI28CustomEnvMapPipeMaterialDataS0_E3NewEv
test eax, eax
mov dword ptr [esi], eax
jne short loc_5d9591
pop esi
ret
loc_5d9591:
mov edx, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline21fakeEnvMapPipeMatDataE]
mov ecx, eax
mov dword ptr [ecx], edx
mov edx, dword ptr ds:[unk_c02d1c]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr ds:[unk_c02d20]
mov dword ptr [ecx + 8], edx
loc_5d95ad:
pop esi
ret
db 090h
.text ends
end
