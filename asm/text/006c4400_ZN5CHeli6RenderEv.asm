.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_:near
extern _Z24GetCurrentAtomicObjectCBP8RwObjectPv:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN17CVehicleModelInfo16SetVehicleColourEhhhh:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity6RenderEv:near
extern _ZN8CVehicle23SetComponentAtomicAlphaEP8RpAtomici:near
public _ZN5CHeli6RenderEv
public loc_6c4484
public loc_6c44bb
public loc_6c44ee
public loc_6c4521
.text segment byte public use32 'CODE'
_ZN5CHeli6RenderEv:
push ecx
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push esi
mov esi, ecx
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
add edx, 0BB8h
xor eax, eax
mov al, byte ptr [esi + 0437h]
mov dword ptr [esi + 04D0h], edx
xor edx, edx
mov dl, byte ptr [esi + 0436h]
push edi
push eax
xor eax, eax
mov al, byte ptr [esi + 0435h]
push edx
xor edx, edx
mov dl, byte ptr [esi + 0434h]
push eax
push edx
call near ptr _ZN17CVehicleModelInfo16SetVehicleColourEhhhh
mov eax, dword ptr [esi + 0678h]
xor edi, edi
cmp eax, edi
mov dword ptr [esp + 8], edi
je short loc_6c4484
lea ecx, [esp + 8]
push ecx
push offset _Z24GetCurrentAtomicObjectCBP8RwObjectPv
push eax
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
mov eax, dword ptr [esp + 014h]
add esp, 0Ch
cmp eax, edi
je short loc_6c4484
push 0FFh
push eax
call near ptr _ZN8CVehicle23SetComponentAtomicAlphaEP8RpAtomici
add esp, 8
loc_6c4484:
mov eax, dword ptr [esi + 0680h]
cmp eax, edi
mov dword ptr [esp + 8], edi
je short loc_6c44bb
lea edx, [esp + 8]
push edx
push offset _Z24GetCurrentAtomicObjectCBP8RwObjectPv
push eax
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
mov eax, dword ptr [esp + 014h]
add esp, 0Ch
cmp eax, edi
je short loc_6c44bb
push 0FFh
push eax
call near ptr _ZN8CVehicle23SetComponentAtomicAlphaEP8RpAtomici
add esp, 8
loc_6c44bb:
mov eax, dword ptr [esi + 067Ch]
cmp eax, edi
mov dword ptr [esp + 8], edi
je short loc_6c44ee
lea ecx, [esp + 8]
push ecx
push offset _Z24GetCurrentAtomicObjectCBP8RwObjectPv
push eax
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
mov eax, dword ptr [esp + 014h]
add esp, 0Ch
cmp eax, edi
je short loc_6c44ee
push edi
push eax
call near ptr _ZN8CVehicle23SetComponentAtomicAlphaEP8RpAtomici
add esp, 8
loc_6c44ee:
mov eax, dword ptr [esi + 0684h]
cmp eax, edi
mov dword ptr [esp + 8], edi
je short loc_6c4521
lea edx, [esp + 8]
push edx
push offset _Z24GetCurrentAtomicObjectCBP8RwObjectPv
push eax
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
mov eax, dword ptr [esp + 014h]
add esp, 0Ch
cmp eax, edi
je short loc_6c4521
push edi
push eax
call near ptr _ZN8CVehicle23SetComponentAtomicAlphaEP8RpAtomici
add esp, 8
loc_6c4521:
mov ecx, esi
call near ptr _ZN7CEntity6RenderEv
pop edi
pop esi
pop ecx
ret
db 090h,090h,090h,090h
.text ends
end
