.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTaskSimpleFall:byte
extern _eh_handler_67c180:near
public CTaskSimpleFall__clone
public loc_67c1e7
.text segment byte public use32 'CODE'
CTaskSimpleFall__clone:
push -1
push offset _eh_handler_67c180
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 020h
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 014h], eax
je short loc_67c1e7
push ebx
mov ebx, dword ptr [edi + 010h]
push ebp
mov ebp, dword ptr [edi + 018h]
mov edi, dword ptr [edi + 0Ch]
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esi + 018h], ebp
mov dword ptr [esi + 01Ch], ebp
pop ebp
mov dword ptr [esi + 010h], ebx
mov dword ptr [esi], offset __vt__CTaskSimpleFall
mov byte ptr [esi + 8], 0
mov dword ptr [esi + 0Ch], edi
mov dword ptr [esi + 014h], 0
mov eax, esi
pop ebx
loc_67c1e7:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
