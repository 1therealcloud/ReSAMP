.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexSmartFleePoint__ctor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_65ced0:near
public CTaskComplexSmartFleePoint__clone
public loc_65cf2c
.text segment byte public use32 'CODE'
CTaskComplexSmartFleePoint__clone:
push -1
push offset _eh_handler_65ced0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 044h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_65cf2c
mov ecx, dword ptr [esi + 028h]
mov edx, dword ptr [esi + 02Ch]
push ecx
xor ecx, ecx
mov cl, byte ptr [esi + 024h]
push edx
add esi, 018h
push ecx
push esi
mov ecx, eax
call near ptr CTaskComplexSmartFleePoint__ctor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_65cf2c:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h
.text ends
end
