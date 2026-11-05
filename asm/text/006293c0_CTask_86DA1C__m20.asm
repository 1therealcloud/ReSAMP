.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji:near
extern _ZN5CTasknwEj:near
extern _eh_handler_6293c0:near
extern sub_6221d0:near
public CTask_86DA1C__m20
public loc_629448
public loc_62945d
.text segment byte public use32 'CODE'
CTask_86DA1C__m20:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6293c0
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 0CBh
je short loc_629448
cmp eax, 03E8h
jne short loc_62945d
mov ecx, dword ptr [esp + 018h]
push ecx
mov ecx, esi
call near ptr sub_6221d0
mov edi, eax
test edi, edi
je short loc_629448
push 038h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_629448
mov edx, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 010h]
push 1
push edx
mov edx, dword ptr [esi + 0Ch]
push ecx
push edx
push -1
push edi
mov ecx, eax
call near ptr _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_629448:
xor eax, eax
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_62945d:
mov ecx, dword ptr [esp + 8]
mov eax, edi
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
