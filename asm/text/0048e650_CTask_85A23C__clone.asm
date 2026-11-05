.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CTaskComplexWanderC2Eihbf:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_85A23C:byte
extern _eh_handler_48e650:near
extern unk_86fcb0:byte
public CTask_85A23C__clone
public loc_48e6d1
.text segment byte public use32 'CODE'
CTask_85A23C__clone:
push -1
push offset _eh_handler_48e650
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
push edi
push 038h
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 0Ch], esi
xor ebx, ebx
cmp esi, ebx
mov dword ptr [esp + 018h], ebx
je short loc_48e6d1
mov eax, dword ptr ds:[unk_86fcb0]
xor ecx, ecx
mov cl, byte ptr [edi + 024h]
xor edx, edx
mov dl, byte ptr [edi + 010h]
push eax
mov eax, dword ptr [edi + 0Ch]
and ecx, 0FFFFFF01h
push ecx
push edx
push eax
mov ecx, esi
call near ptr _ZN18CTaskComplexWanderC2Eihbf
mov dword ptr [esi], offset __vt__CTask_85A23C
mov dword ptr [esi + 028h], ebx
mov dword ptr [esi + 02Ch], ebx
mov byte ptr [esi + 030h], bl
mov byte ptr [esi + 031h], bl
pop edi
mov dword ptr [esi + 034h], ebx
mov eax, esi
pop esi
pop ebx
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_48e6d1:
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
xor eax, eax
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
