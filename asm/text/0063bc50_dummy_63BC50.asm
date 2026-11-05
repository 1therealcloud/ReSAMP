.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CTaskSimpleCarSetPedOutC2EP8CVehicleib:near
extern _ZN5CTasknwEj:near
extern _eh_handler_63bc50:near
public dummy_63BC50
public loc_63bcb1
public loc_63bcb3
.text segment byte public use32 'CODE'
dummy_63BC50:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_63bc50
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 014h]
xor eax, eax
cmp ecx, 0330h
jne short loc_63bcb3
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je short loc_63bcb1
mov ecx, dword ptr [esi + 0Ch]
push 1
push 0
push ecx
mov ecx, eax
call near ptr _ZN23CTaskSimpleCarSetPedOutC2EP8CVehicleib
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_63bcb1:
xor eax, eax
loc_63bcb3:
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
