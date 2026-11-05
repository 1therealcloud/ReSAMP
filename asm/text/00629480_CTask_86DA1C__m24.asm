.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji:near
extern _ZN5CTasknwEj:near
extern _eh_handler_629480:near
extern sub_6221d0:near
public CTask_86DA1C__m24
public loc_6294ee
public loc_62952d
.text segment byte public use32 'CODE'
CTask_86DA1C__m24:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_629480
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
push esi
push edi
push eax
mov esi, ecx
call near ptr sub_6221d0
mov edi, eax
test edi, edi
je short loc_6294ee
push 038h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_62952d
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [esi + 010h]
push 1
push ecx
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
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
loc_6294ee:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 1
je short loc_62952d
push 041000000h
push 0
push 0
push 0
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_62952d:
mov ecx, dword ptr [esp + 8]
pop edi
xor eax, eax
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
