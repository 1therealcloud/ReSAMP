.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RpSkinGeometryGetSkin:near
extern _CDoubleLList_removeObject:near
extern _Z14GetFirstAtomicP7RpClump:near
extern _Z14RpClumpDestroyP7RpClump:near
extern _Z14RwFrameDestroyP7RwFrame:near
extern _Z15RpAtomicDestroyP8RpAtomic:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _Z26AtomicRemoveAnimFromSkinCBP8RpAtomicPv:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming12RemoveEntityEP5CLinkIP7CEntityE:near
extern _ZN14CBaseModelInfo9RemoveRefEv:near
extern _ZN6CWorld23ms_listMovingEntityPtrsE:byte
extern _ZN7CEntity14DestroyEffectsEv:near
extern _ZN7CEntity25RemoveEscalatorsForEntityEv:near
extern gBuildings:byte
public _ZN7CEntity14DeleteRwObjectEv
public loc_53405b
public loc_534091
public loc_53409a
public loc_5340d3
public loc_534103
public loc_534113
.text segment byte public use32 'CODE'
_ZN7CEntity14DeleteRwObjectEv:
push esi
mov esi, ecx
push edi
mov edi, dword ptr [esi + 018h]
test edi, edi
je near ptr loc_534113
mov al, byte ptr [edi]
cmp al, 1
jne short loc_53405b
push ebp
mov ebp, dword ptr [edi + 4]
push edi
call near ptr _Z15RpAtomicDestroyP8RpAtomic
push ebp
call near ptr _Z14RwFrameDestroyP7RwFrame
add esp, 8
pop ebp
jmp short loc_53409a
loc_53405b:
cmp al, 2
jne short loc_53409a
push edi
call near ptr _Z14GetFirstAtomicP7RpClump
add esp, 4
test eax, eax
je short loc_534091
mov eax, dword ptr [eax + 018h]
push eax
call near ptr RpSkinGeometryGetSkin
add esp, 4
test eax, eax
setne al
test al, al
je short loc_534091
push 0
push offset _Z26AtomicRemoveAnimFromSkinCBP8RpAtomicPv
push edi
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
add esp, 0Ch
loc_534091:
push edi
call near ptr _Z14RpClumpDestroyP7RpClump
add esp, 4
loc_53409a:
movsx ecx, word ptr [esi + 022h]
mov dword ptr [esi + 018h], 0
mov ecx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
call near ptr _ZN14CBaseModelInfo9RemoveRefEv
mov edx, dword ptr [esi + 028h]
push edx
call near ptr _ZN10CStreaming12RemoveEntityEP5CLinkIP7CEntityE
mov al, byte ptr [esi + 036h]
and al, 7
add esp, 4
cmp al, 1
mov dword ptr [esi + 028h], 0
jne short loc_5340d3
dec dword ptr ds:[gBuildings]
loc_5340d3:
movsx ecx, word ptr [esi + 022h]
mov edi, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 010h]
cmp al, 5
jne short loc_534103
test byte ptr [edi + 013h], 1
je short loc_534103
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 4
je short loc_534103
push esi
mov ecx, offset _ZN6CWorld23ms_listMovingEntityPtrsE
call near ptr _CDoubleLList_removeObject
loc_534103:
mov ecx, esi
call near ptr _ZN7CEntity14DestroyEffectsEv
pop edi
mov ecx, esi
pop esi
jmp near ptr _ZN7CEntity25RemoveEscalatorsForEntityEv
loc_534113:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
