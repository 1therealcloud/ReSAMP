.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexFleeShooting__ctor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_65cfb0:near
public CTaskComplexFleeShooting__clone
public loc_65d01c
.text segment byte public use32 'CODE'
CTaskComplexFleeShooting__clone:
push -1
push offset _eh_handler_65cfb0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 054h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_65d01c
mov ecx, dword ptr [esi + 02Ch]
mov edx, dword ptr [esi + 028h]
push ecx
mov ecx, dword ptr [esi + 044h]
push edx
mov edx, dword ptr [esi + 040h]
push ecx
mov ecx, dword ptr [esi + 01Ch]
push edx
mov edx, dword ptr [esi + 020h]
push ecx
xor ecx, ecx
mov cl, byte ptr [esi + 024h]
push edx
mov edx, dword ptr [esi + 0Ch]
push ecx
push edx
mov ecx, eax
call near ptr CTaskComplexFleeShooting__ctor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_65d01c:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h
.text ends
end
