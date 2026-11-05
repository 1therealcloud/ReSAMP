.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZTV6CEvent:byte
extern __vt__CEventPotentialWalkIntoVehicle:byte
extern _eh_handler_4ae3c0:near
public CEventPotentialWalkIntoVehicle__dtor
public loc_4ae3fb
.text segment byte public use32 'CODE'
CEventPotentialWalkIntoVehicle__dtor:
push -1
push offset _eh_handler_4ae3c0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset __vt__CEventPotentialWalkIntoVehicle
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [esi + 014h]
mov dword ptr [esp + 010h], 0
je short loc_4ae3fb
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_4ae3fb:
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi], offset _ZTV6CEvent
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
