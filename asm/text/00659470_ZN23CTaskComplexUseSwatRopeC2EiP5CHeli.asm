.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZTV23CTaskComplexUseSwatRope:byte
extern _eh_handler_659470:near
public _ZN23CTaskComplexUseSwatRopeC2EiP5CHeli
.text segment byte public use32 'CODE'
_ZN23CTaskComplexUseSwatRopeC2EiP5CHeli:
push -1
push offset _eh_handler_659470
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 018h]
xor eax, eax
mov dword ptr [esp + 010h], eax
mov dword ptr [esi + 010h], eax
or byte ptr [esi + 014h], 1
lea eax, [esi + 018h]
mov dword ptr [esi + 0Ch], ecx
mov ecx, dword ptr [esp + 01Ch]
push eax
mov dword ptr [esi], offset _ZTV23CTaskComplexUseSwatRope
mov dword ptr [eax], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h
.text ends
end
