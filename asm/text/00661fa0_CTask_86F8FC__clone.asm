.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_86F8FC:byte
extern _eh_handler_661fa0:near
public CTask_86F8FC__clone
public loc_662023
.text segment byte public use32 'CODE'
CTask_86F8FC__clone:
push -1
push offset _eh_handler_661fa0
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
je short loc_662023
mov edi, dword ptr [edi + 0Ch]
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
mov dword ptr [esi], offset __vt__CTask_86F8FC
mov dword ptr [esi + 010h], ebx
mov dword ptr [esi + 014h], ebx
mov byte ptr [esi + 018h], bl
mov byte ptr [esi + 019h], bl
mov dword ptr [esi + 01Ch], ebx
mov dword ptr [esi + 020h], ebx
mov byte ptr [esi + 024h], bl
mov byte ptr [esi + 025h], bl
mov dword ptr [esi + 028h], ebx
mov dword ptr [esi + 02Ch], ebx
mov byte ptr [esi + 030h], bl
mov byte ptr [esi + 031h], bl
mov dword ptr [esi + 0Ch], edi
pop edi
mov byte ptr [esi + 034h], bl
mov eax, esi
pop esi
pop ebx
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_662023:
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
xor eax, eax
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
