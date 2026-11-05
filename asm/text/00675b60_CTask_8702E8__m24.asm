.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_8702BC:byte
extern _eh_handler_675b60:near
public CTask_8702E8__m24
public loc_675b92
public loc_675beb
.text segment byte public use32 'CODE'
CTask_8702E8__m24:
push -1
push offset _eh_handler_675b60
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push edi
mov edi, ecx
mov eax, dword ptr [edi + 0Ch]
test eax, eax
jne short loc_675b92
pop edi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_675b92:
push esi
push 018h
mov byte ptr [eax + 1], 1
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
test esi, esi
mov dword ptr [esp + 014h], 0
je short loc_675beb
push ebx
mov bl, byte ptr [edi + 018h]
push ebp
mov ebp, dword ptr [edi + 010h]
mov edi, dword ptr [edi + 0Ch]
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
mov dword ptr [esi + 010h], ebp
pop ebp
mov byte ptr [esi + 014h], bl
pop ebx
mov dword ptr [esi + 0Ch], edi
mov dword ptr [esi], offset __vt__CTask_8702BC
mov eax, esi
pop esi
pop edi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_675beb:
mov ecx, dword ptr [esp + 0Ch]
pop esi
xor eax, eax
pop edi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
.text ends
end
