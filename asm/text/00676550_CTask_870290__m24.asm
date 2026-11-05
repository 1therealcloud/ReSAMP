.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_8702E8:byte
extern _eh_handler_676550:near
extern sub_594970:near
public CTask_870290__m24
public loc_676587
public loc_6765bd
public loc_6765ec
public loc_6765ff
public loc_676601
.text segment byte public use32 'CODE'
CTask_870290__m24:
push -1
push offset _eh_handler_676550
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push ebp
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi + 018h]
lea ebp, [edi + 018h]
xor ebx, ebx
cmp eax, ebx
jne short loc_676587
mov ecx, dword ptr [edi + 010h]
lea eax, [edi + 01Ch]
push eax
push ebp
push 0Ah
call near ptr sub_594970
loc_676587:
mov ecx, dword ptr [ebp]
mov byte ptr [ecx + 1], 1
cmp byte ptr [edi + 014h], bl
push 01Ch
je short loc_6765bd
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 010h], esi
cmp esi, ebx
mov dword ptr [esp + 01Ch], ebx
je short loc_6765ff
mov edi, dword ptr [edi + 01Ch]
mov ebp, dword ptr [ebp]
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
mov byte ptr [esi + 018h], bl
jmp short loc_6765ec
loc_6765bd:
mov byte ptr [edi + 014h], 1
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 010h], esi
cmp esi, ebx
mov dword ptr [esp + 01Ch], 1
je short loc_6765ff
mov edi, dword ptr [edi + 01Ch]
mov ebp, dword ptr [ebp]
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
mov byte ptr [esi + 018h], 1
loc_6765ec:
mov dword ptr [esi], offset __vt__CTask_8702E8
mov dword ptr [esi + 0Ch], ebp
mov dword ptr [esi + 010h], edi
mov dword ptr [esi + 014h], ebx
mov eax, esi
jmp short loc_676601
loc_6765ff:
xor eax, eax
loc_676601:
mov ecx, dword ptr [esp + 014h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
