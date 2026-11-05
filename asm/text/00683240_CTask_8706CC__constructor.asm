.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTask_8706CC:byte
extern _eh_handler_683240:near
public CTask_8706CC__constructor
.text segment byte public use32 'CODE'
CTask_8706CC__constructor:
push -1
push offset _eh_handler_683240
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN12CTaskComplexC2Ev
mov edx, dword ptr [esp + 018h]
lea eax, [esi + 0Ch]
mov dword ptr [eax], edx
mov edx, dword ptr [esp + 01Ch]
xor ecx, ecx
mov dword ptr [esi], offset __vt__CTask_8706CC
mov dword ptr [esi + 010h], edx
mov dword ptr [esp + 010h], ecx
mov dword ptr [esi + 014h], ecx
mov dword ptr [esi + 018h], ecx
mov dword ptr [esi + 01Ch], ecx
mov ecx, dword ptr [eax]
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi + 010h], eax
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h,090h,090h,090h,090h,090h
.text ends
end
