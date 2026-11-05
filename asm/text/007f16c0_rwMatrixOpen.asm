.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _MatrixMultiply:near
extern _RwEngineInstance:byte
extern _RwFreeListCreateAndPreallocateSpace:near
extern __rwMatrixFreeListBlockSize:byte
extern __rwMatrixFreeListPreallocBlocks:byte
extern unk_c97998:byte
extern unk_c979bc:byte
extern unk_c979c0:byte
public __rwMatrixOpen
public loc_7f1716
.text segment byte public use32 'CODE'
__rwMatrixOpen:
mov ecx, dword ptr ds:[__rwMatrixFreeListPreallocBlocks]
mov edx, dword ptr ds:[__rwMatrixFreeListBlockSize]
mov eax, dword ptr [esp + 8]
sub esp, 0Ch
mov dword ptr ds:[unk_c979bc], eax
push 04000Dh
push offset unk_c97998
push ecx
push 4
push edx
push 040h
call near ptr _RwFreeListCreateAndPreallocateSpace
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c979bc]
add esp, 018h
mov dword ptr [ecx + edx*1], eax
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c979bc]
cmp dword ptr [eax + ecx*1], 0
jne short loc_7f1716
xor eax, eax
add esp, 0Ch
ret
loc_7f1716:
mov dword ptr [eax + ecx*1 + 4], 020000h
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c979bc]
db 0C7h,044h,024h,00h,0Ah,0D7h,023h,03Ch ; mov dword ptr [esp], 0x3c23d70a
mov dword ptr [esp + 4], 03C23D70Ah
mov dword ptr [esp + 8], 03C23D70Ah
mov dword ptr [eax + ecx*1 + 8], offset _MatrixMultiply
mov edx, dword ptr ds:[unk_c979bc]
mov eax, dword ptr ds:[_RwEngineInstance]
lea ecx, [eax + edx*1 + 0Ch]
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov eax, dword ptr ds:[unk_c979c0]
inc eax
mov dword ptr ds:[unk_c979c0], eax
mov eax, dword ptr [esp + 010h]
add esp, 0Ch
ret
db 090h
.text ends
end
