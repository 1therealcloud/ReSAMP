.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CEventVehicleDamage:byte
extern _eh_handler_4b18d0:near
public CEventVehicleDamage__ctor
public loc_4b193a
public loc_4b1946
.text segment byte public use32 'CODE'
CEventVehicleDamage__ctor:
push -1
push offset _eh_handler_4b18d0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
mov dword ptr [esi + 4], 0
mov byte ptr [esi + 8], 0
mov byte ptr [esi + 0Ch], 1
mov word ptr [esi + 0Eh], 0C8h
mov word ptr [esi + 010h], 0FFFFh
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 01Ch]
test ecx, ecx
lea edi, [esi + 018h]
mov dword ptr [edi], edx
mov edx, dword ptr [esp + 024h]
lea eax, [esi + 014h]
mov dword ptr [esp + 014h], 0
mov dword ptr [esi], offset __vt__CEventVehicleDamage
mov dword ptr [eax], ecx
mov dword ptr [esi + 01Ch], edx
je short loc_4b193a
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_4b193a:
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_4b1946
push edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_4b1946:
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h,090h
.text ends
end
