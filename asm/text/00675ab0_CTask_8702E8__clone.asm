.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_8702E8:byte
extern _eh_handler_675ab0:near
public CTask_8702E8__clone
public loc_675b19
.text segment byte public use32 'CODE'
CTask_8702E8__clone:
push -1
push offset _eh_handler_675ab0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 8
push esi
push edi
push 01Ch
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 0Ch], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 018h], eax
je short loc_675b19
mov eax, dword ptr [edi + 010h]
push ebx
mov bl, byte ptr [edi + 018h]
push ebp
mov ebp, dword ptr [edi + 014h]
mov edi, dword ptr [edi + 0Ch]
mov ecx, esi
mov dword ptr [esp + 010h], eax
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esi + 014h], ebp
pop ebp
mov byte ptr [esi + 018h], bl
mov dword ptr [esi], offset __vt__CTask_8702E8
mov dword ptr [esi + 0Ch], edi
mov dword ptr [esi + 010h], ecx
mov eax, esi
pop ebx
loc_675b19:
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
