.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_870B50__constructor:near
extern CTask_870B50__constructor3:near
extern _ZN5CTasknwEj:near
extern _eh_handler_692a90:near
public CTask_870B50__clone
public loc_692b09
public loc_692b58
.text segment byte public use32 'CODE'
CTask_870B50__clone:
push -1
push offset _eh_handler_692a90
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 030h]
test eax, eax
push 04Ch
je short loc_692b09
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je near ptr loc_692b58
mov ecx, dword ptr [esi + 03Ch]
mov edx, dword ptr [esi + 028h]
push ecx
mov ecx, dword ptr [esi + 030h]
push edx
mov edx, dword ptr [esi + 02Ch]
push ecx
push edx
xor ecx, ecx
mov cl, byte ptr [esi + 019h]
xor edx, edx
mov dl, byte ptr [esi + 018h]
push ecx
lea ecx, [esi + 0Ch]
push edx
mov edx, dword ptr [esi + 8]
push ecx
push edx
mov ecx, eax
call near ptr CTask_870B50__constructor3
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_692b09:
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 1
je short loc_692b58
mov ecx, dword ptr [esi + 03Ch]
mov edx, dword ptr [esi + 024h]
push ecx
mov ecx, dword ptr [esi + 020h]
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
call near ptr CTask_870B50__constructor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_692b58:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
