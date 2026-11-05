.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_870338__constructor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_675ef0:near
public CTask_870338__clone
public loc_675f4e
.text segment byte public use32 'CODE'
CTask_870338__clone:
push -1
push offset _eh_handler_675ef0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 030h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_675f4e
xor ecx, ecx
mov cl, byte ptr [esi + 011h]
xor edx, edx
mov dl, byte ptr [esi + 010h]
push ecx
mov ecx, dword ptr [esi + 0Ch]
push edx
mov edx, dword ptr [esi + 8]
push ecx
push edx
mov ecx, eax
call near ptr CTask_870338__constructor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_675f4e:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end
