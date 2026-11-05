.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TempVertexBuffer:byte
extern _RwEngineInstance:byte
extern flags:byte
extern ltm:byte
extern unk_a9ae58:byte
extern unk_a9ae5c:byte
extern unk_a9ae64:byte
extern unk_a9ae6c:byte
public _Z11RenderBeginP8RwRasterP11RwMatrixTagj
public loc_4a140d
.text segment byte public use32 'CODE'
_Z11RenderBeginP8RwRasterP11RwMatrixTagj:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [esp + 8]
mov dword ptr ds:[ltm], eax
xor eax, eax
lea edx, [esp + 8]
push edx
mov dword ptr ds:[unk_a9ae5c], eax
mov dword ptr ds:[unk_a9ae58], eax
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
mov dword ptr ds:[unk_a9ae64], esi
mov dword ptr ds:[flags], ecx
mov dword ptr ds:[unk_a9ae6c], offset TempVertexBuffer
call dword ptr [eax + 024h]
mov eax, dword ptr [esp + 010h]
add esp, 8
cmp eax, esi
je short loc_4a140d
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
push 1
call dword ptr [ecx + 020h]
add esp, 8
loc_4a140d:
pop esi
ret
db 090h
.text ends
end
