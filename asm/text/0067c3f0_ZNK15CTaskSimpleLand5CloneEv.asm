.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN5CTasknwEj:near
extern _ZTV15CTaskSimpleLand:byte
extern _eh_handler_67c3f0:near
public _ZNK15CTaskSimpleLand5CloneEv
public loc_67c46a
.text segment byte public use32 'CODE'
_ZNK15CTaskSimpleLand5CloneEv:
push -1
push offset _eh_handler_67c3f0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 014h
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
test esi, esi
mov dword ptr [esp + 014h], 0
je short loc_67c46a
mov edi, dword ptr [edi + 0Ch]
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov cl, byte ptr [esi + 010h]
cmp edi, -1
sete al
and al, 1
or al, 2
shl al, 1
and cl, 0FCh
or al, cl
mov dword ptr [esi + 0Ch], edi
mov byte ptr [esi + 010h], al
pop edi
mov dword ptr [esi], offset _ZTV15CTaskSimpleLand
mov dword ptr [esi + 8], 0
mov eax, esi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_67c46a:
mov ecx, dword ptr [esp + 0Ch]
pop edi
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h
.text ends
end
