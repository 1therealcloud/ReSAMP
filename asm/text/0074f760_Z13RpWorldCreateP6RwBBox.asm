.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpWorldUnlock:near
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z27_rpMaterialListDeinitializeP14RpMaterialList:near
extern _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv:near
extern _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv:near
extern _Z8_rwerroriz:near
extern __rpMaterialListInitialize:near
extern __rpMeshDestroy:near
extern __rpSectorDefaultRenderCallBack:near
extern __rpWorldSectorDeinstanceAll:near
extern __rpWorldSectorDestroyRecurse:near
extern _sectorTKList:byte
extern _worldTKList:byte
extern unk_c9254c:byte
public _Z13RpWorldCreateP6RwBBox
public loc_74f7c3
public loc_74f842
public loc_74f9bb
public loc_74f9fa
public loc_74fa0c
public loc_74fa36
public loc_74fa3f
public loc_74fa56
public loc_74fa5d
public loc_74fa6a
public loc_74fa6e
public loc_74fa91
public loc_74fab9
public loc_74fac6
public loc_74faee
.text segment byte public use32 'CODE'
_Z13RpWorldCreateP6RwBBox:
mov eax, dword ptr ds:[_worldTKList]
mov ecx, dword ptr ds:[_RwEngineInstance]
sub esp, 0108h
push ebx
push ebp
push esi
push edi
push 03000Bh
push eax
call dword ptr [ecx + 0134h]
mov esi, eax
xor ebx, ebx
add esp, 8
cmp esi, ebx
jne short loc_74f7c3
mov edx, dword ptr ds:[_worldTKList]
mov dword ptr [esp + 010h], 2
push edx
push 080000013h
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 01Ch], eax
lea eax, [esp + 018h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 0108h
ret
loc_74f7c3:
lea eax, [esi + 010h]
mov byte ptr [esi], 7
push eax
mov byte ptr [esi + 1], bl
mov byte ptr [esi + 2], bl
mov byte ptr [esi + 3], bl
mov dword ptr [esi + 4], ebx
call near ptr __rpMaterialListInitialize
mov edi, 2
mov dword ptr [esi + 8], ebx
mov dword ptr [esi + 0Ch], edi
mov ecx, dword ptr ds:[_sectorTKList]
mov edx, dword ptr ds:[_RwEngineInstance]
push 03000Bh
push ecx
call dword ptr [edx + 0134h]
mov ebp, eax
add esp, 0Ch
cmp ebp, ebx
jne short loc_74f842
push 4
push 080000013h
mov dword ptr [esp + 018h], edi
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 01Ch], eax
lea eax, [esp + 018h]
push eax
call near ptr _Z10RwErrorSetP7RwError
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [ecx + 0138h]
add esp, 010h
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 0108h
ret
loc_74f842:
lea eax, [ebp + 038h]
mov ecx, 8
mov dword ptr [ebp + 03Ch], eax
lea edi, [ebp + 010h]
mov dword ptr [eax], eax
lea eax, [ebp + 040h]
mov dword ptr [ebp + 044h], eax
mov dword ptr [ebp], 0FFFFFFFFh
mov dword ptr [eax], eax
xor eax, eax
mov dword ptr [ebp + 034h], ebx
mov dword ptr [ebp + 078h], ebx
mov word ptr [ebp + 082h], bx
mov word ptr [ebp + 084h], bx
mov dword ptr [ebp + 8], ebx
mov dword ptr [ebp + 4], ebx
mov dword ptr [ebp + 0Ch], ebx
lea edx, [ebp + 054h]
rep stosd
mov eax, dword ptr [esp + 011Ch]
mov dword ptr [ebp + 030h], ebx
lea ecx, [eax + 0Ch]
mov edi, dword ptr [eax + 0Ch]
mov dword ptr [edx], edi
mov edi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], edi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
mov ecx, eax
lea edx, [ebp + 048h]
mov edi, dword ptr [ecx]
mov dword ptr [edx], edi
mov edi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], edi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
lea ecx, [eax + 0Ch]
lea edx, [ebp + 06Ch]
mov edi, dword ptr [ecx]
mov dword ptr [edx], edi
mov edi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], edi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
mov ecx, eax
lea edx, [ebp + 060h]
mov edi, dword ptr [ecx]
mov dword ptr [edx], edi
mov edi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], edi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [ebp + 07Ch], ebx
mov dword ptr [edx + 8], ecx
mov dword ptr [esi + 01Ch], ebp
mov dword ptr [esi + 020h], ebx
mov dword ptr [esi + 04Ch], ebx
mov dword ptr [esi + 048h], ebx
mov dword ptr [esi + 044h], ebx
mov ecx, dword ptr [eax + 0Ch]
lea edx, [esi + 05Ch]
mov dword ptr [esi + 05Ch], ecx
mov ecx, dword ptr [eax + 010h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [eax + 014h]
mov dword ptr [edx + 8], ecx
mov ecx, dword ptr [eax]
lea edx, [esi + 050h]
mov dword ptr [esi + 050h], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [eax + 8]
mov dword ptr [esi + 024h], ebx
mov dword ptr [edx + 8], eax
lea eax, [esi + 02Ch]
mov dword ptr [esi + 030h], eax
mov dword ptr [esi + 028h], eax
mov dword ptr [eax], eax
lea eax, [esi + 034h]
mov dword ptr [esi + 038h], eax
mov dword ptr [eax], eax
lea eax, [esi + 03Ch]
mov dword ptr [eax], eax
mov dword ptr [esi + 040h], eax
mov dword ptr [esi + 068h], offset __rpSectorDefaultRenderCallBack
mov dword ptr [esi + 06Ch], ebx
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9254c]
mov edi, dword ptr ds:[_worldTKList]
push 040507h
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0144h]
add esp, 8
cmp eax, ebx
je short loc_74f9bb
mov dword ptr [eax], esi
mov dword ptr [eax + 4], edi
mov edx, dword ptr ds:[unk_c9254c]
mov edi, dword ptr ds:[_RwEngineInstance]
lea ecx, [eax + 8]
mov edx, dword ptr [edx + edi*1 + 4]
mov dword ptr [ecx], edx
mov edx, dword ptr ds:[_RwEngineInstance]
mov edi, dword ptr ds:[unk_c9254c]
lea edx, [edi + edx*1 + 4]
mov dword ptr [eax + 0Ch], edx
mov eax, dword ptr ds:[unk_c9254c]
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [eax + edx*1 + 4]
mov dword ptr [eax + 4], ecx
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9254c]
mov dword ptr [eax + edx*1 + 4], ecx
loc_74f9bb:
push esi
push offset _worldTKList
call near ptr _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv
push ebp
push offset _sectorTKList
call near ptr _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv
push esi
call near ptr _RpWorldUnlock
add esp, 014h
test eax, eax
jne near ptr loc_74faee
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9254c]
mov eax, dword ptr [edx + ecx*1 + 4]
lea edx, [edx + ecx*1 + 4]
cmp eax, edx
je short loc_74fa36
loc_74f9fa:
mov edi, dword ptr [eax - 8]
lea ecx, [eax - 8]
cmp edi, esi
je short loc_74fa0c
mov eax, dword ptr [eax]
cmp eax, edx
jne short loc_74f9fa
jmp short loc_74fa36
loc_74fa0c:
mov eax, dword ptr [ecx + 0Ch]
mov edx, dword ptr [ecx + 8]
push ecx
mov dword ptr [eax], edx
mov eax, dword ptr [ecx + 8]
mov edx, dword ptr [ecx + 0Ch]
mov dword ptr [eax + 4], edx
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9254c]
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0148h]
add esp, 8
loc_74fa36:
mov edi, dword ptr [esi + 01Ch]
xor ebp, ebp
cmp edi, ebx
je short loc_74fa6e
loc_74fa3f:
cmp dword ptr [edi], ebx
jge short loc_74fa5d
mov eax, dword ptr [edi + 078h]
cmp eax, ebx
je short loc_74fa56
push eax
call near ptr __rpMeshDestroy
add esp, 4
mov dword ptr [edi + 078h], ebx
loc_74fa56:
mov edi, dword ptr [esp + ebp*4 + 018h]
dec ebp
jmp short loc_74fa6a
loc_74fa5d:
mov eax, edi
mov edi, dword ptr [edi + 8]
inc ebp
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [esp + ebp*4 + 018h], eax
loc_74fa6a:
cmp ebp, ebx
jge short loc_74fa3f
loc_74fa6e:
lea eax, [esi + 010h]
push eax
call near ptr _Z27_rpMaterialListDeinitializeP14RpMaterialList
mov al, byte ptr [esi + 3]
add esp, 4
test al, 1
mov eax, dword ptr [esi + 01Ch]
je short loc_74fab9
cmp eax, ebx
je short loc_74fa91
push eax
call near ptr __rpWorldSectorDeinstanceAll
add esp, 4
loc_74fa91:
push esi
push offset _worldTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [ecx + 0138h]
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 0108h
ret
loc_74fab9:
cmp eax, ebx
je short loc_74fac6
push eax
call near ptr __rpWorldSectorDestroyRecurse
add esp, 4
loc_74fac6:
push esi
push offset _worldTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [edx + 0138h]
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 0108h
ret
loc_74faee:
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 0108h
ret
db 090h,090h,090h,090h,090h
.text ends
end
