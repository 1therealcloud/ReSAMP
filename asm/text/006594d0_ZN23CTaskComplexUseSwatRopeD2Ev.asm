.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZTV23CTaskComplexUseSwatRope:byte
extern _eh_handler_6594d0:near
public _ZN23CTaskComplexUseSwatRopeD2Ev
public loc_659511
.text segment byte public use32 'CODE'
_ZN23CTaskComplexUseSwatRopeD2Ev:
push -1
push offset _eh_handler_6594d0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV23CTaskComplexUseSwatRope
test byte ptr [esi + 014h], 1
mov dword ptr [esp + 010h], 0
je short loc_659511
mov ecx, dword ptr [esi + 018h]
test ecx, ecx
lea eax, [esi + 018h]
je short loc_659511
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_659511:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN12CTaskComplexD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end
