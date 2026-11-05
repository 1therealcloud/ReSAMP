.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16FindPlayerWantedi:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming19SetModelIsDeletableEi:near
extern _ZN5CGame8currAreaE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _copCarModelByTown:byte
extern _copModelByTown:byte
extern _disablePoliceBikes:byte
extern bCopBikeLoaded:byte
extern random:near
extern unk_8e4cd0:byte
extern unk_9654c0:byte
public _ZN10CStreaming15StreamCopModelsEi
public loc_40a1c7
public loc_40a1d7
public loc_40a1de
public loc_40a210
public loc_40a247
public loc_40a275
public loc_40a27b
public loc_40a29e
.text segment byte public use32 'CODE'
_ZN10CStreaming15StreamCopModelsEi:
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
jne near ptr loc_40a29e
push esi
push edi
push -1
call near ptr _Z16FindPlayerWantedi
mov edi, dword ptr [esp + 010h]
add esp, 4
test eax, eax
je short loc_40a1d7
push -1
call near ptr _Z16FindPlayerWantedi
mov ecx, dword ptr [eax + 02Ch]
add esp, 4
cmp ecx, 3
jge short loc_40a1d7
test edi, edi
je short loc_40a1d7
mov al, byte ptr ds:[_disablePoliceBikes]
test al, al
jne short loc_40a1d7
mov esi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp dword ptr ds:[unk_9654c0], esi
jae short loc_40a1c7
mov dl, byte ptr ds:[bCopBikeLoaded]
test dl, dl
sete al
push 0C350h
push 07530h
mov byte ptr ds:[bCopBikeLoaded], al
call near ptr random
add esp, 8
add eax, esi
mov dword ptr ds:[unk_9654c0], eax
loc_40a1c7:
mov al, byte ptr ds:[bCopBikeLoaded]
test al, al
je short loc_40a1de
mov edi, 4
jmp short loc_40a1de
loc_40a1d7:
mov byte ptr ds:[bCopBikeLoaded], 0
loc_40a1de:
mov eax, dword ptr [edi*4 + _copModelByTown]
lea edx, [eax + eax*4]
mov al, byte ptr [edx*4 + unk_8e4cd0]
mov cl, 1
cmp al, cl
jne near ptr loc_40a27b
mov eax, dword ptr [edi*4 + _copCarModelByTown]
lea eax, [eax + eax*4]
cmp byte ptr [eax*4 + unk_8e4cd0], cl
jne short loc_40a27b
xor esi, esi
mov edi, edi
loc_40a210:
cmp esi, edi
je short loc_40a275
cmp edi, 4
je short loc_40a247
mov ecx, dword ptr [esi*4 + _copModelByTown]
push ecx
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
mov edx, dword ptr [esi*4 + _copModelByTown]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx ecx, word ptr [eax + 0Ah]
add ecx, 04E20h
push ecx
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
add esp, 8
loc_40a247:
mov edx, dword ptr [esi*4 + _copCarModelByTown]
push edx
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
mov eax, dword ptr [esi*4 + _copCarModelByTown]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx edx, word ptr [ecx + 0Ah]
add edx, 04E20h
push edx
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
add esp, 8
loc_40a275:
inc esi
cmp esi, 4
jl short loc_40a210
loc_40a27b:
mov eax, dword ptr [edi*4 + _copModelByTown]
push 2
push eax
call near ptr _ZN10CStreaming12RequestModelEii
mov ecx, dword ptr [edi*4 + _copCarModelByTown]
push 2
push ecx
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 010h
pop edi
pop esi
loc_40a29e:
ret
db 090h
.text ends
end
