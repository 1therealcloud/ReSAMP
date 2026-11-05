.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTask_86DA98:byte
extern _eh_handler_6227c0:near
public _ZN27CTaskComplexKillPedFromBoatC2EP4CPed
public loc_622803
.text segment byte public use32 'CODE'
_ZN27CTaskComplexKillPedFromBoatC2EP4CPed:
push -1
push offset _eh_handler_6227c0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 018h]
test ecx, ecx
lea eax, [esi + 0Ch]
mov dword ptr [esp + 010h], 0
mov dword ptr [esi], offset __vt__CTask_86DA98
mov dword ptr [eax], ecx
je short loc_622803
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_622803:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
