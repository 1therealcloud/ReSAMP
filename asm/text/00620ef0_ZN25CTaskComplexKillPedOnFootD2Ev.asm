.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZTV25CTaskComplexKillPedOnFoot:byte
extern _eh_handler_620ef0:near
public _ZN25CTaskComplexKillPedOnFootD2Ev
public loc_620f2b
.text segment byte public use32 'CODE'
_ZN25CTaskComplexKillPedOnFootD2Ev:
push -1
push offset _eh_handler_620ef0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV25CTaskComplexKillPedOnFoot
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
lea eax, [esi + 010h]
mov dword ptr [esp + 010h], 0
je short loc_620f2b
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_620f2b:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN12CTaskComplexD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
