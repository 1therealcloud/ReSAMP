.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9SetRenderState:near
extern _RwD3D9SetTransformWorld:near
extern _RwEngineInstance:byte
extern _RwResourcesFreeResEntry:near
extern __rxD3D9Instance:near
extern unk_c9bc58:byte
public _D3D9WorldSectorAllInOneNode
public loc_75e461
public loc_75e48d
public loc_75e4eb
public loc_75e504
public loc_75e532
.text segment byte public use32 'CODE'
_D3D9WorldSectorAllInOneNode:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
push ebx
push ebp
mov edx, dword ptr [ecx + 014h]
push esi
push edi
mov edi, dword ptr [eax]
mov dword ptr [esp + 018h], edx
cmp word ptr [edi + 082h], 0
jbe near ptr loc_75e532
mov eax, dword ptr [edi + 078h]
mov dword ptr [esp + 014h], eax
cmp word ptr [eax + 4], 0
jbe near ptr loc_75e532
mov ecx, dword ptr ds:[_RwEngineInstance]
mov esi, dword ptr [edi + 034h]
lea ebx, [edi + 034h]
mov edx, dword ptr [ecx + 4]
mov ebp, dword ptr [edx + 8]
test ebp, 01000000h
jne near ptr loc_75e4eb
test esi, esi
je short loc_75e461
xor ecx, ecx
mov cx, word ptr [eax + 6]
mov eax, dword ptr [esi + 018h]
cmp eax, ecx
je short loc_75e48d
push esi
call near ptr _RwResourcesFreeResEntry
mov eax, dword ptr [esp + 018h]
add esp, 4
loc_75e461:
mov edx, dword ptr [esp + 018h]
mov ecx, ebp
shr ecx, 019h
and ecx, 1
push ecx
mov ecx, dword ptr [edx]
push ecx
push eax
push ebx
push 0FFh
push edi
push edi
call near ptr __rxD3D9Instance
mov esi, eax
add esp, 01Ch
test esi, esi
jne short loc_75e4eb
pop edi
pop esi
pop ebp
pop ebx
ret
loc_75e48d:
mov eax, dword ptr [esi]
test eax, eax
je short loc_75e4eb
mov edx, dword ptr [esi + 4]
mov dword ptr [edx], eax
mov eax, dword ptr [esi]
mov ecx, dword ptr [esi + 4]
mov dword ptr [eax + 4], ecx
mov edx, dword ptr ds:[unk_c9bc58]
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr [edx + eax*1 + 024h]
mov edx, dword ptr [ecx]
mov dword ptr [esi], edx
mov eax, dword ptr ds:[unk_c9bc58]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [eax + ecx*1 + 024h]
mov dword ptr [esi + 4], edx
mov eax, dword ptr ds:[unk_c9bc58]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [eax + ecx*1 + 024h]
mov eax, dword ptr [edx]
mov dword ptr [eax + 4], esi
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9bc58]
mov eax, dword ptr [edx + ecx*1 + 024h]
mov dword ptr [eax], esi
loc_75e4eb:
test ebp, 02000000h
jne short loc_75e532
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [edx + 8]
test eax, eax
je short loc_75e504
push edi
call eax
add esp, 4
loc_75e504:
push 0
call near ptr _RwD3D9SetTransformWorld
push 0
push 08Fh
call near ptr _RwD3D9SetRenderState
mov eax, dword ptr [esp + 024h]
add esp, 0Ch
mov eax, dword ptr [eax + 0Ch]
test eax, eax
je short loc_75e532
push ebp
push 0FFh
push edi
push esi
call eax
add esp, 010h
loc_75e532:
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end
