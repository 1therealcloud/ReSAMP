.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86D594__constructor:near
extern CTask_86D594__constructor2:near
extern _ZN5CTasknwEj:near
extern _eh_handler_61b890:near
public CTask_86D594__clone
public loc_61b90d
public loc_61b960
.text segment byte public use32 'CODE'
CTask_86D594__clone:
push -1
push offset _eh_handler_61b890
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 044h]
test eax, eax
push 070h
je short loc_61b90d
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je near ptr loc_61b960
mov edx, dword ptr [esi + 05Ch]
xor ecx, ecx
mov cl, byte ptr [esi + 0Ch]
and cl, 4
shr cl, 2
push ecx
mov ecx, dword ptr [esi + 050h]
push edx
mov edx, dword ptr [esi + 04Ch]
push ecx
mov ecx, dword ptr [esi + 048h]
push edx
mov edx, dword ptr [esi + 018h]
push ecx
push edx
lea ecx, [esi + 034h]
push ecx
add esi, 01Ch
push esi
mov ecx, eax
call near ptr CTask_86D594__constructor2
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_61b90d:
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 1
je short loc_61b960
mov ecx, dword ptr [esi + 05Ch]
xor edx, edx
mov dl, byte ptr [esi + 0Ch]
and dl, 4
shr dl, 2
push edx
mov edx, dword ptr [esi + 050h]
push ecx
mov ecx, dword ptr [esi + 04Ch]
push edx
mov edx, dword ptr [esi + 048h]
push ecx
mov ecx, dword ptr [esi + 014h]
push edx
mov edx, dword ptr [esi + 010h]
push ecx
push edx
mov ecx, eax
call near ptr CTask_86D594__constructor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_61b960:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
