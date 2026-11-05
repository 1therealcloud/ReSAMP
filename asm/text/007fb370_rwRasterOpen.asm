.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwFreeListCreateAndPreallocateSpace:near
extern __rwRasterFreeListBlockSize:byte
extern __rwRasterFreeListPreallocBlocks:byte
extern _rasterTKList:byte
extern unk_c980b4:byte
extern unk_c980d8:byte
extern unk_c980dc:byte
public __rwRasterOpen
public loc_7fb470
.text segment byte public use32 'CODE'
__rwRasterOpen:
mov edx, dword ptr [esp + 8]
push ebx
push esi
mov esi, dword ptr ds:[_RwEngineInstance]
push edi
mov ecx, 0Dh
xor eax, eax
lea edi, [esi + edx*1 + 02Ch]
mov dword ptr ds:[unk_c980d8], edx
xor ebx, ebx
rep stosd
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c980d8]
push 040407h
push offset unk_c980b4
mov dword ptr [eax + ecx*1 + 038h], ebx
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c980d8]
mov dword ptr [edx + eax*1 + 03Ch], ebx
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c980d8]
mov dword ptr [ecx + edx*1 + 040h], ebx
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c980d8]
mov byte ptr [eax + ecx*1 + 04Dh], 080h
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c980d8]
mov dword ptr [edx + eax*1 + 030h], ebx
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c980d8]
mov dword ptr [ecx + edx*1 + 034h], ebx
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c980d8]
mov byte ptr [eax + ecx*1 + 04Ch], bl
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c980d8]
mov dword ptr [edx + eax*1 + 028h], ebx
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c980d8]
lea edx, [eax + ecx*1 + 02Ch]
mov dword ptr [eax + ecx*1], edx
mov eax, dword ptr ds:[__rwRasterFreeListPreallocBlocks]
mov ecx, dword ptr ds:[__rwRasterFreeListBlockSize]
mov edx, dword ptr ds:[_rasterTKList]
push eax
push 4
push ecx
push edx
call near ptr _RwFreeListCreateAndPreallocateSpace
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c980d8]
add esp, 018h
mov dword ptr [ecx + edx*1 + 060h], eax
mov eax, dword ptr ds:[unk_c980d8]
mov ecx, dword ptr ds:[_RwEngineInstance]
pop edi
pop esi
mov edx, dword ptr [ecx + eax*1 + 060h]
cmp edx, ebx
pop ebx
jne short loc_7fb470
xor eax, eax
ret
loc_7fb470:
mov eax, dword ptr ds:[unk_c980dc]
inc eax
mov dword ptr ds:[unk_c980dc], eax
mov eax, dword ptr [esp + 4]
ret
.text ends
end
