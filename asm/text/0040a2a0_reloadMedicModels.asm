.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming19SetModelIsDeletableEi:near
extern _ZN9CTheZones11m_CurrLevelE:byte
extern _ambulanceByTown:byte
extern _medicModelsByTown:byte
extern unk_8a5ab8:byte
extern unk_8a5abc:byte
extern unk_8a5ac0:byte
extern unk_8a5ac8:byte
extern unk_8a5acc:byte
extern unk_8a5ad0:byte
extern unk_8e4cd0:byte
public _reloadMedicModels
public loc_40a3f7
public loc_40a3f9
.text segment byte public use32 'CODE'
_reloadMedicModels:
mov eax, dword ptr ds:[unk_8a5ac8]
push edi
mov edi, dword ptr ds:[_ZN9CTheZones11m_CurrLevelE]
push eax
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
mov ecx, dword ptr ds:[unk_8a5ac8]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx eax, word ptr [edx + 0Ah]
add eax, 04E20h
push eax
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
mov ecx, dword ptr ds:[unk_8a5acc]
push ecx
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
mov edx, dword ptr ds:[unk_8a5acc]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx ecx, word ptr [eax + 0Ah]
add ecx, 04E20h
push ecx
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
mov edx, dword ptr ds:[unk_8a5ad0]
push edx
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
mov eax, dword ptr ds:[unk_8a5ad0]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx edx, word ptr [ecx + 0Ah]
add edx, 04E20h
push edx
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
mov eax, dword ptr ds:[unk_8a5ab8]
push eax
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
mov ecx, dword ptr ds:[unk_8a5ab8]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx eax, word ptr [edx + 0Ah]
add eax, 04E20h
push eax
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
mov ecx, dword ptr ds:[unk_8a5abc]
push ecx
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
mov edx, dword ptr ds:[unk_8a5abc]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx ecx, word ptr [eax + 0Ah]
add ecx, 04E20h
push ecx
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
mov edx, dword ptr ds:[unk_8a5ac0]
push edx
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
mov eax, dword ptr ds:[unk_8a5ac0]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx edx, word ptr [ecx + 0Ah]
add edx, 04E20h
push edx
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
add esp, 030h
test edi, edi
je short loc_40a3f7
mov al, byte ptr [esp + 8]
test al, al
je short loc_40a3f7
mov eax, dword ptr [edi*4 + _medicModelsByTown]
push esi
lea esi, [edi*4 + _medicModelsByTown]
push 8
push eax
call near ptr _ZN10CStreaming12RequestModelEii
mov ecx, dword ptr [edi*4 + _ambulanceByTown]
lea edi, [edi*4 + _ambulanceByTown]
push 8
push ecx
call near ptr _ZN10CStreaming12RequestModelEii
mov esi, dword ptr [esi]
lea edx, [esi + esi*4]
mov cl, byte ptr [edx*4 + unk_8e4cd0]
add esp, 010h
mov al, 1
db 03Ah,0C8h ; cmp cl, al
pop esi
jne short loc_40a3f7
mov edi, dword ptr [edi]
lea ecx, [edi + edi*4]
cmp byte ptr [ecx*4 + unk_8e4cd0], al
je short loc_40a3f9
loc_40a3f7:
xor al, al
loc_40a3f9:
pop edi
ret
db 090h,090h,090h,090h,090h
.text ends
end
