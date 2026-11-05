.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_870B2C__constructor2:near
extern _ZN21CTaskSimpleHoldEntityC2EP7CEntityPK7CVectorhhPKcS6_i:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_870B74:byte
extern _eh_handler_692b70:near
public CTask_870B74__clone
public loc_692c01
public loc_692c67
.text segment byte public use32 'CODE'
CTask_870B74__clone:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_692b70
push eax
mov dword ptr fs:[0], esp
sub esp, 8
push esi
mov esi, ecx
mov eax, dword ptr [esi + 030h]
test eax, eax
push edi
push 040h
je short loc_692c01
call near ptr _ZN5CTasknwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 0Ch], edi
test edi, edi
mov dword ptr [esp + 018h], 0
je near ptr loc_692c67
mov ecx, dword ptr [esi + 028h]
mov edx, dword ptr [esi + 030h]
mov eax, dword ptr [esi + 03Ch]
push ecx
push edx
xor ecx, ecx
mov cl, byte ptr [esi + 019h]
xor edx, edx
mov dl, byte ptr [esi + 018h]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esi + 02Ch]
push eax
lea eax, [esi + 0Ch]
push ecx
mov ecx, dword ptr [esi + 8]
push edx
push eax
push ecx
mov ecx, edi
call near ptr CTask_870B2C__constructor2
mov edx, dword ptr [esp + 8]
mov dword ptr [edi + 03Ch], edx
mov dword ptr [edi], offset __vt__CTask_870B74
mov eax, edi
pop edi
pop esi
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
add esp, 014h
ret
loc_692c01:
call near ptr _ZN5CTasknwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 0Ch], edi
test edi, edi
mov dword ptr [esp + 018h], 1
je short loc_692c67
mov eax, dword ptr [esi + 03Ch]
mov ecx, dword ptr [esi + 024h]
mov edx, dword ptr [esi + 020h]
push 0
push ecx
mov dword ptr [esp + 010h], eax
xor eax, eax
mov al, byte ptr [esi + 019h]
xor ecx, ecx
mov cl, byte ptr [esi + 018h]
push edx
lea edx, [esi + 0Ch]
push eax
mov eax, dword ptr [esi + 8]
push ecx
push edx
push eax
mov ecx, edi
call near ptr _ZN21CTaskSimpleHoldEntityC2EP7CEntityPK7CVectorhhPKcS6_i
mov ecx, dword ptr [esp + 8]
mov dword ptr [edi + 03Ch], ecx
mov dword ptr [edi], offset __vt__CTask_870B74
mov eax, edi
pop edi
pop esi
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
add esp, 014h
ret
loc_692c67:
mov ecx, dword ptr [esp + 010h]
pop edi
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
