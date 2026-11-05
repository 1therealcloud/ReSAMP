.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_870B2C__constructor2:near
extern _ZN21CTaskSimpleHoldEntityC2EP7CEntityPK7CVectorhhPKcS6_i:near
extern _ZN5CTasknwEj:near
extern _eh_handler_6929b0:near
public CTask_870B2C__clone
public loc_692a25
public loc_692a72
.text segment byte public use32 'CODE'
CTask_870B2C__clone:
push -1
push offset _eh_handler_6929b0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 030h]
test eax, eax
push 03Ch
je short loc_692a25
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je near ptr loc_692a72
mov ecx, dword ptr [esi + 028h]
mov edx, dword ptr [esi + 030h]
push ecx
mov ecx, dword ptr [esi + 02Ch]
push edx
push ecx
xor edx, edx
mov dl, byte ptr [esi + 019h]
xor ecx, ecx
mov cl, byte ptr [esi + 018h]
push edx
lea edx, [esi + 0Ch]
push ecx
mov ecx, dword ptr [esi + 8]
push edx
push ecx
mov ecx, eax
call near ptr CTask_870B2C__constructor2
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_692a25:
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 1
je short loc_692a72
mov edx, dword ptr [esi + 024h]
mov ecx, dword ptr [esi + 020h]
push 0
push edx
push ecx
xor edx, edx
mov dl, byte ptr [esi + 019h]
xor ecx, ecx
mov cl, byte ptr [esi + 018h]
push edx
lea edx, [esi + 0Ch]
push ecx
mov ecx, dword ptr [esi + 8]
push edx
push ecx
mov ecx, eax
call near ptr _ZN21CTaskSimpleHoldEntityC2EP7CEntityPK7CVectorhhPKcS6_i
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_692a72:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
