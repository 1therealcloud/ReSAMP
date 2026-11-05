.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZTV31CTaskComplexCarSlowBeDraggedOut:byte
extern _eh_handler_648490:near
public _ZN31CTaskComplexCarSlowBeDraggedOutC2EP8CVehicleib
public loc_6484e8
.text segment byte public use32 'CODE'
_ZN31CTaskComplexCarSlowBeDraggedOutC2EP8CVehicleib:
push -1
push offset _eh_handler_648490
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
mov dl, byte ptr [esp + 020h]
lea eax, [esi + 0Ch]
mov dword ptr [esp + 010h], 0
mov dword ptr [esi], offset _ZTV31CTaskComplexCarSlowBeDraggedOut
mov dword ptr [eax], ecx
mov byte ptr [esi + 014h], dl
mov dword ptr [esi + 018h], 0
je short loc_6484e8
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_6484e8:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h
.text ends
end
