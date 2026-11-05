.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexD2Ev:near
extern _ZN28CTaskUtilityLineUpPedWithCarD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZTV31CTaskComplexCarSlowBeDraggedOut:byte
extern _ZdlPv:near
extern _eh_handler_64c580:near
public _ZN31CTaskComplexCarSlowBeDraggedOutD2Ev
public loc_64c5bc
public loc_64c5d3
.text segment byte public use32 'CODE'
_ZN31CTaskComplexCarSlowBeDraggedOutD2Ev:
push -1
push offset _eh_handler_64c580
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
mov dword ptr [esi], offset _ZTV31CTaskComplexCarSlowBeDraggedOut
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
lea eax, [esi + 0Ch]
mov dword ptr [esp + 014h], 0
je short loc_64c5bc
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_64c5bc:
mov edi, dword ptr [esi + 018h]
test edi, edi
je short loc_64c5d3
mov ecx, edi
call near ptr _ZN28CTaskUtilityLineUpPedWithCarD2Ev
push edi
call near ptr _ZdlPv
add esp, 4
loc_64c5d3:
mov ecx, esi
mov dword ptr [esp + 014h], 0FFFFFFFFh
call near ptr _ZN12CTaskComplexD2Ev
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
