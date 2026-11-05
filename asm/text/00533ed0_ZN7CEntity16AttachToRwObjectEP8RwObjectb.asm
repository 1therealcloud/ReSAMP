.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPtrNodeDouble__addToList:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN10CStreaming9AddEntityEP7CEntity:near
extern _ZN14CBaseModelInfo6AddRefEv:near
extern _ZN18CPtrNodeDoubleLinknwEj:near
extern _ZN6CWorld23ms_listMovingEntityPtrsE:byte
extern _ZN7CEntity13CreateEffectsEv:near
extern _ZN7CMatrix12UpdateMatrixEP11RwMatrixTag:near
extern _ZN9CPhysical15AddToMovingListEv:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
public _ZN7CEntity16AttachToRwObjectEP8RwObjectb
public loc_533f0d
public loc_533f1f
public loc_533f57
public loc_533f62
public loc_533f74
public loc_533f76
public loc_533f82
public loc_533fa5
.text segment byte public use32 'CODE'
_ZN7CEntity16AttachToRwObjectEP8RwObjectb:
push esi
mov esi, ecx
mov al, byte ptr [esi + 01Ch]
test al, al
jns near ptr loc_533fa5
mov eax, dword ptr [esp + 8]
test eax, eax
mov dword ptr [esi + 018h], eax
je near ptr loc_533fa5
mov al, byte ptr [esp + 0Ch]
test al, al
je short loc_533f1f
mov eax, dword ptr [esi + 014h]
test eax, eax
jne short loc_533f0d
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_533f0d:
mov ecx, dword ptr [esi + 018h]
mov edx, dword ptr [ecx + 4]
mov ecx, dword ptr [esi + 014h]
add edx, 010h
push edx
call near ptr _ZN7CMatrix12UpdateMatrixEP11RwMatrixTag
loc_533f1f:
mov eax, dword ptr [esi + 018h]
mov al, byte ptr [eax]
cmp al, 1
je short loc_533f82
cmp al, 2
jne short loc_533f82
movsx ecx, word ptr [esi + 022h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
test byte ptr [edx + 013h], 1
je short loc_533f82
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 4
jne short loc_533f62
mov eax, dword ptr [esi + 0B4h]
test eax, eax
jne short loc_533f57
mov ecx, esi
call near ptr _ZN9CPhysical15AddToMovingListEv
loc_533f57:
mov edx, dword ptr [esi]
push 0
mov ecx, esi
call dword ptr [edx + 010h]
jmp short loc_533f82
loc_533f62:
push 0Ch
call near ptr _ZN18CPtrNodeDoubleLinknwEj
add esp, 4
test eax, eax
je short loc_533f74
mov dword ptr [eax], esi
jmp short loc_533f76
loc_533f74:
xor eax, eax
loc_533f76:
push offset _ZN6CWorld23ms_listMovingEntityPtrsE
mov ecx, eax
call near ptr CPtrNodeDouble__addToList
loc_533f82:
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
call near ptr _ZN14CBaseModelInfo6AddRefEv
push esi
call near ptr _ZN10CStreaming9AddEntityEP7CEntity
add esp, 4
mov ecx, esi
mov dword ptr [esi + 028h], eax
call near ptr _ZN7CEntity13CreateEffectsEv
loc_533fa5:
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
