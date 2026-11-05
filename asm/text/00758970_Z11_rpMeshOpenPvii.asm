.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern __rwFreeListCreate:near
extern unk_c926f0:byte
extern unk_c9b8c0:byte
extern unk_c9b8c4:byte
public _Z11_rpMeshOpenPvii
public loc_75899f
.text segment byte public use32 'CODE'
_Z11_rpMeshOpenPvii:
mov eax, dword ptr [esp + 8]
mov dword ptr ds:[unk_c9b8c0], eax
mov eax, dword ptr ds:[unk_c9b8c4]
test eax, eax
jne short loc_75899f
push 040502h
push 4
push 032h
push 0Ch
call near ptr __rwFreeListCreate
add esp, 010h
mov dword ptr ds:[unk_c926f0], eax
test eax, eax
jne short loc_75899f
ret
loc_75899f:
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9b8c0]
mov ecx, 1
push esi
mov word ptr [edx + eax*1], cx
mov eax, dword ptr ds:[unk_c9b8c4]
mov edx, dword ptr ds:[_RwEngineInstance]
inc eax
mov dword ptr ds:[unk_c9b8c4], eax
mov eax, dword ptr ds:[unk_c9b8c0]
mov byte ptr [edx + eax*1 + 8], 3
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9b8c0]
mov byte ptr [edx + eax*1 + 9], 4
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9b8c0]
mov byte ptr [edx + eax*1 + 0Ah], 5
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9b8c0]
mov byte ptr [edx + eax*1 + 0Ch], cl
mov edx, dword ptr ds:[_RwEngineInstance]
mov esi, dword ptr ds:[unk_c9b8c0]
mov al, 2
mov byte ptr [edx + esi*1 + 010h], al
mov edx, dword ptr ds:[_RwEngineInstance]
mov esi, dword ptr ds:[unk_c9b8c0]
mov byte ptr [edx + esi*1 + 018h], 6
mov edx, dword ptr ds:[_RwEngineInstance]
mov esi, dword ptr ds:[unk_c9b8c0]
mov byte ptr [edx + esi*1 + 028h], 4
mov edx, dword ptr ds:[_RwEngineInstance]
mov esi, dword ptr ds:[unk_c9b8c0]
mov byte ptr [edx + esi*1 + 029h], 8
mov edx, dword ptr ds:[_RwEngineInstance]
mov esi, dword ptr ds:[unk_c9b8c0]
mov byte ptr [edx + esi*1 + 02Ah], 0
mov edx, dword ptr ds:[_RwEngineInstance]
mov esi, dword ptr ds:[unk_c9b8c0]
mov byte ptr [edx + esi*1 + 02Bh], cl
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9b8c0]
pop esi
mov byte ptr [ecx + edx*1 + 02Ch], al
mov eax, dword ptr ds:[unk_c9b8c0]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov byte ptr [ecx + eax*1 + 02Dh], 010h
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
