.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CEventPedEnteredMyVehicle:byte
extern _eh_handler_4aeac0:near
public CEventPedEnteredMyVehicle__ctor
.text segment byte public use32 'CODE'
CEventPedEnteredMyVehicle__ctor:
push -1
push offset _eh_handler_4aeac0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
xor eax, eax
push edi
mov dword ptr [esp + 8], esi
mov dword ptr [esi + 4], eax
mov byte ptr [esi + 8], al
mov byte ptr [esi + 0Ch], 1
mov word ptr [esi + 0Eh], 0C8h
mov word ptr [esi + 010h], 0FFFFh
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [esp + 014h], eax
lea eax, [esi + 014h]
lea edi, [esi + 018h]
mov dword ptr [edi], edx
mov edx, dword ptr [esp + 024h]
push eax
mov dword ptr [esi], offset __vt__CEventPedEnteredMyVehicle
mov dword ptr [eax], ecx
mov dword ptr [esi + 01Ch], edx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov ecx, dword ptr [edi]
push edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h
.text ends
end
