.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_86F4C8:byte
extern _eh_handler_659a10:near
public CTask_86F4C8__clone
public loc_659a7d
.text segment byte public use32 'CODE'
CTask_86F4C8__clone:
push -1
push offset _eh_handler_659a10
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 018h
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
test esi, esi
mov dword ptr [esp + 014h], 0
je short loc_659a7d
mov edi, dword ptr [edi + 0Ch]
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov al, byte ptr [esi + 8]
and al, 0FDh
or al, 1
mov dword ptr [esi + 0Ch], edi
mov byte ptr [esi + 8], al
pop edi
mov dword ptr [esi], offset __vt__CTask_86F4C8
mov dword ptr [esi + 010h], 0
mov eax, esi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_659a7d:
mov ecx, dword ptr [esp + 0Ch]
pop edi
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end
