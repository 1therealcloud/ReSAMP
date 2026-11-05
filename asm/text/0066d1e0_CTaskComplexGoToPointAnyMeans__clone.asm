.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexGoToPointAnyMeans__ctor_0:near
extern _ZN5CTasknwEj:near
extern _eh_handler_66d1e0:near
public CTaskComplexGoToPointAnyMeans__clone
public loc_66d23e
.text segment byte public use32 'CODE'
CTaskComplexGoToPointAnyMeans__clone:
push -1
push offset _eh_handler_66d1e0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 034h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_66d23e
mov ecx, dword ptr [esi + 024h]
mov edx, dword ptr [esi + 01Ch]
push ecx
mov ecx, dword ptr [esi + 020h]
push edx
push ecx
mov ecx, dword ptr [esi + 018h]
lea edx, [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr CTaskComplexGoToPointAnyMeans__ctor_0
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_66d23e:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end
