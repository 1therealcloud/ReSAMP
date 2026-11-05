.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_8702E8:byte
extern _eh_handler_6762b0:near
extern sub_6750a0:near
public CTask_8701E8__m24
public loc_67631d
.text segment byte public use32 'CODE'
CTask_8701E8__m24:
push -1
push offset _eh_handler_6762b0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
mov edi, ecx
mov ecx, dword ptr [esp + 01Ch]
lea eax, [esp + 01Ch]
push eax
push ecx
mov ecx, edi
call near ptr sub_6750a0
push 01Ch
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 014h], eax
je short loc_67631d
push ebx
mov ebx, dword ptr [edi + 010h]
mov edi, dword ptr [edi + 014h]
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
mov edx, dword ptr [esp + 020h]
mov dword ptr [esi + 010h], ebx
mov dword ptr [esi], offset __vt__CTask_8702E8
mov dword ptr [esi + 0Ch], edi
mov dword ptr [esi + 014h], edx
mov byte ptr [esi + 018h], 1
mov eax, esi
pop ebx
loc_67631d:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
.text ends
end
