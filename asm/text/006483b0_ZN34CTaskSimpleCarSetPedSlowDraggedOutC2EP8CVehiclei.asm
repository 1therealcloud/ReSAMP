.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZTV34CTaskSimpleCarSetPedSlowDraggedOut:byte
extern _eh_handler_6483b0:near
public _ZN34CTaskSimpleCarSetPedSlowDraggedOutC2EP8CVehiclei
public loc_6483fa
.text segment byte public use32 'CODE'
_ZN34CTaskSimpleCarSetPedSlowDraggedOutC2EP8CVehiclei:
push -1
push offset _eh_handler_6483b0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN11CTaskSimpleC2Ev
mov ecx, dword ptr [esp + 018h]
test ecx, ecx
mov edx, dword ptr [esp + 01Ch]
lea eax, [esi + 8]
mov dword ptr [esp + 010h], 0
mov dword ptr [esi], offset _ZTV34CTaskSimpleCarSetPedSlowDraggedOut
mov dword ptr [eax], ecx
mov dword ptr [esi + 0Ch], edx
je short loc_6483fa
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_6483fa:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h,090h
.text ends
end
