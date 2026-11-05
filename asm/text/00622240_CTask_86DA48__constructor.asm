.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTask_86DA48:byte
extern _eh_handler_622240:near
public CTask_86DA48__constructor
public loc_62228a
.text segment byte public use32 'CODE'
CTask_86DA48__constructor:
push -1
push offset _eh_handler_622240
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN12CTaskComplexC2Ev
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 01Ch]
test ecx, ecx
mov dword ptr [esi + 0Ch], eax
lea eax, [esi + 010h]
mov dword ptr [esp + 010h], 0
mov dword ptr [esi], offset __vt__CTask_86DA48
mov dword ptr [eax], ecx
je short loc_62228a
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_62228a:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h,090h
.text ends
end
