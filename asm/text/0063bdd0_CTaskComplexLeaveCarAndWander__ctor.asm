.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskComplexLeaveCarAndWander:byte
extern _eh_handler_63bdd0:near
public CTaskComplexLeaveCarAndWander__ctor
public loc_63be28
.text segment byte public use32 'CODE'
CTaskComplexLeaveCarAndWander__ctor:
push -1
push offset _eh_handler_63bdd0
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
mov dword ptr [esi + 010h], edx
mov edx, dword ptr [esp + 020h]
mov dword ptr [esi + 014h], edx
mov dl, byte ptr [esp + 024h]
lea eax, [esi + 0Ch]
mov dword ptr [esp + 010h], 0
mov dword ptr [esi], offset __vt__CTaskComplexLeaveCarAndWander
mov dword ptr [eax], ecx
mov byte ptr [esi + 018h], dl
je short loc_63be28
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_63be28:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 010h
db 090h,090h,090h,090h
.text ends
end
