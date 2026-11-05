.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14GetFirstAtomicP7RpClump:near
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN10CPlaceable9SetMatrixERK7CMatrix:near
extern _ZN23CCustomBuildingRenderer22IsCBPCPipelineAttachedEP8RpAtomic:near
extern _ZN7CEntity16AttachToRwObjectEP8RwObjectb:near
extern _ZN7CEntity18DetachFromRwObjectEv:near
extern _ZN7CEntity21SetModelIndexNoCreateEj:near
extern _ZN7CObject4InitEv:near
extern _ZN9CPhysicalC2Ev:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _ZTV7CObject:byte
extern _eh_handler_5a1df0:near
public _ZN7CObjectC2EP12CDummyObject
public loc_5a1e44
public loc_5a1e5e
public loc_5a1e69
public loc_5a1ead
public loc_5a1ec1
.text segment byte public use32 'CODE'
_ZN7CObjectC2EP12CDummyObject:
push -1
push offset _eh_handler_5a1df0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
call near ptr _ZN9CPhysicalC2Ev
mov edi, dword ptr [esp + 01Ch]
mov dword ptr [esi], offset _ZTV7CObject
movsx eax, word ptr [edi + 022h]
push eax
mov ecx, esi
mov dword ptr [esp + 018h], 0
call near ptr _ZN7CEntity21SetModelIndexNoCreateEj
mov eax, dword ptr [edi + 018h]
test eax, eax
je short loc_5a1e44
push 1
push eax
mov ecx, esi
call near ptr _ZN7CEntity16AttachToRwObjectEP8RwObjectb
jmp short loc_5a1e69
loc_5a1e44:
mov eax, dword ptr [edi + 014h]
test eax, eax
jne short loc_5a1e5e
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [edi + 014h]
push ecx
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_5a1e5e:
mov edx, dword ptr [edi + 014h]
push edx
mov ecx, esi
call near ptr _ZN10CPlaceable9SetMatrixERK7CMatrix
loc_5a1e69:
mov ecx, edi
call near ptr _ZN7CEntity18DetachFromRwObjectEv
mov ecx, esi
call near ptr _ZN7CObject4InitEv
mov al, byte ptr [edi + 02Eh]
mov byte ptr [esi + 02Eh], al
mov cl, byte ptr [edi + 02Fh]
mov eax, dword ptr [esi + 018h]
mov byte ptr [esi + 02Fh], cl
mov edx, dword ptr [edi + 01Ch]
mov ecx, dword ptr [esi + 01Ch]
xor edx, ecx
and edx, 0200h
mov edi, ecx
xor edi, edx
test eax, eax
mov dword ptr [esi + 01Ch], edi
je short loc_5a1ec1
cmp byte ptr [eax], 1
je short loc_5a1ead
push eax
call near ptr _Z14GetFirstAtomicP7RpClump
add esp, 4
loc_5a1ead:
push eax
call near ptr _ZN23CCustomBuildingRenderer22IsCBPCPipelineAttachedEP8RpAtomic
add esp, 4
test eax, eax
jne short loc_5a1ec1
or dword ptr [esi + 01Ch], 010000000h
loc_5a1ec1:
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
