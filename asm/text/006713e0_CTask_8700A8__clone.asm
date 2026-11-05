.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_8700A8__constructor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_6713e0:near
public CTask_8700A8__clone
public loc_67144d
public loc_67144f
.text segment byte public use32 'CODE'
CTask_8700A8__clone:
push -1
push offset _eh_handler_6713e0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 060h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_67144d
mov ecx, dword ptr [esi + 04Ch]
mov edx, dword ptr [esi + 03Ch]
shr ecx, 3
and ecx, 0FFFFFF01h
push ecx
xor ecx, ecx
mov cl, byte ptr [esi + 04Ch]
push edx
mov edx, dword ptr [esi + 024h]
and ecx, 0FFFFFF01h
push ecx
mov ecx, dword ptr [esi + 020h]
push edx
mov edx, dword ptr [esi + 01Ch]
push ecx
push edx
mov edx, dword ptr [esi + 018h]
lea ecx, [esi + 0Ch]
push ecx
push edx
mov ecx, eax
call near ptr CTask_8700A8__constructor
jmp short loc_67144f
loc_67144d:
xor eax, eax
loc_67144f:
mov ecx, dword ptr [esi + 028h]
mov dword ptr [eax + 028h], ecx
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
