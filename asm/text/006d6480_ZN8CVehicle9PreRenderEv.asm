.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN17CVehicleModelInfo14SetEnvMapCoeffEf:near
extern _ZN7CEntity22ProcessLightsForEntityEv:near
extern _ZN8CVehicle28PreRenderDriverAndPassengersEv:near
extern _ZN8CVehicle30CalculateLightingFromCollisionEv:near
extern _ZNK9CPhysical18GetLightingFromColEb:near
extern unk_858ee8:byte
public _ZN8CVehicle9PreRenderEv
public loc_6d6492
public loc_6d64b2
.text segment byte public use32 'CODE'
_ZN8CVehicle9PreRenderEv:
push ecx
push esi
mov esi, ecx
cmp dword ptr [esi + 0590h], 6
je short loc_6d6492
call near ptr _ZN8CVehicle30CalculateLightingFromCollisionEv
loc_6d6492:
mov ecx, esi
call near ptr _ZN8CVehicle28PreRenderDriverAndPassengersEv
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov al, byte ptr [ecx + 0Dh]
test al, al
je short loc_6d64b2
mov ecx, esi
call near ptr _ZN7CEntity22ProcessLightsForEntityEv
loc_6d64b2:
mov dl, byte ptr [esi + 0584h]
and dl, 0F0h
push 0
mov ecx, esi
mov byte ptr [esi + 0584h], dl
call near ptr _ZNK9CPhysical18GetLightingFromColEb
fmul dword ptr ds:[unk_858ee8]
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
fstp dword ptr [esp + 4]
mov edx, dword ptr [esp + 4]
push edx
call near ptr _ZN17CVehicleModelInfo14SetEnvMapCoeffEf
pop esi
pop ecx
ret
db 090h,090h,090h,090h
.text ends
end
