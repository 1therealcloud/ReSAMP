.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CEventPotentialWalkIntoVehicle:byte
extern _eh_handler_4ae320:near
public CEventPotentialWalkIntoVehicle__ctor
public loc_4ae37a
.text segment byte public use32 'CODE'
CEventPotentialWalkIntoVehicle__ctor:
push -1
push offset _eh_handler_4ae320
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
xor edx, edx
push edi
mov dword ptr [esp + 8], esi
mov dword ptr [esi + 4], edx
mov byte ptr [esi + 8], dl
mov byte ptr [esi + 0Ch], 1
mov word ptr [esi + 0Eh], 0C8h
mov word ptr [esi + 010h], 0FFFFh
mov ecx, dword ptr [esp + 01Ch]
cmp ecx, edx
mov edi, dword ptr [esp + 020h]
lea eax, [esi + 014h]
mov dword ptr [esp + 014h], edx
mov dword ptr [esi], offset __vt__CEventPotentialWalkIntoVehicle
mov dword ptr [eax], ecx
mov dword ptr [esi + 018h], edi
je short loc_4ae37a
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_4ae37a:
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h
.text ends
end
