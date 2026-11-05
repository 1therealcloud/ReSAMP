.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z15GetFirstTextureP15RwTexDictionary:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN11CAutomobile35CustomCarPlate_BeforeRenderingStartEP17CVehicleModelInfo:near
extern _ZN17CVehicleModelInfo15SetupLightFlagsEP8CVehicle:near
extern _ZN17CVehicleModelInfo16SetVehicleColourEhhhh:near
extern _ZN17CVehicleModelInfo16ms_pRemapTextureE:byte
extern _ZN17CVehicleModelInfo20SetEditableMaterialsEP7RpClump:near
extern _ZN9CTxdStore11ms_pTxdPoolE:byte
extern _ZN9CTxdStore6AddRefEi:near
extern _ZN9CTxdStore9RemoveRefEi:near
extern unk_946750:byte
public _ZN8CVehicle11SetupRenderEv
public loc_6d6521
public loc_6d6569
public loc_6d65a6
public loc_6d65ae
public loc_6d65d2
public loc_6d65e4
public loc_6d65eb
.text segment byte public use32 'CODE'
_ZN8CVehicle11SetupRenderEv:
push esi
mov esi, ecx
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push edi
mov edi, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
push 1
push 014h
call dword ptr [ecx + 020h]
mov eax, dword ptr [esi + 0590h]
add esp, 8
test eax, eax
jne short loc_6d6521
push edi
mov ecx, esi
call near ptr _ZN11CAutomobile35CustomCarPlate_BeforeRenderingStartEP17CVehicleModelInfo
loc_6d6521:
mov ax, word ptr [esi + 059Ah]
test ax, ax
jl near ptr loc_6d65e4
movsx eax, ax
lea edx, [eax + eax*4]
cmp byte ptr [edx*4 + unk_946750], 1
jne near ptr loc_6d65d2
mov eax, dword ptr [esi + 059Ch]
test eax, eax
je short loc_6d6569
movsx eax, word ptr [esi + 0598h]
push eax
mov dword ptr [esi + 059Ch], 0
call near ptr _ZN9CTxdStore9RemoveRefEi
add esp, 4
loc_6d6569:
mov cx, word ptr [esi + 059Ah]
movsx edx, cx
push edx
mov word ptr [esi + 0598h], cx
mov word ptr [esi + 059Ah], 0FFFFh
call near ptr _ZN9CTxdStore6AddRefEi
movsx eax, word ptr [esi + 0598h]
mov ecx, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
mov edx, dword ptr [ecx + 4]
add esp, 4
test byte ptr [eax + edx*1], 080h
je short loc_6d65a6
xor eax, eax
jmp short loc_6d65ae
loc_6d65a6:
mov ecx, dword ptr [ecx]
lea eax, [eax + eax*2]
lea eax, [ecx + eax*4]
loc_6d65ae:
mov eax, dword ptr [eax]
push eax
call near ptr _Z15GetFirstTextureP15RwTexDictionary
mov dword ptr [esi + 059Ch], eax
mov al, byte ptr [esi + 042Fh]
add esp, 4
test al, 4
jne short loc_6d65eb
mov byte ptr [esi + 0434h], 1
jmp short loc_6d65eb
loc_6d65d2:
add eax, 04E20h
push 8
push eax
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
jmp short loc_6d65eb
loc_6d65e4:
and byte ptr [esi + 042Fh], 0FBh
loc_6d65eb:
xor edx, edx
mov dl, byte ptr [esi + 0437h]
xor eax, eax
mov al, byte ptr [esi + 0436h]
xor ecx, ecx
mov cl, byte ptr [esi + 0435h]
push edx
xor edx, edx
mov dl, byte ptr [esi + 0434h]
push eax
push ecx
mov ecx, edi
push edx
call near ptr _ZN17CVehicleModelInfo16SetVehicleColourEhhhh
push esi
call near ptr _ZN17CVehicleModelInfo15SetupLightFlagsEP8CVehicle
mov eax, dword ptr [esi + 059Ch]
mov dword ptr ds:[_ZN17CVehicleModelInfo16ms_pRemapTextureE], eax
mov ecx, dword ptr [esi + 018h]
push ecx
call near ptr _ZN17CVehicleModelInfo20SetEditableMaterialsEP7RpClump
add esp, 8
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
