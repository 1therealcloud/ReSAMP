.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskComplexDestroyCar:byte
extern _eh_handler_621c00:near
public CTaskComplexDestroyCar__ctor
public loc_621c58
.text segment byte public use32 'CODE'
CTaskComplexDestroyCar__ctor:
push -1
push offset _eh_handler_621c00
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN12CTaskComplexC2Ev
mov edx, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 018h]
test ecx, ecx
mov dword ptr [esi + 014h], edx
mov edx, dword ptr [esp + 020h]
mov dword ptr [esi + 018h], edx
mov edx, dword ptr [esp + 024h]
lea eax, [esi + 010h]
mov dword ptr [esp + 010h], 0
mov dword ptr [esi], offset __vt__CTaskComplexDestroyCar
mov dword ptr [eax], ecx
mov dword ptr [esi + 01Ch], edx
je short loc_621c58
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_621c58:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 010h
db 090h,090h,090h,090h
.text ends
end
