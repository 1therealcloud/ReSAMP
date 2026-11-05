.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTask_86E74C:byte
extern _eh_handler_63b030:near
public CTask_86E74C__constructor
public loc_63b09c
.text segment byte public use32 'CODE'
CTask_86E74C__constructor:
push -1
push offset _eh_handler_63b030
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 018h]
mov dword ptr [esi + 0Ch], ecx
mov ecx, dword ptr [esp + 020h]
lea eax, [esi + 0Ch]
mov dword ptr [esi + 010h], ecx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [esi + 014h], ecx
mov cl, byte ptr [esp + 024h]
xor edx, edx
mov byte ptr [esi + 018h], cl
mov dword ptr [esi], offset __vt__CTask_86E74C
mov dword ptr [esi + 01Ch], 6
mov dword ptr [esi + 020h], edx
mov dword ptr [esi + 024h], edx
mov byte ptr [esi + 028h], dl
mov byte ptr [esi + 029h], dl
mov ecx, dword ptr [eax]
cmp ecx, edx
mov dword ptr [esp + 010h], edx
je short loc_63b09c
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_63b09c:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 010h
.text ends
end
