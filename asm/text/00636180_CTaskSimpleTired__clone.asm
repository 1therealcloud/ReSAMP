.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTaskSimpleTired:byte
extern _eh_handler_636180:near
public CTaskSimpleTired__clone
public loc_6361eb
.text segment byte public use32 'CODE'
CTaskSimpleTired__clone:
push -1
push offset _eh_handler_636180
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
push edi
push 01Ch
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 0Ch], esi
xor ebx, ebx
cmp esi, ebx
mov dword ptr [esp + 018h], ebx
je short loc_6361eb
mov edi, dword ptr [edi + 8]
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esi + 8], edi
mov dword ptr [esi], offset __vt__CTaskSimpleTired
mov dword ptr [esi + 0Ch], ebx
mov dword ptr [esi + 010h], ebx
mov byte ptr [esi + 014h], bl
mov byte ptr [esi + 015h], bl
pop edi
mov dword ptr [esi + 018h], ebx
mov eax, esi
pop esi
pop ebx
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_6361eb:
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
xor eax, eax
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h
.text ends
end
