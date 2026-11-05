.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPtrNodeDouble__addToList:near
extern _Z14GetFirstAtomicP7RpClump:near
extern _Z35RpAnimBlendClumpGetFirstAssociationP7RpClump:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming9AddEntityEP7CEntity:near
extern _ZN11CTagManager10ResetAlphaEP7CEntity:near
extern _ZN11CTagManager5IsTagEPK7CEntity:near
extern _ZN14CBaseModelInfo6AddRefEv:near
extern _ZN18CPtrNodeDoubleLinknwEj:near
extern _ZN21CAnimBlendAssociation14SetCurrentTimeEf:near
extern _ZN22CDamageAtomicModelInfo23m_bCreateDamagedVersionE:byte
extern _ZN23CCustomBuildingRenderer22IsCBPCPipelineAttachedEP8RpAtomic:near
extern _ZN6CWorld23ms_listMovingEntityPtrsE:byte
extern _ZN7CEntity13CreateEffectsEv:near
extern _ZN9CPhysical15AddToMovingListEv:near
extern _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag:near
extern _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag:near
extern gBuildings:byte
extern nvc:near
public _ZN7CEntity14CreateRwObjectEv
public loc_533d69
public loc_533d71
public loc_533d8d
public loc_533da5
public loc_533db7
public loc_533dd6
public loc_533df1
public loc_533e1f
public loc_533e2a
public loc_533e3c
public loc_533e3e
public loc_533e4a
public loc_533e8b
public loc_533e8c
public loc_533eb7
public loc_533ecb
public loc_533ecc
.text segment byte public use32 'CODE'
_ZN7CEntity14CreateRwObjectEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 01Ch]
test al, al
jns near ptr loc_533ecc
test ah, 2
movsx ecx, word ptr [esi + 022h]
push ebx
mov ebx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, ebx
je short loc_533d69
mov byte ptr ds:[_ZN22CDamageAtomicModelInfo23m_bCreateDamagedVersionE], 1
mov edx, dword ptr [ebx]
call dword ptr [edx + 02Ch]
mov dword ptr [esi + 018h], eax
mov byte ptr ds:[_ZN22CDamageAtomicModelInfo23m_bCreateDamagedVersionE], 0
jmp short loc_533d71
loc_533d69:
mov eax, dword ptr [ebx]
call dword ptr [eax + 02Ch]
mov dword ptr [esi + 018h], eax
loc_533d71:
mov eax, dword ptr [esi + 018h]
test eax, eax
je near ptr loc_533ecb
mov cl, byte ptr [esi + 036h]
and cl, 7
cmp cl, 1
jne short loc_533d8d
inc dword ptr ds:[gBuildings]
loc_533d8d:
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
je short loc_533da5
mov edx, dword ptr [esi + 018h]
mov eax, dword ptr [edx + 4]
add eax, 010h
push eax
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
jmp short loc_533db7
loc_533da5:
mov ecx, dword ptr [esi + 018h]
mov edx, dword ptr [ecx + 4]
add edx, 010h
push edx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag
loc_533db7:
mov eax, dword ptr [esi + 018h]
mov al, byte ptr [eax]
cmp al, 1
jne short loc_533df1
push esi
call near ptr _ZN11CTagManager5IsTagEPK7CEntity
add esp, 4
test al, al
je short loc_533dd6
push esi
call near ptr _ZN11CTagManager10ResetAlphaEP7CEntity
add esp, 4
loc_533dd6:
mov eax, dword ptr [esi + 018h]
test eax, eax
je near ptr loc_533e8c
push 1
push eax
call near ptr nvc
add esp, 8
jmp near ptr loc_533e8c
loc_533df1:
cmp al, 2
jne near ptr loc_533e8c
test byte ptr [ebx + 013h], 1
je near ptr loc_533e8c
mov cl, byte ptr [esi + 036h]
and cl, 7
cmp cl, 4
jne short loc_533e2a
mov eax, dword ptr [esi + 0B4h]
test eax, eax
jne short loc_533e1f
mov ecx, esi
call near ptr _ZN9CPhysical15AddToMovingListEv
loc_533e1f:
mov edx, dword ptr [esi]
push 0
mov ecx, esi
call dword ptr [edx + 010h]
jmp short loc_533e4a
loc_533e2a:
push 0Ch
call near ptr _ZN18CPtrNodeDoubleLinknwEj
add esp, 4
test eax, eax
je short loc_533e3c
mov dword ptr [eax], esi
jmp short loc_533e3e
loc_533e3c:
xor eax, eax
loc_533e3e:
push offset _ZN6CWorld23ms_listMovingEntityPtrsE
mov ecx, eax
call near ptr CPtrNodeDouble__addToList
loc_533e4a:
mov eax, dword ptr [esi + 030h]
test eax, eax
je short loc_533e8c
mov eax, dword ptr [eax + 018h]
test eax, eax
je short loc_533e8c
cmp byte ptr [eax], 2
jne short loc_533e8c
push edi
push eax
call near ptr _Z35RpAnimBlendClumpGetFirstAssociationP7RpClump
mov edi, eax
add esp, 4
test edi, edi
je short loc_533e8b
mov eax, dword ptr [esi + 018h]
push eax
call near ptr _Z35RpAnimBlendClumpGetFirstAssociationP7RpClump
add esp, 4
test eax, eax
je short loc_533e8b
fld dword ptr [edi + 020h]
push ecx
fstp dword ptr [esp]
mov ecx, eax
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
loc_533e8b:
pop edi
loc_533e8c:
mov ecx, ebx
call near ptr _ZN14CBaseModelInfo6AddRefEv
push esi
call near ptr _ZN10CStreaming9AddEntityEP7CEntity
add esp, 4
mov ecx, esi
mov dword ptr [esi + 028h], eax
call near ptr _ZN7CEntity13CreateEffectsEv
mov eax, dword ptr [esi + 018h]
cmp byte ptr [eax], 1
je short loc_533eb7
push eax
call near ptr _Z14GetFirstAtomicP7RpClump
add esp, 4
loc_533eb7:
push eax
call near ptr _ZN23CCustomBuildingRenderer22IsCBPCPipelineAttachedEP8RpAtomic
add esp, 4
test eax, eax
jne short loc_533ecb
or dword ptr [esi + 01Ch], 010000000h
loc_533ecb:
pop ebx
loc_533ecc:
pop esi
ret
db 090h,090h
.text ends
end
