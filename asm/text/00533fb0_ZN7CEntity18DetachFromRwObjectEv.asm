.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CDoubleLList_removeObject:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming12RemoveEntityEP5CLinkIP7CEntityE:near
extern _ZN14CBaseModelInfo9RemoveRefEv:near
extern _ZN6CWorld23ms_listMovingEntityPtrsE:byte
extern _ZN7CEntity14DestroyEffectsEv:near
public _ZN7CEntity18DetachFromRwObjectEv
public loc_534010
public loc_534018
.text segment byte public use32 'CODE'
_ZN7CEntity18DetachFromRwObjectEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_534018
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
push edi
call near ptr _ZN14CBaseModelInfo9RemoveRefEv
mov ecx, dword ptr [esi + 028h]
push ecx
call near ptr _ZN10CStreaming12RemoveEntityEP5CLinkIP7CEntityE
movsx edx, word ptr [esi + 022h]
mov dword ptr [esi + 028h], 0
mov edi, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [edi]
add esp, 4
mov ecx, edi
call dword ptr [eax + 010h]
cmp al, 5
jne short loc_534010
test byte ptr [edi + 013h], 1
je short loc_534010
mov cl, byte ptr [esi + 036h]
and cl, 7
cmp cl, 4
je short loc_534010
push esi
mov ecx, offset _ZN6CWorld23ms_listMovingEntityPtrsE
call near ptr _CDoubleLList_removeObject
loc_534010:
mov ecx, esi
call near ptr _ZN7CEntity14DestroyEffectsEv
pop edi
loc_534018:
mov dword ptr [esi + 018h], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
