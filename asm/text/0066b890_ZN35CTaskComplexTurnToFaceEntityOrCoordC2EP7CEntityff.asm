.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZTV35CTaskComplexTurnToFaceEntityOrCoord:byte
extern _eh_handler_66b890:near
public _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff
public loc_66b8d7
.text segment byte public use32 'CODE'
_ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff:
push -1
push offset _eh_handler_66b890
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
mov dword ptr [esi], offset _ZTV35CTaskComplexTurnToFaceEntityOrCoord
mov dword ptr [eax], ecx
mov byte ptr [esi + 010h], 1
je short loc_66b8d7
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_66b8d7:
mov ecx, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esi + 024h], ecx
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi + 020h], eax
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
